package mpovl.engine;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Sequential workflow interpreter. One instance can be shared by all buttons of a dialog so
 * variables and execution history survive between clicks. A run is never executed concurrently:
 * additional runs are either ignored or queued, depending on the workflow guard.
 */
public final class WorkflowRunner {

    private static final int LOG_LIMIT = 300;
    private static final int QUEUE_LIMIT = 16;

    private final WorkflowHost host;
    private final WorkflowScheduler scheduler;
    private final Map<String, Object> vars;
    private final Map<String, Object> initialVars;

    private final List<String> log = new ArrayList<String>();
    private final ArrayDeque<Pending> queue = new ArrayDeque<Pending>();
    private final ArrayDeque<RunRequest> pendingRuns = new ArrayDeque<RunRequest>();
    private final Map<String, Integer> runs = new HashMap<String, Integer>();
    private final Map<String, Long> lastStart = new HashMap<String, Long>();
    private final Map<String, Long> lastEnd = new HashMap<String, Long>();
    private final Map<String, Integer> stepRuns = new HashMap<String, Integer>();

    private boolean running;
    private boolean scheduled;
    private boolean cancelled;
    private boolean stopOnError = true;
    private boolean logEnabled = true;
    private boolean autoDismiss;
    private boolean autoDismissOnError;
    private boolean dismissOnTimeout;
    private int stepDelay;
    private int maxSteps;
    private int stepsExecuted;
    private long deadline;
    private Map<String, Object> currentWorkflow;
    private String currentButton;
    private long startedAt;

    public WorkflowRunner(WorkflowHost host, WorkflowScheduler scheduler, Map<String, Object> vars) {
        this.host = host;
        this.scheduler = scheduler;
        this.vars = vars == null ? new HashMap<String, Object>() : vars;
        this.initialVars = new HashMap<String, Object>(this.vars);
    }

    public Map<String, Object> getVars() {
        return vars;
    }

    public List<String> getLog() {
        return log;
    }

    public boolean isRunning() {
        return running;
    }

    public void cancel() {
        if (!running) return;
        cancelled = true;
        queue.clear();
        pendingRuns.clear();
        finish("cancelled");
    }

    public void run(Map<String, Object> workflow, String button) {
        if (workflow == null) return;
        String id = button == null ? "dialog" : button;
        Map<String, Object> guard = MpJson.obj(workflow.get("guard"));
        if (!MpJson.bool(guard, "enabled", true)) return;

        int maxRuns = (int) MpJson.num(guard, "maxRuns", 0);
        if (MpJson.bool(guard, "runOnce", false)) maxRuns = 1;
        int used = runs.containsKey(id) ? runs.get(id) : 0;
        if (maxRuns > 0 && used >= maxRuns) {
            addLog("skip " + id + ": max runs reached");
            return;
        }
        long now = scheduler.now();
        long debounce = MpJson.num(guard, "debounce", 0);
        if (debounce > 0 && lastStart.containsKey(id) && now - lastStart.get(id) < debounce) {
            addLog("skip " + id + ": debounce");
            return;
        }
        long cooldown = MpJson.num(guard, "cooldown", 0);
        if (cooldown > 0 && lastEnd.containsKey(id) && now - lastEnd.get(id) < cooldown) {
            addLog("skip " + id + ": cooldown");
            return;
        }
        if (running) {
            if (MpJson.bool(guard, "queue", false) && pendingRuns.size() < QUEUE_LIMIT) {
                pendingRuns.addLast(new RunRequest(workflow, id));
                addLog("queued " + id);
            } else {
                addLog("skip " + id + ": busy");
            }
            return;
        }
        start(workflow, id, guard, now);
    }

    private void start(Map<String, Object> workflow, String button,
                       Map<String, Object> guard, long now) {
        running = true;
        cancelled = false;
        scheduled = false;
        currentWorkflow = workflow;
        currentButton = button;
        startedAt = now;
        stopOnError = MpJson.bool(guard, "stopOnError", true);
        logEnabled = MpJson.bool(guard, "log", true);
        autoDismiss = MpJson.bool(guard, "autoDismiss", isDialogButton(button));
        autoDismissOnError = MpJson.bool(guard, "autoDismissOnError", false);
        dismissOnTimeout = MpJson.bool(guard, "dismissOnTimeout", false);
        stepDelay = (int) MpJson.num(guard, "stepDelay", 0);
        maxSteps = (int) MpJson.num(guard, "maxSteps", 0);
        stepsExecuted = 0;
        if (MpJson.bool(guard, "resetVars", false)) {
            vars.clear();
            vars.putAll(initialVars);
        }
        long timeout = MpJson.num(guard, "timeout", 0);
        deadline = timeout > 0 ? now + timeout : 0;
        lastStart.put(button, now);
        int used = runs.containsKey(button) ? runs.get(button) : 0;
        runs.put(button, used + 1);
        queue.clear();
        long initial = MpJson.num(guard, "initialDelay", 0);
        pushSteps(MpJson.arr(workflow.get("steps")), now + initial);
        addLog("start " + button);
        drain();
    }

