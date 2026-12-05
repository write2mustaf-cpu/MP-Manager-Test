package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import java.io.File;
import java.util.HashMap;
import java.util.Map;

import javax.xml.parsers.DocumentBuilderFactory;

import org.junit.Test;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

public class DialogLayoutTokensTest {

    @Test
    public void dialogSpacingTokensMatchTheSharedContract() throws Exception {
        File file = new File("src/main/res/values/dimens.xml");
        if (!file.exists()) file = new File("app/src/main/res/values/dimens.xml");
        assertTrue("dimens.xml not found", file.exists());
        Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(file);
        Map<String, String> values = new HashMap<>();
        NodeList nodes = document.getElementsByTagName("dimen");
        for (int i = 0; i < nodes.getLength(); i++) {
            Element element = (Element) nodes.item(i);
            values.put(element.getAttribute("name"), element.getTextContent().trim());
        }
        assertEquals("12dp", values.get("dialog_space_field"));
        assertEquals("8dp", values.get("dialog_space_switch"));
        assertEquals("12dp", values.get("dialog_space_section"));
        assertEquals("16dp", values.get("dialog_section_padding"));
        assertEquals("16dp", values.get("dialog_window_margin"));
        assertEquals("56dp", values.get("dialog_field_min_height"));
        assertEquals("96dp", values.get("dialog_multiline_min_height"));
        assertEquals("48dp", values.get("dialog_button_min_height"));
        assertEquals("24dp", values.get("dialog_content_bottom_padding"));
    }
}
