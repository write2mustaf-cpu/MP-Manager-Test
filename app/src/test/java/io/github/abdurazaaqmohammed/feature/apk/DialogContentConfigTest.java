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
    public void preservesAdvancedContentFeatures() {
        DialogContentConfig config = new DialogContentConfig();
        config.json = "{\"version\":2,\"nav\":{\"back\":\"Back\"},\"pages\":[{\"elements\":["
                + "{\"type\":\"field\",\"id\":\"x\",\"requiredIf\":\"y\","
                + "\"searchable\":true,\"clearable\":true,\"resetable\":true,"
                + "\"copyable\":true,\"counter\":true,\"selectAll\":true,"
                + "\"minSelections\":1,\"maxSelections\":3,"
                + "\"prefix\":\"$\","
                + "\"minDate\":\"2026-01-01\"},"
                + "{\"type\":\"text\",\"textExpr\":\"x\"},"
                + "{\"type\":\"table\",\"rowsExpr\":\"A,1;B,2\"},"
                + "{\"type\":\"summary\",\"title\":\"Review\",\"onlyVisible\":true,"
                + "\"hideLabels\":true,\"emptyText\":\"—\","
                + "\"format\":\"{x}\"},"
                + "{\"type\":\"progress\",\"expr\":\"x\",\"showValue\":true},"
                + "{\"type\":\"button\",\"resetAll\":true}]}]}";
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        config.applyTo(options);
        String emitted = OverlayInjectorUtil.dialogEngineConfig(options);
        assertTrue(emitted.contains("requiredIf"));
        assertTrue(emitted.contains("textExpr"));
        assertTrue(emitted.contains("rowsExpr"));
        assertTrue(emitted.contains("showValue"));
        assertTrue(emitted.contains("searchable"));
        assertTrue(emitted.contains("clearable"));
        assertTrue(emitted.contains("onlyVisible"));
        assertTrue(emitted.contains("resetable"));
        assertTrue(emitted.contains("copyable"));
        assertTrue(emitted.contains("counter"));
        assertTrue(emitted.contains("selectAll"));
        assertTrue(emitted.contains("minSelections"));
        assertTrue(emitted.contains("maxSelections"));
        assertTrue(emitted.contains("resetAll"));
        assertTrue(emitted.contains("hideLabels"));
        assertTrue(emitted.contains("format"));
        assertTrue(emitted.contains("emptyText"));
        assertTrue(emitted.contains("prefix"));
        assertTrue(emitted.contains("minDate"));
        assertTrue(emitted.contains("summary"));
        assertTrue(emitted.contains("\"nav\""));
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