    private void pushSteps(List<Object> steps, long readyAt) {
        if (steps == null || steps.isEmpty()) return;
        for (int i = steps.size() - 1; i >= 0; i--) {
            Map<String, Object> step = MpJson.obj(steps.get(i));
            if (step == null) continue;
            long delay = MpJson.num(step, "delay", 0) + Math.max(0, stepDelay);
            queue.addFirst(new Pending(step, readyAt + Math.max(0, delay), 0));
        }
    }

    private void drain() {
        scheduled = false;
        while (true) {
            if (!running) return;
            if (cancelled) {
                finish("cancelled");
                return;
            }
            long now = scheduler.now();
            if (deadline > 0 && now >= deadline) {
                finish("timeout");
                return;
            }
            Pending pending = queue.pollFirst();
            if (pending == null) {
                finish("done");
                return;
            }
            if (pending.readyAt > now) {
                queue.addFirst(pending);
                long wait = pending.readyAt - now;
                if (deadline > 0) wait = Math.min(wait, Math.max(1, deadline - now));
                scheduled = true;
                scheduler.postDelayed(new DrainTask(this), wait);
                return;
            }
            Map<String, Object> step = pending.step;
            if (!MpJson.bool(step, "enabled", true)) continue;
            String action = MpJson.str(step, "action", "");
            Map<String, Object> condition = MpJson.obj(step.get("condition"));
            if (!"if".equals(action) && condition != null && !eval(condition)) {
                addLog("condition false: " + action);
                continue;
            }
            int maxStepRuns = (int) MpJson.num(step, "maxRuns", 0);
            if (maxStepRuns > 0) {
                String key = stepKey(step);
                int count = stepRuns.containsKey(key) ? stepRuns.get(key) : 0;
                if (count >= maxStepRuns) {
                    addLog("skip step max runs: " + key);
                    continue;
                }
                stepRuns.put(key, count + 1);
            }
            if (maxSteps > 0 && ++stepsExecuted > maxSteps) {
                finish("max steps");
                return;
            }
            String label = MpJson.str(step, "label", "");
            if (MpJson.bool(step, "log", true)) {
                addLog("step " + (label.length() > 0 ? label : action));
            }
            boolean ok;
            try {
                ok = perform(step);
            } catch (Throwable t) {
                addLog("error " + t.getClass().getSimpleName() + ": " + t.getMessage());
                ok = false;
            }
            if (!running) return;
            if (!ok) {
                int retry = (int) MpJson.num(step, "retry", 0);
                if (pending.attempt < retry) {
                    long wait = MpJson.num(step, "retryDelay", 0);
                    queue.addFirst(new Pending(step, scheduler.now() + Math.max(0, wait),
                            pending.attempt + 1));
                    addLog("retry " + (pending.attempt + 1) + ": " + action);
                } else if (MpJson.bool(step, "stopOnError", stopOnError)) {
                    finish("error");
                    return;
                }
            }
            if (queue.isEmpty() && pendingRuns.isEmpty()) {
                finish("done");
                return;
            }
        }
    }

    private void finish(String reason) {
        if (!running) return;
        running = false;
        scheduled = false;
        long now = scheduler.now();
        if (currentButton != null) lastEnd.put(currentButton, now);
        addLog("finish " + reason + " in " + (now - startedAt) + "ms");
        boolean shouldDismiss = isDialogButton(currentButton)
                && (("done".equals(reason) && autoDismiss)
                || ("error".equals(reason) && autoDismissOnError)
                || ("timeout".equals(reason) && dismissOnTimeout));
        currentWorkflow = null;
        currentButton = null;
        if (!pendingRuns.isEmpty()) {
            RunRequest next = pendingRuns.pollFirst();
            scheduler.postDelayed(new StartTask(this, next), 0);
        }
        if (shouldDismiss) {
            scheduler.postDelayed(new DismissTask(host), 0);
        }
    }

    private static boolean isDialogButton(String button) {
        return "positive".equals(button) || "negative".equals(button) || "neutral".equals(button);
    }

