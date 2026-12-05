package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public class ApkCloneOptionsTest {

    @Test
    public void validatesPackageNames() {
        assertTrue(ApkCloneOptions.isValidPackage("com.example.clone"));
        assertTrue(ApkCloneOptions.isValidPackage("a.b_c.D2"));
        assertFalse(ApkCloneOptions.isValidPackage("com"));
        assertFalse(ApkCloneOptions.isValidPackage("com..example"));
        assertFalse(ApkCloneOptions.isValidPackage("1com.example"));
        assertFalse(ApkCloneOptions.isValidPackage("com.example."));
        assertFalse(ApkCloneOptions.isValidPackage(""));
        assertFalse(ApkCloneOptions.isValidPackage(null));
    }

    @Test
    public void suggestsDifferentPackage() {
        String original = "com.example.app";
        String suggested = ApkCloneOptions.suggestedPackage(original);
        assertTrue(ApkCloneOptions.isValidPackage(suggested));
        assertFalse(original.equals(suggested));
    }

    @Test
    public void supportsNamingModes() {
        String original = "com.example.app";
        assertEquals(original + ".clone", ApkCloneOptions.suggestedPackage(original, 1));
        String random = ApkCloneOptions.suggestedPackage(original, 2);
        assertTrue(random.startsWith(original + ".clone"));
        assertTrue(ApkCloneOptions.isValidPackage(random));
    }

    @Test
    public void buildsDefaultOutputName() {
        assertEquals("base_clone.apk", ApkCloneOptions.defaultOutputName("/tmp/base.apk"));
        assertEquals("base_clone.apk", ApkCloneOptions.defaultOutputName("/tmp/base.APK"));
        assertEquals("base_clone.apk", ApkCloneOptions.defaultOutputName("base"));
    }

    @Test
    public void normalizesAndValidatesOutputNames() {
        assertEquals("base_clone.apk", ApkCloneOptions.normalizeOutputName(" base_clone "));
        assertEquals("base_clone.apk", ApkCloneOptions.normalizeOutputName("base_clone.apk"));
        assertNull(ApkCloneOptions.normalizeOutputName("../base.apk"));
        assertNull(ApkCloneOptions.normalizeOutputName("dir/base.apk"));
        assertNull(ApkCloneOptions.normalizeOutputName(" "));
        assertTrue(ApkCloneOptions.isValidOutputName("base.apk"));
        assertFalse(ApkCloneOptions.isValidOutputName("base.txt"));
        assertFalse(ApkCloneOptions.isValidOutputName(".apk"));
    }
}
