package io.github.abdurazaaqmohammed.feature.apk;

import android.content.Context;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.widget.PopupMenu;

import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.materialswitch.MaterialSwitch;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import mpovl.engine.MpJson;
import mpovl.engine.SimHost;
import mpovl.engine.SimScheduler;
import mpovl.engine.WorkflowRunner;

/**
 * Editor for dialog button/event workflows. It stores plain JSON in
 * {@link DialogWorkflowConfig}; the injected engine consumes exactly that JSON.
 */
public final class DialogWorkflowEditor {

    private static final String[] ACTIONS = {
            "toast", "set_text", "set_title", "set_button_text", "button_state",
            "dismiss", "open_url", "email", "call", "sms", "copy", "share",
            "set_var", "inc_var", "toggle_var", "unset_var",
            "if", "wait", "stop", "restart", "show_dialog", "show_log",
            "log", "clear_log", "enable_button", "disable_button"
    };
    private static final String[] ACTIONS_AR = {
            "إشعار", "تعيين نص", "تعيين عنوان", "تعيين نص زر", "حالة الزر",
            "إغلاق الحوار", "فتح رابط", "بريد إلكتروني", "اتصال", "رسالة SMS", "نسخ", "مشاركة",
            "تعيين متغير", "زيادة متغير", "تبديل متغير", "حذف متغير",
            "شرط", "انتظار", "إيقاف", "إعادة تشغيل", "إظهار حوار", "إظهار السجل",
            "كتابة سجل", "مسح السجل", "تفعيل زر", "تعطيل زر"
    };
    private static final String[] OPS = {
            "eq", "neq", "contains", "starts_with", "ends_with", "gt", "gte", "lt", "lte",
            "empty", "not_empty", "truthy", "falsy", "matches", "in"
    };
    private static final String[] OPS_AR = {
            "يساوي", "لا يساوي", "يحتوي", "يبدأ بـ", "ينتهي بـ",
            "أكبر من", "أكبر أو يساوي", "أصغر من", "أصغر أو يساوي",
            "فارغ", "غير فارغ", "صحيح", "خطأ", "يطابق", "ضمن"
    };
    private static final String[] BUTTONS = {"current", "positive", "negative", "neutral"};
    private static final String[] BUTTONS_AR = {"الحالي", "إيجابي", "سلبي", "محايد"};
    private static final String[] STATES = {"normal", "loading", "success", "error", "disabled"};
    private static final String[] STATES_AR = {"عادي", "تحميل", "نجاح", "خطأ", "معطّل"};

    private final Context context;
    private final DialogWorkflowConfig config;
    private final Runnable onChange;
    private final DialogUi ui;

    private DialogWorkflowEditor(Context context, DialogWorkflowConfig config, Runnable onChange) {
        this.context = context;
        this.config = config;
        this.onChange = onChange == null ? new Runnable() {
            public void run() {
            }
        } : onChange;
        this.ui = new DialogUi(context);
    }

    public static void show(Context context, DialogWorkflowConfig config, Runnable onChange) {
        new DialogWorkflowEditor(context, config, onChange).open();
    }

    private void open() {
        LinearLayout form = ui.form();
        form.addView(ui.caption("One workflow per button and per event. Tap a card to edit its "
                + "steps; use ⋮ for settings, simulation or clearing."));

        DialogUi.Section varsSection = ui.section("Variables", true);
        varsSection.content.addView(ui.caption("Use ${name} inside text, URLs and messages."));
        LinearLayout varsBox = ui.column();
        List<VarRow> varRows = new ArrayList<>();
        Runnable saveVars = () -> saveVars(varRows);
        Map<String, Object> initialVars = parseVars();
        for (Map.Entry<String, Object> entry : initialVars.entrySet()) {
            addVarRow(varsBox, varRows, entry.getKey(), String.valueOf(entry.getValue()), saveVars);
        }
        if (initialVars.isEmpty()) addVarRow(varsBox, varRows, "", "", saveVars);
        varsSection.content.addView(varsBox);
        varsSection.content.addView(ui.secondary("Add variable",
                v -> addVarRow(varsBox, varRows, "", "", saveVars)));
        form.addView(varsSection.card);

        for (Slot slot : slots()) form.addView(card(slot));
        ui.dialog("Dialog workflows", form, null, null, "Close", null, 0.88f);
    }

