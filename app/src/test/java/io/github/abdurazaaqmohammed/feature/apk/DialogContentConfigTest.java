package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public class DialogContentConfigTest {

    @Test
    public void countsPagesAndElements() {
        DialogContentConfig config = new DialogContentConfig();
        config.json = "{\"pages\":[{\"elements\":[{\"type\":\"text\"},"
                + "{\"type\":\"field\"}]},{\"elements\":[{\"type\":\"button\"}]}]}";
        assertEquals(2, config.countPages());
        assertEquals(3, config.countElements());
        assertFalse(config.isEmpty());
    }

    @Test
    public void invalidContentIsIgnoredAndBackwardCompatible() {
        DialogContentConfig config = new DialogContentConfig();
        config.json = "{broken";
        assertTrue(config.isEmpty());
        assertNull(config.content());
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        config.applyTo(options);
        assertNull(options.content);
    }

    @Test
    public void appliesValidContentToOptions() {
        DialogContentConfig config = new DialogContentConfig();
        config.json = "{\"pages\":[{\"elements\":[{\"type\":\"text\"}]}]}";
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        config.applyTo(options);
        assertEquals(config.json, options.content);
        assertTrue(OverlayInjectorUtil.hasContent(options));
        assertTrue(OverlayInjectorUtil.dialogEngineConfig(options).contains("\"content\":"));
    }
}
