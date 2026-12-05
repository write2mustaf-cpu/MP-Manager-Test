package io.github.abdurazaaqmohammed.feature.apk;

import java.util.List;
import java.util.Map;

import mpovl.engine.MpJson;

/** JSON content schema attached to the dialog editor and saved in profiles. */
public final class DialogContentConfig {
    public String json = "";

    public void copyFrom(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        json = options.content == null ? "" : options.content;
    }

    public void applyTo(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        options.content = isObject(json) ? json : null;
    }

    public boolean isEmpty() {
        return !isObject(json) || countElements() == 0;
    }

    public int countPages() {
        Map<String, Object> content = content();
        if (content == null) return 0;
        List<Object> pages = MpJson.arr(content.get("pages"));
        return pages == null ? 0 : pages.size();
    }

    public int countElements() {
        Map<String, Object> content = content();
        if (content == null) return 0;
        List<Object> pages = MpJson.arr(content.get("pages"));
        if (pages == null) return count(MpJson.arr(content.get("elements")));
        int total = 0;
        for (Object page : pages) {
            Map<String, Object> map = MpJson.obj(page);
            if (map != null) total += count(MpJson.arr(map.get("elements")));
        }
        return total;
    }

    public String summary() {
        int pages = countPages();
        int elements = countElements();
        if (elements == 0) return "No content elements";
        return pages + (pages == 1 ? " page" : " pages") + ", " + elements
                + (elements == 1 ? " element" : " elements");
    }

    public Map<String, Object> content() {
        if (!isObject(json)) return null;
        try {
            return MpJson.obj(MpJson.parse(json));
        } catch (Exception e) {
            return null;
        }
    }

    private static int count(List<Object> elements) {
        return elements == null ? 0 : elements.size();
    }

    static boolean isObject(String text) {
        if (text == null || text.trim().isEmpty()) return false;
        try {
            return MpJson.obj(MpJson.parse(text)) != null;
        } catch (Exception e) {
            return false;
        }
    }
}
