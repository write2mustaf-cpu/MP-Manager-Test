package io.github.abdurazaaqmohammed.feature.clonestudio;

import com.apk.axml.aXMLDecoder;
import com.apk.axml.serializableItems.XMLEntry;

import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Extracts visible layout/menu elements from an APK for targeted editing. */
public final class CloneUiScanner {

    public static final class Element {
        public final String tag;
        public final String id;
        public final String text;
        public final String onClick;

        Element(String tag, String id, String text, String onClick) {
            this.tag = tag;
            this.id = id;
            this.text = text;
            this.onClick = onClick;
        }

        public boolean isInteresting() {
            return id != null || text != null || onClick != null
                    || tag.endsWith("Button") || tag.endsWith("TextView")
                    || tag.endsWith("EditText") || tag.equals("item");
        }
    }

    public static final class LayoutSummary {
        public final String entry;
        public final int buttons;
        public final int texts;
        public final int menuItems;
        public final int clickHandlers;
        public final List<Element> elements;

        LayoutSummary(String entry, int buttons, int texts, int menuItems, int clickHandlers) {
            this(entry, buttons, texts, menuItems, clickHandlers, Collections.emptyList());
        }

        LayoutSummary(String entry, int buttons, int texts, int menuItems, int clickHandlers,
                      List<Element> elements) {
            this.entry = entry;
            this.buttons = buttons;
            this.texts = texts;
            this.menuItems = menuItems;
            this.clickHandlers = clickHandlers;
            this.elements = elements;
        }

        public boolean hasElements() {
            return buttons + texts + menuItems + clickHandlers > 0;
        }
    }

    private CloneUiScanner() {}

    public static List<LayoutSummary> scan(File apk) throws Exception {
        List<LayoutSummary> out = new ArrayList<>();
        try (ZipFile zf = new ZipFile(apk)) {
            List<? extends ZipEntry> entries = Collections.list(zf.entries());
            int examined = 0;
            for (ZipEntry entry : entries) {
                String name = entry.getName();
                String lower = name.toLowerCase(Locale.ROOT);
                if (entry.isDirectory() || !lower.endsWith(".xml")) continue;
                if (!(lower.startsWith("res/layout") || lower.startsWith("res/menu")
                        || lower.startsWith("res/xml"))) continue;
                if (++examined > 300) break;
                try (InputStream in = zf.getInputStream(entry)) {
                    List<XMLEntry> decoded = new aXMLDecoder(in).decode();
                    StringBuilder text = new StringBuilder();
                    for (XMLEntry e : decoded) text.append(e.getText()).append('\n');
                    String xml = text.toString();
                    LayoutSummary summary = new LayoutSummary(name,
                            count(xml, "<Button") + count(xml, "<ImageButton")
                                    + count(xml, "<MaterialButton"),
                            count(xml, "<TextView"),
                            count(xml, "<item"),
                            count(xml, "android:onClick"),
                            extractElements(decoded));
                    if (summary.hasElements()) out.add(summary);
                } catch (Exception ignored) {
                }
            }
        }
        Collections.sort(out, (a, b) -> a.entry.compareToIgnoreCase(b.entry));
        return out;
    }

    private static List<Element> extractElements(List<XMLEntry> decoded) {
        List<Element> out = new ArrayList<>();
        String tag = null;
        Map<String, String> attrs = new HashMap<>();
        for (XMLEntry entry : decoded) {
            String raw = entry.getTag().trim();
            if (raw.startsWith("</")) {
                addElement(out, tag, attrs);
                tag = null;
                attrs = new HashMap<>();
            } else if (raw.startsWith("<") && !raw.startsWith("<?")) {
                addElement(out, tag, attrs);
                int end = 1;
                while (end < raw.length()) {
                    char c = raw.charAt(end);
                    if (Character.isWhitespace(c) || c == '>' || c == '/') break;
                    end++;
                }
                tag = raw.substring(1, end);
                attrs = new HashMap<>();
                parseAttrs(raw, attrs);
            } else if (tag != null && "=\"".equals(entry.getMiddleTag())) {
                attrs.put(raw, entry.getValue());
            }
        }
        addElement(out, tag, attrs);
        return out;
    }

    private static void addElement(List<Element> out, String tag, Map<String, String> attrs) {
        if (tag == null || tag.isEmpty()) return;
        Element e = new Element(tag, attrs.get("android:id"), attrs.get("android:text"),
                attrs.get("android:onClick"));
        if (e.isInteresting()) out.add(e);
    }

    private static void parseAttrs(String tagText, Map<String, String> out) {
        int i = 0;
        while ((i = tagText.indexOf(' ', i)) >= 0) {
            i++;
            int eq = tagText.indexOf("=\"", i);
            if (eq < 0) return;
            int end = tagText.indexOf('"', eq + 2);
            if (end < 0) return;
            String name = tagText.substring(i, eq).trim();
            if (!name.isEmpty()) out.put(name, tagText.substring(eq + 2, end));
            i = end + 1;
        }
    }

    private static int count(String haystack, String needle) {
        int count = 0;
        int index = 0;
        while ((index = haystack.indexOf(needle, index)) >= 0) {
            count++;
            index += needle.length();
        }
        return count;
    }
}
