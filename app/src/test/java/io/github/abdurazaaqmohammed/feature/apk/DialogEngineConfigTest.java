package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import java.util.List;
import java.util.Map;

import mpovl.engine.MpJson;

public class DialogEngineConfigTest {

    @Test
    public void workflowConfigContainsButtonsAndEvents() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.positiveWorkflow = "{\"steps\":[{\"action\":\"toast\",\"text\":\"hi\"}]}";
        options.shownWorkflow = "{\"steps\":[{\"action\":\"log\",\"text\":\"shown\"}]}";
        options.initialVars = "{\"name\":\"Ada\"}";

        String json = OverlayInjectorUtil.dialogEngineConfig(options);
        assertNotNull(json);
        Map<String, Object> config = MpJson.obj(MpJson.parse(json));
        assertNotNull(config);
        assertEquals("Ada", MpJson.str(MpJson.obj(config.get("vars")), "name", null));

        Map<String, Object> buttons = MpJson.obj(config.get("buttons"));
        Map<String, Object> positive = MpJson.obj(buttons.get("positive"));
        Map<String, Object> workflow = MpJson.obj(positive.get("workflow"));
        List<Object> steps = MpJson.arr(workflow.get("steps"));
        assertEquals(1, steps.size());
        assertEquals("toast", MpJson.str(MpJson.obj(steps.get(0)), "action", null));

        Map<String, Object> events = MpJson.obj(config.get("events"));
        assertNotNull(MpJson.obj(events.get("shown")));
    }

    @Test
    public void invalidWorkflowIsSkipped() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.positiveWorkflow = "not json";
        assertNull(OverlayInjectorUtil.dialogEngineConfig(options));
        assertFalse(OverlayInjectorUtil.hasWorkflow(options));
    }

    @Test
    public void styleOnlyConfigKeepsZeroGravityAndDim() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.titleSizeSp = 14.5f;
        options.titleGravity = 0;
        options.dimAmount = 0.35f;
        options.dialogWidthDp = 280;

        String json = OverlayInjectorUtil.dialogEngineConfig(options);
        assertNotNull(json);
        Map<String, Object> style = MpJson.obj(MpJson.obj(MpJson.parse(json)).get("style"));
        assertEquals(14.5, MpJson.dbl(style, "titleSize", 0), 0.001);
        assertEquals(0.0, MpJson.num(style, "titleGravity", -1), 0.001);
        assertEquals(0.35, MpJson.dbl(style, "dim", -1), 0.001);
        assertEquals(280.0, MpJson.num(style, "widthDp", 0), 0.001);
        assertTrue(OverlayInjectorUtil.hasStyle(options));
    }

    @Test
    public void workflowAndStyleRoundTripThroughFormConfig() {
        OverlayInjectorUtil.DialogOptions source = new OverlayInjectorUtil.DialogOptions();
        source.positiveWorkflow = "{\"steps\":[{\"action\":\"dismiss\"}]}";
        source.dismissedWorkflow = "{\"steps\":[{\"action\":\"log\"}]}";
        source.initialVars = "{\"x\":\"1\"}";
        source.titleSizeSp = 20f;
        source.msgBold = true;
        source.dialogGravity = 80;
        source.iconBase64 = "abc";

        DialogWorkflowConfig workflows = new DialogWorkflowConfig();
        workflows.copyFrom(source);
        DialogStyleConfig style = new DialogStyleConfig();
        style.copyFrom(source);

        OverlayInjectorUtil.DialogOptions target = new OverlayInjectorUtil.DialogOptions();
        workflows.applyTo(target);
        style.applyTo(target);

        assertEquals(source.positiveWorkflow, target.positiveWorkflow);
        assertEquals(source.dismissedWorkflow, target.dismissedWorkflow);
        assertEquals(source.initialVars, target.initialVars);
        assertEquals(20f, target.titleSizeSp, 0.001f);
        assertTrue(target.msgBold);
        assertEquals(80, target.dialogGravity);
        assertEquals("abc", target.iconBase64);
        assertFalse(workflows.isEmpty());
        assertFalse(style.isEmpty());
    }
}
