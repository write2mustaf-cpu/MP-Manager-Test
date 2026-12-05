package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import com.android.tools.smali.smali.SmaliOptions;
import com.android.tools.smali.smali2.Smali;

import org.junit.Test;

public class DialogHelperSmaliTest {

    @Test
    public void helperAttachesWorkflowEngineAfterShow() throws Exception {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.positive = "OK";
        options.positiveWorkflow = "{\"steps\":[{\"action\":\"toast\",\"text\":\"hi\"}]}";

        String method = OverlayInjectorUtil.dialogHelperSmali("Lcom/example/Test;", options,
                null, null, null, null, null, null, null, null, null, null, null,
                "showMPManagerDialog");
        assertTrue(method.contains("Lmpovl/engine/MpDialogEngine;->attach"));
        assertTrue(method.indexOf("move-result-object v0")
                < method.indexOf("Lmpovl/engine/MpDialogEngine;->attach"));

        String clazz = ".class public Lcom/example/Test;\n"
                + ".super Ljava/lang/Object;\n" + method;
        assertNotNull(Smali.assemble(clazz, new SmaliOptions(), 35));
    }

    @Test
    public void helperOmitsEngineWhenOnlyVisualOptionsExist() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.positive = "OK";
        String method = OverlayInjectorUtil.dialogHelperSmali("Lcom/example/Test;", options,
                null, null, null, null, null, null, null, null, null, null, null,
                "showMPManagerDialog");
        assertTrue(!method.contains("MpDialogEngine"));
    }
}
