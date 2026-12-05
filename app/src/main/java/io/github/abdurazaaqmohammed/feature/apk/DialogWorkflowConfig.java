package io.github.abdurazaaqmohammed.feature.apk;

import java.util.Map;

import mpovl.engine.MpJson;

/** Workflow JSON strings attached to the dialog editor form and saved in profiles. */
public final class DialogWorkflowConfig {
    public String positive;
    public String negative;
    public String neutral;
    public String shown;
    public String dismissed;
    public String vars = "{}";

    public void copyFrom(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        positive = options.positiveWorkflow;
        negative = options.negativeWorkflow;
        neutral = options.neutralWorkflow;
        shown = options.shownWorkflow;
        dismissed = options.dismissedWorkflow;
        vars = options.initialVars == null || options.initialVars.trim().isEmpty()
                ? "{}" : options.initialVars;
    }

    public void applyTo(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        options.positiveWorkflow = emptyToNull(positive);
        options.negativeWorkflow = emptyToNull(negative);
        options.neutralWorkflow = emptyToNull(neutral);
        options.shownWorkflow = emptyToNull(shown);
        options.dismissedWorkflow = emptyToNull(dismissed);
        options.initialVars = isObject(vars) ? vars : "{}";
    }

    public boolean isEmpty() {
        return emptyToNull(positive) == null && emptyToNull(negative) == null
                && emptyToNull(neutral) == null && emptyToNull(shown) == null
                && emptyToNull(dismissed) == null;
    }

    public void clear() {
        positive = null;
        negative = null;
        neutral = null;
        shown = null;
        dismissed = null;
        vars = "{}";
    }

    public int stepCount(String workflow) {
        if (workflow == null || workflow.trim().isEmpty()) return 0;
        try {
            Map<String, Object> map = MpJson.obj(MpJson.parse(workflow));
            if (map == null) return 0;
            java.util.List<Object> steps = MpJson.arr(map.get("steps"));
            return steps == null ? 0 : steps.size();
        } catch (Exception e) {
            return 0;
        }
    }

    public String summary() {
        int total = 0;
        int active = 0;
        String[] values = {positive, negative, neutral, shown, dismissed};
        for (String value : values) {
            int count = stepCount(value);
            if (count > 0) {
                total += count;
                active++;
            }
        }
        return active == 0 ? "No workflows yet" : active + " workflows, " + total + " steps";
    }

    static boolean isObject(String text) {
        if (text == null || text.trim().isEmpty()) return false;
        try {
            return MpJson.obj(MpJson.parse(text)) != null;
        } catch (Exception e) {
            return false;
        }
    }

    private static String emptyToNull(String value) {
        return value == null || value.trim().isEmpty() ? null : value;
    }
}
