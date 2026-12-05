package io.github.abdurazaaqmohammed.feature.clonestudio;

import com.apk.axml.aXMLDecoder;
import com.apk.axml.serializableItems.XMLEntry;

import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/** Extracts visible layout/menu elements from an APK for targeted editing. */
public final class CloneUiScanner {

    public static final class LayoutSummary {
        public final String entry;
        public final int buttons;
        public final int texts;
        public final int menuItems;
        public final int clickHandlers;

        LayoutSummary(String entry, int buttons, int texts, int menuItems, int clickHandlers) {
            this.entry = entry;
            this.buttons = buttons;
            this.texts = texts;
            this.menuItems = menuItems;
            this.clickHandlers = clickHandlers;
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
                            count(xml, "android:onClick"));
                    if (summary.hasElements()) out.add(summary);
                } catch (Exception ignored) {
                }
            }
        }
        Collections.sort(out, (a, b) -> a.entry.compareToIgnoreCase(b.entry));
        return out;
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
