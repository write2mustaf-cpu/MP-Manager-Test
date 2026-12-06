package io.github.abdurazaaqmohammed.feature.clonestudio;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import org.junit.Test;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import java.io.File;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

import javax.xml.parsers.DocumentBuilderFactory;

/** Guards the app-wide button geometry against accidental style drift. */
public class ButtonStyleConsistencyTest {

    private static final Set<String> TEXT_BUTTON_STYLES = new HashSet<>(Arrays.asList(
            "@style/Widget.MPManager.Button",
            "@style/Widget.MPManager.Button.Tonal",
            "@style/Widget.MPManager.Button.Outlined",
            "@style/Widget.MPManager.Button.Text"
    ));

    @Test
    public void allTextButtonsUseTheUnifiedStyleFamily() throws Exception {
        File layouts = locate("src/main/res/layout");
        assertNotNull("layout directory not found", layouts);
        int checked = 0;
        for (File file : layouts.listFiles()) {
            if (file == null || !file.getName().endsWith(".xml")) continue;
            Document doc = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(file);
            NodeList buttons = doc.getElementsByTagName("com.google.android.material.button.MaterialButton");
            for (int i = 0; i < buttons.getLength(); i++) {
                Element button = (Element) buttons.item(i);
                String style = button.getAttribute("style");
                if (style.isEmpty() || style.contains("IconButton") || style.startsWith("?attr/materialIconButton")) {
                    continue;
                }
                assertTrue(file.getName() + ": " + style, TEXT_BUTTON_STYLES.contains(style));
                assertFalse(file.getName() + ": per-layout minHeight",
                        button.hasAttribute("android:minHeight"));
                checked++;
            }
        }
        assertTrue("expected to inspect the whole app", checked > 100);
    }

    @Test
    public void dialogButtonsShareTheUnifiedGeometry() throws Exception {
        File values = locate("src/main/res/values");
        assertNotNull("values directory not found", values);
        File styles = new File(values, "styles.xml");
        String xml = read(styles);
        assertTrue(xml.contains("<style name=\"Widget.MPManager.Dialog.PositiveButton\" parent=\"Widget.MPManager.Button.Tonal\">"));
        assertTrue(xml.contains("<style name=\"Widget.MPManager.Dialog.SecondaryButton\" parent=\"Widget.MPManager.Button.Text\">"));
    }

    private static File locate(String relative) {
        File module = new File(relative);
        if (module.isDirectory()) return module;
        File root = new File("app", relative);
        return root.isDirectory() ? root : null;
    }

    private static String read(File file) throws Exception {
        byte[] bytes = java.nio.file.Files.readAllBytes(file.toPath());
        return new String(bytes, java.nio.charset.StandardCharsets.UTF_8);
    }
}