    private List<Slot> slots() {
        return Arrays.asList(
                new Slot("positive", "Positive button", new Getter() {
                    public String get() {
                        return config.positive;
                    }
                }, new Setter() {
                    public void set(String value) {
                        config.positive = value;
                    }
                }),
                new Slot("negative", "Negative button", new Getter() {
                    public String get() {
                        return config.negative;
                    }
                }, new Setter() {
                    public void set(String value) {
                        config.negative = value;
                    }
                }),
                new Slot("neutral", "Neutral button", new Getter() {
                    public String get() {
                        return config.neutral;
                    }
                }, new Setter() {
                    public void set(String value) {
                        config.neutral = value;
                    }
                }),
                new Slot("shown", "When dialog opens", new Getter() {
                    public String get() {
                        return config.shown;
                    }
                }, new Setter() {
                    public void set(String value) {
                        config.shown = value;
                    }
                }),
                new Slot("dismissed", "When dialog is dismissed", new Getter() {
                    public String get() {
                        return config.dismissed;
                    }
                }, new Setter() {
                    public void set(String value) {
                        config.dismissed = value;
                    }
                })
        );
    }

    private View card(Slot slot) {
        MaterialCardView card = ui.card();
        LinearLayout row = ui.row();
        LinearLayout info = ui.column();
        info.addView(ui.sectionTitle(DialogText.tr(context, slot.title)));
        TextView summary = ui.caption(DialogText.steps(context, config.stepCount(slot.get())));
        info.addView(summary);
        row.addView(info, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(ui.overflow(v -> slotMenu(v, slot, summary)));
        card.addView(row);
        card.setOnClickListener(v -> editSteps(slot, summary));
        return card;
    }

    private void slotMenu(View anchor, Slot slot, TextView summary) {
        final int edit = 1, settings = 2, copy = 3, test = 4, clear = 5;
        PopupMenu menu = new PopupMenu(context, anchor);
        menu.getMenu().add(0, edit, 0, DialogText.tr(context, "Edit steps"));
        menu.getMenu().add(0, settings, 1, DialogText.tr(context, "Settings"));
        menu.getMenu().add(0, copy, 2, DialogText.tr(context, "Copy from…"));
        menu.getMenu().add(0, test, 3, DialogText.tr(context, "Test"));
        menu.getMenu().add(0, clear, 4, DialogText.tr(context, "Clear"));
        menu.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case edit:
                    editSteps(slot, summary);
                    break;
                case settings:
                    editSettings(slot, summary);
                    break;
                case copy:
                    copyFrom(slot, summary);
                    break;
                case test:
                    test(slot);
                    break;
                case clear:
                    slot.set(null);
                    summary.setText(DialogText.steps(context, 0));
                    changed();
                    break;
                default:
                    break;
            }
            return true;
        });
        menu.show();
    }

    private void copyFrom(Slot target, TextView summary) {
        List<Slot> others = new ArrayList<>();
        List<String> names = new ArrayList<>();
        for (Slot slot : slots()) {
            if (!slot.key.equals(target.key)) {
                others.add(slot);
                names.add(DialogText.tr(context, slot.title));
            }
        }
        new com.google.android.material.dialog.MaterialAlertDialogBuilder(context)
                .setTitle(DialogText.tr(context, "Copy workflow from"))
                .setItems(names.toArray(new String[0]), (dialog, which) -> {
                    target.set(others.get(which).get());
                    summary.setText(DialogText.steps(context, config.stepCount(target.get())));
                    changed();
                })
                .setNegativeButton(DialogText.tr(context, "Cancel"), null)
                .show();
    }

    private void editSteps(Slot slot, TextView summary) {
        Map<String, Object> workflow = parseWorkflow(slot.get());
        List<Object> steps = MpJson.arr(workflow.get("steps"));
        if (steps == null) {
            steps = new ArrayList<>();
            workflow.put("steps", steps);
        }
        List<Object> list = steps;
        Map<String, Object> wf = workflow;
        showStepList(DialogText.stepsTitle(context, slot.title), list, () -> {
            wf.put("steps", list);
            slot.set(MpJson.stringify(wf));
            summary.setText(DialogText.steps(context, config.stepCount(slot.get())));
            changed();
        });
    }

    private void showStepList(String title, List<Object> steps, Runnable onChanged) {
        LinearLayout form = ui.form();
        LinearLayout list = ui.column();
        Runnable[] render = new Runnable[1];
        form.addView(ui.primary("Add step", v -> {
            Map<String, Object> step = new LinkedHashMap<>();
            step.put("action", "toast");
            step.put("text", "");
            steps.add(step);
            onChanged.run();
            render[0].run();
            showStepEditor(step, () -> {
                onChanged.run();
                render[0].run();
            });
        }));
        form.addView(list);
        render[0] = () -> {
            list.removeAllViews();
            if (steps.isEmpty()) {
                list.addView(ui.caption("No steps yet. Add one above."));
                return;
            }
            for (int i = 0; i < steps.size(); i++) {
                final int index = i;
                Map<String, Object> step = MpJson.obj(steps.get(i));
                if (step == null) continue;
                MaterialCardView card = ui.card();
                LinearLayout row = ui.row();
                TextView summary = ui.body((i + 1) + ". " + stepSummary(step));
                summary.setMaxLines(2);
                summary.setEllipsize(TextUtils.TruncateAt.END);
                row.addView(summary, new LinearLayout.LayoutParams(0,
                        LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
                row.addView(ui.overflow(v -> stepMenu(v, steps, index, step, onChanged, render[0])));
                card.addView(row);
                card.setOnClickListener(v -> showStepEditor(step, () -> {
                    onChanged.run();
                    render[0].run();
                }));
                list.addView(card);
            }
        };
        render[0].run();
        ui.dialog(title, form, null, null, "Close", null, 0.9f);
    }

    private void stepMenu(View anchor, List<Object> steps, int index, Map<String, Object> step,
                          Runnable onChanged, Runnable render) {
        final int edit = 1, duplicate = 2, up = 3, down = 4, delete = 5;
        PopupMenu menu = new PopupMenu(context, anchor);
        menu.getMenu().add(0, edit, 0, DialogText.tr(context, "Edit"));
        menu.getMenu().add(0, duplicate, 1, DialogText.tr(context, "Duplicate"));
        menu.getMenu().add(0, up, 2, DialogText.tr(context, "Move up"));
        menu.getMenu().add(0, down, 3, DialogText.tr(context, "Move down"));
        menu.getMenu().add(0, delete, 4, DialogText.tr(context, "Delete"));
        menu.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case edit:
                    showStepEditor(step, () -> {
                        onChanged.run();
                        render.run();
                    });
                    break;
                case duplicate:
                    steps.add(index + 1, copyValue(step));
                    onChanged.run();
                    render.run();
                    break;
                case up:
                    if (index > 0) {
                        Object previous = steps.get(index - 1);
                        steps.set(index - 1, steps.get(index));
                        steps.set(index, previous);
                        onChanged.run();
                        render.run();
                    }
                    break;
                case down:
                    if (index + 1 < steps.size()) {
                        Object next = steps.get(index + 1);
                        steps.set(index + 1, steps.get(index));
                        steps.set(index, next);
                        onChanged.run();
                        render.run();
                    }
                    break;
                case delete:
                    steps.remove(index);
                    onChanged.run();
                    render.run();
                    break;
                default:
                    break;
            }
            return true;
        });
        menu.show();
    }

    private void showStepEditor(Map<String, Object> step, Runnable onSaved) {
        LinearLayout form = ui.form();

        DialogUi.Dropdown action = ui.dropdown("Action", ACTIONS,
                DialogText.labels(context, ACTIONS, ACTIONS_AR),
                MpJson.str(step, "action", "toast"));
        DialogUi.Field labelInput = ui.textField("Step label (log)",
                MpJson.str(step, "label", ""));
        DialogUi.Field dialogTitle = ui.textField("Nested dialog title",
                MpJson.str(step, "title", ""));
        DialogUi.Field targetInput = ui.multilineField("Target / text",
                firstNonEmpty(MpJson.str(step, "target", null), MpJson.str(step, "text", null),
                        MpJson.str(step, "value", null), ""));
        DialogUi.Field nameInput = ui.textField("Variable name", MpJson.str(step, "name", ""));
        DialogUi.Field valueInput = ui.textField("Value / increment",
                firstNonEmpty(MpJson.str(step, "by", null), MpJson.str(step, "value", null), ""));
        DialogUi.Dropdown buttonSpinner = ui.dropdown("Button", BUTTONS,
                DialogText.labels(context, BUTTONS, BUTTONS_AR),
                MpJson.str(step, "button", "current"));
        DialogUi.Field dialogButton = ui.textField("Nested dialog button",
                "show_dialog".equals(MpJson.str(step, "action", ""))
                        ? MpJson.str(step, "button", "OK") : "OK");
        DialogUi.Dropdown state = ui.dropdown("Button state", STATES,
                DialogText.labels(context, STATES, STATES_AR),
                MpJson.str(step, "state", "normal"));
        DialogUi.Field condVar = ui.textField("Condition variable", "");
        DialogUi.Dropdown op = ui.dropdown("Operator", OPS,
                DialogText.labels(context, OPS, OPS_AR), "eq");
        DialogUi.Field condValue = ui.textField("Condition value", "");
        MaterialSwitch negate = ui.switchRow("Negate condition", false);
        Map<String, Object> existingCondition = MpJson.obj(step.get("condition"));
        if (existingCondition != null) {
            condVar.setText(MpJson.str(existingCondition, "var", ""));
            condValue.setText(MpJson.str(existingCondition, "value", ""));
            negate.setChecked(MpJson.bool(existingCondition, "negate", false));
            op.select(MpJson.str(existingCondition, "op", "eq"));
        }
        DialogUi.Field delayInput = ui.numberField("Delay (ms)",
                value(MpJson.num(step, "delay", 0)));
        DialogUi.Field retryInput = ui.numberField("Retry count",
                value(MpJson.num(step, "retry", 0)));
        DialogUi.Field retryDelayInput = ui.numberField("Retry delay (ms)",
                value(MpJson.num(step, "retryDelay", 0)));
        DialogUi.Field maxRunsInput = ui.numberField("Max runs",
                value(MpJson.num(step, "maxRuns", 0)));
        MaterialSwitch enabled = ui.switchRow("Enabled", MpJson.bool(step, "enabled", true));
        MaterialSwitch stopOnError = ui.switchRow("Stop workflow on error",
                MpJson.bool(step, "stopOnError", true));
        MaterialSwitch logSwitch = ui.switchRow("Write step to log",
                MpJson.bool(step, "log", true));

        List<Object> thenSteps = MpJson.arr(step.get("then"));
        if (thenSteps == null) thenSteps = new ArrayList<>();
        List<Object> elseSteps = MpJson.arr(step.get("else"));
        if (elseSteps == null) elseSteps = new ArrayList<>();
        List<Object> thenList = thenSteps;
        List<Object> elseList = elseSteps;

        DialogUi.Section actionSection = ui.section("Action", true);
        actionSection.content.addView(action.layout);
        actionSection.content.addView(labelInput.layout);
        actionSection.content.addView(targetInput.layout);
        actionSection.content.addView(dialogTitle.layout);
        LinearLayout varRow = ui.row();
        DialogUi.addPair(varRow, nameInput.layout, valueInput.layout);
        actionSection.content.addView(varRow);
        LinearLayout buttonRow = ui.row();
        DialogUi.addPair(buttonRow, buttonSpinner.layout, state.layout);
        actionSection.content.addView(buttonRow);
        actionSection.content.addView(dialogButton.layout);
        form.addView(actionSection.card);

        DialogUi.Section conditionSection = ui.section("Condition", false);
        LinearLayout conditionRow = ui.row();
        DialogUi.addPair(conditionRow, condVar.layout, op.layout);
        conditionSection.content.addView(conditionRow);
        conditionSection.content.addView(condValue.layout);
        conditionSection.content.addView(negate);
        form.addView(conditionSection.card);

        DialogUi.Section timingSection = ui.section("Timing & limits", false);
        LinearLayout timingRow = ui.row();
        DialogUi.addPair(timingRow, delayInput.layout, retryInput.layout);
        LinearLayout retryRow = ui.row();
        DialogUi.addPair(retryRow, retryDelayInput.layout, maxRunsInput.layout);
        timingSection.content.addView(timingRow);
        timingSection.content.addView(retryRow);
        timingSection.content.addView(enabled);
        timingSection.content.addView(stopOnError);
        timingSection.content.addView(logSwitch);
        form.addView(timingSection.card);

        DialogUi.Section branchSection = ui.section("If branches", false);
        branchSection.content.addView(ui.caption("Used only when the action is 'if'."));
        LinearLayout branchRow = ui.row();
        DialogUi.addWeighted(branchRow, ui.secondary("Edit then", v -> {
            step.put("then", thenList);
            showStepList("Then steps", thenList, onSaved);
        }));
        DialogUi.addWeighted(branchRow, ui.secondary("Edit else", v -> {
            step.put("else", elseList);
            showStepList("Else steps", elseList, onSaved);
        }));
        branchSection.content.addView(branchRow);
        form.addView(branchSection.card);

        ui.dialog("Edit step", form, "Save", () -> {
            applyStep(step, action, labelInput, dialogTitle, targetInput, nameInput, valueInput,
                    buttonSpinner, dialogButton, state, condVar, op, condValue, negate,
                    delayInput, retryInput, retryDelayInput, maxRunsInput, enabled,
                    stopOnError, logSwitch);
            if ("if".equals(action.selected())) {
                step.put("then", thenList);
                step.put("else", elseList);
            } else {
                step.remove("then");
                step.remove("else");
            }
            onSaved.run();
        }, "Cancel", null, 0.92f);
    }

    private void applyStep(Map<String, Object> step, DialogUi.Dropdown action,
                           DialogUi.Field labelInput, DialogUi.Field dialogTitle,
                           DialogUi.Field targetInput, DialogUi.Field nameInput,
                           DialogUi.Field valueInput, DialogUi.Dropdown buttonSpinner,
                           DialogUi.Field dialogButton, DialogUi.Dropdown state,
                           DialogUi.Field condVar, DialogUi.Dropdown op,
                           DialogUi.Field condValue, MaterialSwitch negate,
                           DialogUi.Field delayInput, DialogUi.Field retryInput,
                           DialogUi.Field retryDelayInput, DialogUi.Field maxRunsInput,
                           MaterialSwitch enabled, MaterialSwitch stopOnError,
                           MaterialSwitch logSwitch) {
        String actionValue = action.selected();
        step.put("action", actionValue);
        putOrRemove(step, "label", DialogUi.textOf(labelInput).trim());
        if ("show_dialog".equals(actionValue)) {
            putOrRemove(step, "title", DialogUi.textOf(dialogTitle).trim());
        } else {
            step.remove("title");
        }
        String targetValue = DialogUi.textOf(targetInput).trim();
        if (targetValue.isEmpty()) {
            step.remove("target");
            step.remove("text");
        } else if (isTargetAction(actionValue)) {
            step.put("target", targetValue);
        } else {
            step.put("text", targetValue);
        }
        putOrRemove(step, "name", DialogUi.textOf(nameInput).trim());
        String valueText = DialogUi.textOf(valueInput).trim();
        if ("inc_var".equals(actionValue)) {
            putOrRemove(step, "by", valueText);
            step.remove("value");
        } else if ("set_var".equals(actionValue)) {
            step.put("value", valueText);
            step.remove("by");
        } else {
            step.remove("value");
            step.remove("by");
        }
        if ("show_dialog".equals(actionValue)) {
            String nestedButton = DialogUi.textOf(dialogButton).trim();
            step.put("button", nestedButton.isEmpty() ? "OK" : nestedButton);
        } else {
            String buttonValue = buttonSpinner.selected();
            if ("current".equals(buttonValue)) step.remove("button");
            else step.put("button", buttonValue);
        }
        if ("button_state".equals(actionValue)) step.put("state", state.selected());
        else step.remove("state");
        putNumber(step, "delay", DialogUi.textOf(delayInput));
        putNumber(step, "retry", DialogUi.textOf(retryInput));
        putNumber(step, "retryDelay", DialogUi.textOf(retryDelayInput));
        putNumber(step, "maxRuns", DialogUi.textOf(maxRunsInput));
        if (enabled.isChecked()) step.remove("enabled"); else step.put("enabled", false);
        if (stopOnError.isChecked()) step.remove("stopOnError"); else step.put("stopOnError", false);
        if (logSwitch.isChecked()) step.remove("log"); else step.put("log", false);
        String var = DialogUi.textOf(condVar).trim();
        String expected = DialogUi.textOf(condValue).trim();
        String operator = op.selected();
        if (var.isEmpty() && expected.isEmpty() && "eq".equals(operator) && !negate.isChecked()) {
            step.remove("condition");
        } else {
            Map<String, Object> condition = new LinkedHashMap<>();
            condition.put("var", var);
            condition.put("op", operator);
            condition.put("value", expected);
            if (negate.isChecked()) condition.put("negate", true);
            step.put("condition", condition);
        }
    }

    private void editSettings(Slot slot, TextView summary) {
        Map<String, Object> workflow = parseWorkflow(slot.get());
        Map<String, Object> guard = MpJson.obj(workflow.get("guard"));
        if (guard == null) {
            guard = new LinkedHashMap<>();
            workflow.put("guard", guard);
        }
        final Map<String, Object> guardMap = guard;
        LinearLayout form = ui.form();

        DialogUi.Section limits = ui.section("Limits", true);
        DialogUi.Field maxRuns = ui.numberField("Max runs",
                value(MpJson.num(guard, "maxRuns", 0)));
        DialogUi.Field maxSteps = ui.numberField("Max steps",
                value(MpJson.num(guard, "maxSteps", 0)));
        DialogUi.Field timeout = ui.numberField("Timeout (ms)",
                value(MpJson.num(guard, "timeout", 0)));
        DialogUi.Field cooldown = ui.numberField("Cooldown (ms)",
                value(MpJson.num(guard, "cooldown", 0)));
        DialogUi.Field debounce = ui.numberField("Debounce (ms)",
                value(MpJson.num(guard, "debounce", 0)));
        DialogUi.Field initialDelay = ui.numberField("Initial delay (ms)",
                value(MpJson.num(guard, "initialDelay", 0)));
        DialogUi.Field stepDelay = ui.numberField("Step delay (ms)",
                value(MpJson.num(guard, "stepDelay", 0)));
        LinearLayout row1 = ui.row();
        DialogUi.addPair(row1, maxRuns.layout, maxSteps.layout);
        LinearLayout row2 = ui.row();
        DialogUi.addPair(row2, timeout.layout, cooldown.layout);
        LinearLayout row3 = ui.row();
        DialogUi.addPair(row3, debounce.layout, initialDelay.layout);
        limits.content.addView(row1);
        limits.content.addView(row2);
        limits.content.addView(row3);
        limits.content.addView(stepDelay.layout);
        form.addView(limits.card);

        DialogUi.Section behavior = ui.section("Behavior", true);
        MaterialSwitch enabled = ui.switchRow("Workflow enabled",
                MpJson.bool(guard, "enabled", true));
        MaterialSwitch queue = ui.switchRow("Queue clicks instead of ignoring them",
                MpJson.bool(guard, "queue", false));
        MaterialSwitch autoDismiss = ui.switchRow("Dismiss dialog when workflow finishes",
                MpJson.bool(guard, "autoDismiss", isButtonSlot(slot.key)));
        MaterialSwitch stopOnError = ui.switchRow("Stop on error",
                MpJson.bool(guard, "stopOnError", true));
        MaterialSwitch log = ui.switchRow("Write execution log",
                MpJson.bool(guard, "log", true));
        MaterialSwitch resetVars = ui.switchRow("Reset variables on every run",
                MpJson.bool(guard, "resetVars", false));
        MaterialSwitch runOnce = ui.switchRow("Run only once",
                MpJson.bool(guard, "runOnce", false));
        MaterialSwitch dismissOnError = ui.switchRow("Dismiss on error",
                MpJson.bool(guard, "autoDismissOnError", false));
        MaterialSwitch dismissOnTimeout = ui.switchRow("Dismiss on timeout",
                MpJson.bool(guard, "dismissOnTimeout", false));
        behavior.content.addView(enabled);
        behavior.content.addView(queue);
        behavior.content.addView(autoDismiss);
        behavior.content.addView(stopOnError);
        behavior.content.addView(log);
        behavior.content.addView(resetVars);
        behavior.content.addView(runOnce);
        behavior.content.addView(dismissOnError);
        behavior.content.addView(dismissOnTimeout);
        form.addView(behavior.card);

        ui.dialog("Workflow settings", form, "Save", () -> {
            guardMap.put("enabled", enabled.isChecked());
            putNumber(guardMap, "debounce", DialogUi.textOf(debounce));
            putNumber(guardMap, "cooldown", DialogUi.textOf(cooldown));
            putNumber(guardMap, "maxRuns", DialogUi.textOf(maxRuns));
            putNumber(guardMap, "timeout", DialogUi.textOf(timeout));
            putNumber(guardMap, "initialDelay", DialogUi.textOf(initialDelay));
            putNumber(guardMap, "stepDelay", DialogUi.textOf(stepDelay));
            putNumber(guardMap, "maxSteps", DialogUi.textOf(maxSteps));
            guardMap.put("queue", queue.isChecked());
            guardMap.put("autoDismiss", autoDismiss.isChecked());
            guardMap.put("stopOnError", stopOnError.isChecked());
            guardMap.put("log", log.isChecked());
            guardMap.put("resetVars", resetVars.isChecked());
            guardMap.put("runOnce", runOnce.isChecked());
            guardMap.put("autoDismissOnError", dismissOnError.isChecked());
            guardMap.put("dismissOnTimeout", dismissOnTimeout.isChecked());
            workflow.put("guard", guardMap);
            slot.set(MpJson.stringify(workflow));
            summary.setText(DialogText.steps(context, config.stepCount(slot.get())));
            changed();
        }, "Cancel", null, 0.86f);
    }

    private void test(Slot slot) {
        Map<String, Object> workflow = parseWorkflow(slot.get());
        List<Object> steps = MpJson.arr(workflow.get("steps"));
        if (steps == null || steps.isEmpty()) {
            Toast.makeText(context, DialogText.tr(context, "Add steps first"), Toast.LENGTH_SHORT).show();
            return;
        }
        SimHost host = new SimHost();
        SimScheduler scheduler = new SimScheduler();
        WorkflowRunner runner = new WorkflowRunner(host, scheduler, parseVars());
        runner.run(workflow, slot.key);
        scheduler.runAll();
        StringBuilder sb = new StringBuilder();
        for (String event : host.events) sb.append(event).append('\n');
        if (host.dismissed) sb.append("\nDialog would be dismissed.\n");
        sb.append("\nVariables:\n").append(runner.getVars());
        LinearLayout form = ui.form();
        form.addView(ui.caption("Simulation only. Nothing was opened, dialed, copied or sent."));
        form.addView(ui.mono(sb.toString()));
        ui.dialog(DialogText.simulation(context, slot.title), form, "Close", null, null, null, 0.72f);
    }

    private void saveVars(List<VarRow> rows) {
        Map<String, Object> vars = new LinkedHashMap<>();
        for (VarRow row : rows) {
            String name = DialogUi.textOf(row.name).trim();
            if (!name.isEmpty()) vars.put(name, DialogUi.textOf(row.value));
        }
        config.vars = MpJson.stringify(vars);
        changed();
    }

    private void addVarRow(LinearLayout box, List<VarRow> rows, String name, String value,
                           Runnable onChanged) {
        LinearLayout row = ui.row();
        DialogUi.Field nameInput = ui.textField("name", name);
        DialogUi.Field valueInput = ui.textField("value", value);
        DialogUi.addPair(row, nameInput.layout, valueInput.layout);
        VarRow varRow = new VarRow(row, nameInput, valueInput);
        MaterialButton remove = ui.danger("✕", v -> {
            box.removeView(row);
            rows.remove(varRow);
            onChanged.run();
        });
        LinearLayout.LayoutParams removeParams = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        removeParams.setMarginStart(ui.dp(8));
        row.addView(remove, removeParams);
        box.addView(row);
        rows.add(varRow);
        TextWatcher watcher = new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            public void afterTextChanged(Editable s) {
                onChanged.run();
            }
        };
        nameInput.edit.addTextChangedListener(watcher);
        valueInput.edit.addTextChangedListener(watcher);
    }

    private Map<String, Object> parseVars() {
        Map<String, Object> vars = new LinkedHashMap<>();
        if (DialogWorkflowConfig.isObject(config.vars)) {
            Map<String, Object> parsed = MpJson.obj(MpJson.parse(config.vars));
            if (parsed != null) vars.putAll(parsed);
        }
        return vars;
    }

    private Map<String, Object> parseWorkflow(String text) {
        if (text != null && !text.trim().isEmpty()) {
            try {
                Map<String, Object> parsed = MpJson.obj(MpJson.parse(text));
                if (parsed != null) return parsed;
            } catch (Exception ignored) {
            }
        }
        return new LinkedHashMap<>();
    }

    private String stepSummary(Map<String, Object> step) {
        String action = MpJson.str(step, "action", "?");
        String label = MpJson.str(step, "label", "");
        String target = firstNonEmpty(MpJson.str(step, "target", null),
                MpJson.str(step, "text", null), MpJson.str(step, "value", null), "");
        String head = label.isEmpty() ? action : label + " [" + action + "]";
        return target.isEmpty() ? head : head + " -> " + shorten(target, 40);
    }

    private static boolean isTargetAction(String action) {
        return "open_url".equals(action) || "email".equals(action) || "call".equals(action)
                || "sms".equals(action) || "copy".equals(action) || "share".equals(action);
    }

    private static boolean isButtonSlot(String key) {
        return "positive".equals(key) || "negative".equals(key) || "neutral".equals(key);
    }

    private static void putOrRemove(Map<String, Object> map, String key, String value) {
        if (value == null || value.isEmpty()) map.remove(key);
        else map.put(key, value);
    }

    private static void putNumber(Map<String, Object> map, String key, String value) {
        try {
            long number = Long.parseLong(value.trim());
            if (number > 0) map.put(key, number);
            else map.remove(key);
        } catch (Exception e) {
            map.remove(key);
        }
    }

    private static String value(long value) {
        return value <= 0 ? "" : String.valueOf(value);
    }

    private static Object copyValue(Object value) {
        if (value instanceof Map) {
            Map<String, Object> copy = new LinkedHashMap<>();
            for (Map.Entry<?, ?> entry : ((Map<?, ?>) value).entrySet()) {
                copy.put(String.valueOf(entry.getKey()), copyValue(entry.getValue()));
            }
            return copy;
        }
        if (value instanceof List) {
            List<Object> copy = new ArrayList<>();
            for (Object item : (List<?>) value) copy.add(copyValue(item));
            return copy;
        }
        return value;
    }

    private void changed() {
        onChange.run();
    }

    private static String firstNonEmpty(String... values) {
        for (String value : values) {
            if (value != null && !value.isEmpty()) return value;
        }
        return "";
    }

    private static String shorten(String text, int max) {
        return text.length() <= max ? text : text.substring(0, max - 1) + "…";
    }

    private interface Getter {
        String get();
    }

    private interface Setter {
        void set(String value);
    }

    private static final class Slot {
        final String key;
        final String title;
        final Getter getter;
        final Setter setter;

        Slot(String key, String title, Getter getter, Setter setter) {
            this.key = key;
            this.title = title;
            this.getter = getter;
            this.setter = setter;
        }

        String get() {
            return getter.get();
        }

        void set(String value) {
            setter.set(value);
        }
    }

    private static final class VarRow {
        final View row;
        final DialogUi.Field name;
        final DialogUi.Field value;

        VarRow(View row, DialogUi.Field name, DialogUi.Field value) {
            this.row = row;
            this.name = name;
            this.value = value;
        }
    }
}
