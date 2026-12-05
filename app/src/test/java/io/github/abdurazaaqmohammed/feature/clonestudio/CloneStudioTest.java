package io.github.abdurazaaqmohammed.feature.clonestudio;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.Collections;

public class CloneStudioTest {

    @Test
    public void normalizesPackageInput() {
        assertEquals("com.example.clone", CloneProject.normalizePackage("  Com.Example.Clone "));
    }

    @Test
    public void suggestsAValidDifferentPackage() {
        String suggested = CloneProject.suggestedPackage("com.example.app");
        assertTrue(suggested.startsWith("com.example."));
        assertFalse(suggested.equals("com.example.app"));
    }

    @Test
    public void detectsBlockingIssues() {
        assertTrue(CloneStudioEngine.hasErrors(Arrays.asList(
                new CloneStudioEngine.Issue(CloneStudioEngine.INVALID_PACKAGE,
                        CloneStudioEngine.ERROR, "bad"))));
        assertFalse(CloneStudioEngine.hasErrors(Collections.singletonList(
                new CloneStudioEngine.Issue(CloneStudioEngine.UNSIGNED,
                        CloneStudioEngine.INFO, ""))));
    }

    @Test
    public void uiSummaryDetectsElements() {
        assertTrue(new CloneUiScanner.LayoutSummary("res/layout/a.xml", 1, 0, 0, 0)
                .hasElements());
        assertFalse(new CloneUiScanner.LayoutSummary("res/layout/a.xml", 0, 0, 0, 0)
                .hasElements());
    }

    @Test
    public void elementInterestingOnlyForUsefulViews() {
        assertTrue(new CloneUiScanner.Element("Button", "@id/ok", null, null).isInteresting());
        assertTrue(new CloneUiScanner.Element("TextView", null, "Hello", null).isInteresting());
        assertTrue(new CloneUiScanner.Element("item", null, null, "onClick").isInteresting());
        assertFalse(new CloneUiScanner.Element("LinearLayout", null, null, null).isInteresting());
    }

    @Test
    public void formatsSizesForHumans() {
        assertEquals("512 B", CloneStudioEngine.formatSize(512));
        assertEquals("1.0 KB", CloneStudioEngine.formatSize(1024));
        assertEquals("2.0 MB", CloneStudioEngine.formatSize(2L * 1024 * 1024));
    }

    @Test
    public void hashesFileContent() throws Exception {
        File file = File.createTempFile("clone-studio", ".txt");
        try (FileOutputStream out = new FileOutputStream(file)) {
            out.write("clone".getBytes(StandardCharsets.UTF_8));
        }
        try {
            assertEquals(64, CloneProject.sha256(file).length());
        } finally {
            file.delete();
        }
    }
}
