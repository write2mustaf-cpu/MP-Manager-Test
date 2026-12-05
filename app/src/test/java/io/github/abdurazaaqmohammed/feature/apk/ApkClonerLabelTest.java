package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

import mt.modder.hub.apkCloner.util.ApkCloner;

public class ApkClonerLabelTest {

    @Test
    public void replacesExistingApplicationLabel() {
        String xml = "<manifest><application android:label=\"@string/app_name\" "
                + "android:icon=\"@mipmap/ic_launcher\"/></manifest>";
        String result = ApkCloner.replaceApplicationLabel(xml, "My Clone");
        assertTrue(result.contains("android:label=\"My Clone\""));
        assertTrue(result.contains("android:icon=\"@mipmap/ic_launcher\""));
    }

    @Test
    public void addsLabelWhenApplicationHasNone() {
        String xml = "<manifest><application android:icon=\"@mipmap/ic_launcher\">"
                + "</application></manifest>";
        String result = ApkCloner.replaceApplicationLabel(xml, "Clone");
        assertTrue(result.contains("<application android:icon=\"@mipmap/ic_launcher\" "
                + "android:label=\"Clone\">"));
    }

    @Test
    public void escapesXmlSpecialCharacters() {
        String xml = "<application android:label=\"Old\">";
        String result = ApkCloner.replaceApplicationLabel(xml, "A&B \"Clone\" <x>");
        assertEquals("<application android:label=\"A&amp;B &quot;Clone&quot; &lt;x&gt;\">",
                result);
    }

    @Test
    public void leavesManifestWithoutApplicationUntouched() {
        String xml = "<manifest><uses-sdk/></manifest>";
        assertEquals(xml, ApkCloner.replaceApplicationLabel(xml, "Clone"));
    }
}
