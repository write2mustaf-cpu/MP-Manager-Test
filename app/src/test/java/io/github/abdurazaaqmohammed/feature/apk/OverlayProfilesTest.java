package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.fail;

import org.junit.Test;

public class OverlayProfilesTest {

    @Test
    public void dialogProfileRoundTripsStyledDialogAndActions() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        options.title = "Delete item?";
        options.message = "This cannot be undone.";
        options.stylePreset = "ios_inspired";
        options.cornerRadiusDp = 18f;
        options.titleColor = 0xff123456;
        options.positive = "Copy details";
        options.positiveUrl = "mpmanager-copy:SGVsbG8=";

        String json = OverlayProfiles.exportDialogProfile("Confirmation", options);
        OverlayProfiles.DialogProfileDocument imported = OverlayProfiles.importDialogProfile(json);

        assertEquals("Confirmation", imported.name);
        assertEquals(options.title, imported.options.title);
        assertEquals(options.message, imported.options.message);
        assertEquals(options.stylePreset, imported.options.stylePreset);
        assertEquals(options.cornerRadiusDp, imported.options.cornerRadiusDp, 0f);
        assertEquals(options.titleColor, imported.options.titleColor);
        assertEquals(options.positiveUrl, imported.options.positiveUrl);
    }

    @Test
    public void importRejectsUnknownVersionAndUnsupportedAction() {
        OverlayInjectorUtil.DialogOptions options = new OverlayInjectorUtil.DialogOptions();
        String valid = OverlayProfiles.exportDialogProfile("Confirmation", options);
        assertRejected(valid.replace("\"version\":1", "\"version\":2"));

        options.positiveUrl = "mpmanager-copy:SGVsbG8=";
        String invalidAction = OverlayProfiles.exportDialogProfile("Confirmation", options)
                .replace("SGVsbG8", "SGVsbG8-");
        assertRejected(invalidAction);
    }

    private static void assertRejected(String json) {
        try {
            OverlayProfiles.importDialogProfile(json);
            fail("Expected invalid dialog profile to be rejected");
        } catch (IllegalArgumentException expected) {
            // Expected validation failure.
        }
    }
}