    private boolean perform(Map<String, Object> step) {
        String action = MpJson.str(step, "action", "");
        if (action.length() == 0) return false;
        if ("if".equals(action)) {
            boolean matched = eval(MpJson.obj(step.get("condition")));
            List<Object> branch = MpJson.arr(step.get(matched ? "then" : "else"));
            pushSteps(branch, scheduler.now());
            addLog("if " + matched);
            return true;
        }
        if ("wait".equals(action)) return true;
        if ("stop".equals(action)) {
            queue.clear();
            finish("stopped");
            return true;
        }
        if ("restart".equals(action)) {
            queue.clear();
            pushSteps(MpJson.arr(currentWorkflow.get("steps")), scheduler.now());
            addLog("restart");
            return true;
        }
        if ("dismiss".equals(action) || "close".equals(action)) {
            host.dismiss();
            return true;
        }
        if ("set_text".equals(action) || "set_message".equals(action)) {
            host.setMessage(interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("set_title".equals(action)) {
            host.setTitle(interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("set_button_text".equals(action)) {
            host.setButtonText(buttonOf(step), interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("button_state".equals(action)) {
            host.setButtonState(buttonOf(step), MpJson.str(step, "state", "normal"),
                    interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("enable_button".equals(action)) {
            host.setButtonEnabled(buttonOf(step), true);
            return true;
        }
        if ("disable_button".equals(action)) {
            host.setButtonEnabled(buttonOf(step), false);
            return true;
        }
        if ("toast".equals(action)) {
            host.toast(interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("log".equals(action)) {
            addLog(interp(MpJson.str(step, "text", "")));
            return true;
        }
        if ("clear_log".equals(action)) {
            log.clear();
            return true;
        }
        if ("show_log".equals(action)) {
            host.showLog(new ArrayList<String>(log));
            return true;
        }
        if ("show_dialog".equals(action)) {
            host.showDialog(interp(MpJson.str(step, "title", "")),
                    interp(MpJson.str(step, "text", "")),
                    interp(MpJson.str(step, "button", "OK")));
            return true;
        }
        if ("set_var".equals(action)) {
            String name = MpJson.str(step, "name", "");
            if (name.length() == 0) return false;
            vars.put(name, interp(MpJson.str(step, "value", "")));
            addLog("var " + name + "=" + vars.get(name));
            return true;
        }
        if ("unset_var".equals(action)) {
            vars.remove(MpJson.str(step, "name", ""));
            return true;
        }
        if ("inc_var".equals(action)) {
            String name = MpJson.str(step, "name", "");
            if (name.length() == 0) return false;
            double base = toNum(String.valueOf(vars.containsKey(name) ? vars.get(name) : "0"), 0);
            double by = toNum(MpJson.str(step, "by", "1"), 1);
            vars.put(name, formatNum(base + by));
            addLog("var " + name + "=" + vars.get(name));
            return true;
        }
        if ("toggle_var".equals(action)) {
            String name = MpJson.str(step, "name", "");
            if (name.length() == 0) return false;
            boolean on = isTruthy(String.valueOf(vars.containsKey(name) ? vars.get(name) : "0"));
            vars.put(name, on ? "0" : "1");
            addLog("var " + name + "=" + vars.get(name));
            return true;
        }
        if ("open_url".equals(action)) return host.openUrl(targetOf(step));
        if ("email".equals(action)) return host.sendEmail(targetOf(step));
        if ("call".equals(action)) return host.dial(targetOf(step));
        if ("sms".equals(action)) return host.sendSms(targetOf(step));
        if ("copy".equals(action)) return host.copy(targetOf(step));
        if ("share".equals(action)) return host.share(targetOf(step));
        addLog("unknown action: " + action);
        return false;
    }

    private String buttonOf(Map<String, Object> step) {
        String button = MpJson.str(step, "button", null);
        if (button == null || button.length() == 0) button = currentButton;
        return button == null ? "positive" : button;
    }

    private String targetOf(Map<String, Object> step) {
        String target = MpJson.str(step, "target", null);
        if (target == null) target = MpJson.str(step, "text", null);
        if (target == null) target = MpJson.str(step, "value", "");
        return interp(target);
    }

    private String stepKey(Map<String, Object> step) {
        String id = MpJson.str(step, "id", "");
        if (id.length() > 0) return id;
        return MpJson.str(step, "action", "?") + "@" + System.identityHashCode(step);
    }

    private boolean eval(Map<String, Object> condition) {
        if (condition == null) return false;
        if (MpJson.bool(condition, "always", false)) return true;
        if (MpJson.bool(condition, "never", false)) return false;
        String name = MpJson.str(condition, "var", "");
        String op = MpJson.str(condition, "op", "eq");
        String expected = MpJson.str(condition, "value", "");
        String actual = vars.containsKey(name) ? String.valueOf(vars.get(name)) : "";
        boolean result;
        if ("empty".equals(op)) {
            result = actual.length() == 0;
        } else if ("not_empty".equals(op)) {
            result = actual.length() > 0;
        } else if ("truthy".equals(op)) {
            result = isTruthy(actual);
        } else if ("falsy".equals(op)) {
            result = !isTruthy(actual);
        } else if ("contains".equals(op)) {
            result = actual.contains(expected);
        } else if ("starts_with".equals(op)) {
            result = actual.startsWith(expected);
        } else if ("ends_with".equals(op)) {
            result = actual.endsWith(expected);
        } else if ("matches".equals(op)) {
            try {
                result = actual.matches(expected);
            } catch (Exception e) {
                result = false;
            }
        } else if ("in".equals(op)) {
            result = false;
            String[] parts = expected.split(",");
            for (int i = 0; i < parts.length; i++) {
                if (parts[i].trim().equals(actual)) {
                    result = true;
                    break;
                }
            }
        } else if ("gt".equals(op) || "gte".equals(op) || "lt".equals(op) || "lte".equals(op)) {
            double a = toNum(actual, Double.NaN);
            double b = toNum(expected, Double.NaN);
            if (!Double.isNaN(a) && !Double.isNaN(b)) {
                if ("gt".equals(op)) result = a > b;
                else if ("gte".equals(op)) result = a >= b;
                else if ("lt".equals(op)) result = a < b;
                else result = a <= b;
            } else {
                int c = actual.compareTo(expected);
                if ("gt".equals(op)) result = c > 0;
                else if ("gte".equals(op)) result = c >= 0;
                else if ("lt".equals(op)) result = c < 0;
                else result = c <= 0;
            }
        } else if ("neq".equals(op)) {
            result = !actual.equals(expected);
        } else {
            result = actual.equals(expected);
        }
        return MpJson.bool(condition, "negate", false) ? !result : result;
    }

    private String interp(String text) {
        if (text == null || text.indexOf("${") < 0) return text == null ? "" : text;
        String out = text;
        int from = 0;
        while (true) {
            int start = out.indexOf("${", from);
            if (start < 0) break;
            int end = out.indexOf('}', start + 2);
            if (end < 0) break;
            String name = out.substring(start + 2, end);
            String def = "";
            int bar = name.indexOf('|');
            if (bar >= 0) {
                def = name.substring(bar + 1);
                name = name.substring(0, bar);
            }
            Object value = vars.get(name);
            String replacement = value == null ? def : String.valueOf(value);
            out = out.substring(0, start) + replacement + out.substring(end + 1);
            from = start + replacement.length();
        }
        return out;
    }

    private void addLog(String line) {
        String entry = scheduler.now() + "ms  " + line;
        log.add(entry);
        while (log.size() > LOG_LIMIT) log.remove(0);
        if (logEnabled) host.log(entry);
    }

    private static boolean isTruthy(String value) {
        if (value == null) return false;
        String s = value.trim();
        return s.length() > 0 && !"0".equals(s) && !"false".equalsIgnoreCase(s)
                && !"null".equalsIgnoreCase(s);
    }

    private static double toNum(String value, double def) {
        try {
            return Double.parseDouble(value.trim());
        } catch (Exception e) {
            return def;
        }
    }

    private static String formatNum(double value) {
        if (value == Math.rint(value) && !Double.isInfinite(value)) {
            return String.valueOf((long) value);
        }
        return String.valueOf(value);
    }

    private static final class Pending {
        final Map<String, Object> step;
        final long readyAt;
        final int attempt;

        Pending(Map<String, Object> step, long readyAt, int attempt) {
            this.step = step;
            this.readyAt = readyAt;
            this.attempt = attempt;
        }
    }

    private static final class RunRequest {
        final Map<String, Object> workflow;
        final String button;

        RunRequest(Map<String, Object> workflow, String button) {
            this.workflow = workflow;
            this.button = button;
        }
    }

    private static final class DrainTask implements Runnable {
        private final WorkflowRunner runner;

        DrainTask(WorkflowRunner runner) {
            this.runner = runner;
        }

        public void run() {
            runner.drain();
        }
    }

    private static final class DismissTask implements Runnable {
        private final WorkflowHost host;

        DismissTask(WorkflowHost host) {
            this.host = host;
        }

        public void run() {
            host.dismiss();
        }
    }

    private static final class StartTask implements Runnable {
        private final WorkflowRunner runner;
        private final RunRequest request;

        StartTask(WorkflowRunner runner, RunRequest request) {
            this.runner = runner;
            this.request = request;
        }

        public void run() {
            Map<String, Object> guard = MpJson.obj(request.workflow.get("guard"));
            runner.start(request.workflow, request.button, guard, runner.scheduler.now());
        }
    }
}
