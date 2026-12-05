package mpovl.engine;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.text.Editable;
import android.text.InputFilter;
import android.text.Html;
import android.text.InputType;
import android.text.TextWatcher;
import android.util.Base64;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import android.widget.Toast;

import java.io.InputStream;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;

/**
 * Native, dependency-free content renderer. It builds ordinary Android views so it can be
 * injected into any host APK without shipping AppCompat/Material or a second UI toolkit.
 */
public final class ContentController {

    public static final String ROOT_TAG = "mp.content.root";
    private static final int MAX_ELEMENTS = 500;
    private static final int MAX_DEPTH = 14;
    private static final WeakHashMap<View, ContentController> CONTROLLERS =
            new WeakHashMap<View, ContentController>();

    private final Context context;
    private final Map<String, Object> config;
    private final Map<String, Object> values = new LinkedHashMap<String, Object>();
    private final Map<String, Field> fields = new LinkedHashMap<String, Field>();
    private final List<Element> elements = new ArrayList<Element>();
    private final List<ResultView> results = new ArrayList<ResultView>();
    private final List<ProgressView> progresses = new ArrayList<ProgressView>();
    private final List<ButtonView> buttons = new ArrayList<ButtonView>();
    private final List<PageView> pages = new ArrayList<PageView>();
    private final List<SummaryView> summaries = new ArrayList<SummaryView>();
    private final Map<String, Map<String, Object>> components = new LinkedHashMap<String, Map<String, Object>>();

    private View root;
    private WorkflowRunner runner;
    private boolean refreshing;
    private int generatedIds;
    private int elementCount;
    private LinearLayout pageNav;
    private Button prevPage;
    private Button nextPage;
    private TextView pageStatus;
    private int activePage;

    private ContentController(Context context, Map<String, Object> config) {
        this.context = context;
        this.config = config == null ? new LinkedHashMap<String, Object>() : config;
        Map<String, Object> initial = MpJson.obj(this.config.get("vars"));
        if (initial != null) values.putAll(initial);
        Map<String, Object> comps = MpJson.obj(this.config.get("components"));
        if (comps != null) {
            for (Map.Entry<String, Object> entry : comps.entrySet()) {
                Map<String, Object> value = MpJson.obj(entry.getValue());
                if (value != null) components.put(entry.getKey(), value);
            }
        }
    }

    public static ContentController build(Context context, Map<String, Object> config) {
        ContentController controller = new ContentController(context, config);
        controller.root = controller.buildRoot();
        controller.root.setTag(ROOT_TAG);
        CONTROLLERS.put(controller.root, controller);
        return controller;
    }

    public static ContentController forView(View view) {
        if (view == null) return null;
        ContentController direct = CONTROLLERS.get(view);
        if (direct != null) return direct;
        View tagged = view.findViewWithTag(ROOT_TAG);
        return tagged == null ? null : CONTROLLERS.get(tagged);
    }

    public View getView() {
        return root;
    }

    public void attach(WorkflowRunner runner) {
        this.runner = runner;
        if (runner != null) {
            values.putAll(runner.getVars());
            for (Field field : fields.values()) {
                if (runner.getVars().containsKey(field.id) && !field.touched) {
                    field.setValue(runner.getVars().get(field.id));
                }
            }
        }
        refresh();
        syncVars();
    }

    public Map<String, Object> snapshot() {
        return new LinkedHashMap<String, Object>(values);
    }

    public void syncVars() {
        if (runner == null) return;
        runner.getVars().putAll(values);
    }

    public boolean validate() {
        refresh();
        boolean ok = true;
        int firstInvalidPage = -1;
        for (PageView page : pages) page.invalid = false;
        for (Field field : fields.values()) {
            if (!visibleInHierarchy(field.wrap)) continue;
            String error = field.validate();
            if (error == null) {
                field.showError(null);
            } else {
                field.showError(error);
                ok = false;
                for (PageView page : pages) {
                    if (isDescendant(field.wrap, page.view)) {
                        page.invalid = true;
                        if (firstInvalidPage < 0) firstInvalidPage = page.index;
                        break;
                    }
                }
            }
        }
        for (PageView page : pages) updatePageTab(page);
        if (!ok && firstInvalidPage >= 0) {
            selectPage(firstInvalidPage);
            validatePage(firstInvalidPage);
        }
        return ok;
    }

    public void resetAllFields() {
        for (Field field : fields.values()) {
            field.setValue(field.initialValue(), false);
            field.touched = false;
            field.showError(null);
        }
        for (PageView page : pages) {
            page.invalid = false;
            updatePageTab(page);
        }
        refresh();
    }

    public void refresh() {
        if (refreshing || root == null) return;
        refreshing = true;
        try {
            collectValues();
            updateOptions();
            updateComputed();
            updateOptions();
            updateResults();
            updateDynamic();
            updateProgress();
            updateVisibility();
            updateEnabled();
            updatePages();
            updateSummary();
            updateButtons();
            syncVars();
        } catch (Throwable ignored) {
            // A malformed element must not break the host dialog.
        } finally {
            refreshing = false;
        }
    }

    private View buildRoot() {
        LinearLayout root = new LinearLayout(context);
        root.setOrientation(LinearLayout.VERTICAL);
        List<Object> rawPages = MpJson.arr(config.get("pages"));
        if (rawPages == null || rawPages.isEmpty()) {
            Map<String, Object> single = new LinkedHashMap<String, Object>();
            single.put("title", "");
            single.put("elements", config.get("elements"));
            rawPages = new ArrayList<Object>();
            rawPages.add(single);
        }
        List<Map<String, Object>> pageMaps = new ArrayList<Map<String, Object>>();
        for (Object item : rawPages) {
            Map<String, Object> page = MpJson.obj(item);
            if (page != null) pageMaps.add(page);
        }
        if (pageMaps.isEmpty()) {
            TextView empty = new TextView(context);
            empty.setText("");
            root.addView(empty);
            return root;
        }
        if (pageMaps.size() == 1) {
            root.addView(buildPage(pageMaps.get(0), 0), new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            return root;
        }
        HorizontalScrollView tabScroll = new HorizontalScrollView(context);
        tabScroll.setHorizontalScrollBarEnabled(false);
        LinearLayout tabRow = new LinearLayout(context);
        tabRow.setOrientation(LinearLayout.HORIZONTAL);
        tabRow.setPadding(0, 0, 0, dp(4));
        tabScroll.addView(tabRow, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(tabScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        FrameLayout host = new FrameLayout(context);
        root.addView(host, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        for (int i = 0; i < pageMaps.size(); i++) {
            final int index = i;
            Map<String, Object> page = pageMaps.get(i);
            String title = MpJson.str(page, "title", "Page " + (i + 1));
            Button tab = new Button(context);
            tab.setText(title);
            tab.setAllCaps(false);
            tab.setTextSize(13);
            tab.setMinHeight(dp(40));
            tab.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    selectPage(index);
                }
            });
            tabRow.addView(tab, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            View pageView = buildPage(page, i);
            host.addView(pageView, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            pages.add(new PageView(page, pageView, tab, i, title));
        }
        root.addView(buildPageNav());
        selectPage(0);
        return root;
    }

    private View buildPageNav() {
        LinearLayout nav = new LinearLayout(context);
        nav.setOrientation(LinearLayout.HORIZONTAL);
        nav.setGravity(Gravity.CENTER_VERTICAL);
        nav.setPadding(0, dp(6), 0, 0);
        prevPage = new Button(context);
        prevPage.setAllCaps(false);
        prevPage.setText(navLabel("back", "Back", "السابق"));
        prevPage.setMinHeight(dp(40));
        prevPage.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                movePage(-1);
            }
        });
        nextPage = new Button(context);
        nextPage.setAllCaps(false);
        nextPage.setText(navLabel("next", "Next", "التالي"));
        nextPage.setMinHeight(dp(40));
        nextPage.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                movePage(1);
            }
        });
        pageStatus = new TextView(context);
        pageStatus.setTextSize(12);
        pageStatus.setGravity(Gravity.CENTER);
        pageStatus.setTextColor(0xFF666666);
        nav.addView(prevPage, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        nav.addView(pageStatus, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        nav.addView(nextPage, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        pageNav = nav;
        return nav;
    }

    private String navLabel(String key, String english, String arabic) {
        Map<String, Object> nav = MpJson.obj(config.get("nav"));
        String value = MpJson.str(nav, key, "");
        if (value.length() > 0) return value;
        return isArabic() ? arabic : english;
    }

    private String localized(String english, String arabic) {
        return isArabic() ? arabic : english;
    }

    private boolean isArabic() {
        try {
            Configuration cfg = context.getResources().getConfiguration();
            Locale locale = Build.VERSION.SDK_INT >= 24
                    ? cfg.getLocales().get(0) : cfg.locale;
            return locale != null && "ar".equals(locale.getLanguage());
        } catch (Throwable ignored) {
            return false;
        }
    }

    private View buildPage(Map<String, Object> page, int index) {
        ScrollView scroll = new ScrollView(context);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setPadding(dp(2), dp(4), dp(2), dp(8));
        scroll.addView(column, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        buildElements(column, MpJson.arr(page.get("elements")), 0);
        if (column.getChildCount() == 0) {
            TextView empty = new TextView(context);
            empty.setText(MpJson.str(page, "empty", ""));
            empty.setTextSize(13);
            empty.setTextColor(0xFF777777);
            empty.setPadding(0, dp(8), 0, dp(8));
            column.addView(empty);
        }
        return scroll;
    }

    private void selectPage(int index) {
        if (pages.isEmpty()) return;
        if (index < 0 || index >= pages.size()) index = 0;
        activePage = index;
        for (int i = 0; i < pages.size(); i++) {
            PageView page = pages.get(i);
            boolean active = i == index;
            page.view.setVisibility(active ? View.VISIBLE : View.GONE);
            page.tab.setEnabled(true);
            page.tab.setAlpha(active ? 1f : 0.62f);
            updatePageTab(page);
        }
        updatePageNav();
    }

    private void movePage(int delta) {
        List<Integer> visible = visiblePages();
        if (visible.isEmpty()) return;
        int pos = visible.indexOf(activePage);
        if (pos < 0) pos = 0;
        if (delta > 0 && !validatePage(activePage)) return;
        int target = pos + delta;
        if (target < 0 || target >= visible.size()) return;
        selectPage(visible.get(target));
    }

    private List<Integer> visiblePages() {
        List<Integer> visible = new ArrayList<Integer>();
        for (int i = 0; i < pages.size(); i++) {
            String expr = MpJson.str(pages.get(i).cfg, "visibleIf", "");
            if (expr.length() == 0 || ContentExpr.truth(eval(expr))) visible.add(i);
        }
        return visible;
    }

    private void updatePageNav() {
        if (pageNav == null) return;
        List<Integer> visible = visiblePages();
        int pos = visible.indexOf(activePage);
        if (pos < 0 && !visible.isEmpty()) {
            activePage = visible.get(0);
            pos = 0;
            selectPage(activePage);
            return;
        }
        pageNav.setVisibility(visible.size() > 1 ? View.VISIBLE : View.GONE);
        prevPage.setEnabled(pos > 0);
        nextPage.setEnabled(pos >= 0 && pos < visible.size() - 1);
        String pageWord = navLabel("page", "Page", "صفحة");
        pageStatus.setText(pageWord + " " + (pos + 1) + " / " + visible.size());
    }

    private boolean validatePage(int index) {
        if (index < 0 || index >= pages.size()) return true;
        PageView page = pages.get(index);
        View pageView = page.view;
        boolean ok = true;
        View firstInvalid = null;
        for (Field field : fields.values()) {
            if (!isDescendant(field.wrap, pageView) || !visibleInHierarchy(field.wrap)) continue;
            String error = field.validate();
            if (error == null) {
                field.showError(null);
            } else {
                field.showError(error);
                if (firstInvalid == null) firstInvalid = field.wrap;
                ok = false;
            }
        }
        page.invalid = !ok;
        updatePageTab(page);
        if (!ok && firstInvalid != null) scrollToField(pageView, firstInvalid);
        return ok;
    }

    private void scrollToField(View pageView, View field) {
        if (!(pageView instanceof ScrollView)) return;
        int top = 0;
        View current = field;
        while (current != null && current != pageView) {
            top += current.getTop();
            Object parent = current.getParent();
            current = parent instanceof View ? (View) parent : null;
        }
        ((ScrollView) pageView).smoothScrollTo(0, Math.max(0, top - dp(8)));
        field.requestFocus();
    }

    private void updatePageTab(PageView page) {
        page.tab.setText(page.invalid ? "• " + page.title : page.title);
    }

    private static boolean isDescendant(View child, View ancestor) {
        View current = child;
        while (current != null) {
            if (current == ancestor) return true;
            Object parent = current.getParent();
            current = parent instanceof View ? (View) parent : null;
        }
        return false;
    }

    private void buildElements(LinearLayout parent, List<Object> list, int depth) {
        if (list == null || depth > MAX_DEPTH) return;
        for (Object item : list) {
            if (elementCount++ >= MAX_ELEMENTS) break;
            Map<String, Object> cfg = MpJson.obj(item);
            if (cfg == null) continue;
            View view = addElement(parent, cfg, depth);
            if (view != null) {
                Element element = new Element(cfg, view);
                elements.add(element);
            }
        }
    }

    private View addElement(LinearLayout parent, Map<String, Object> cfg, int depth) {
        String type = MpJson.str(cfg, "type", "text");
        if ("component".equals(type)) {
            String ref = MpJson.str(cfg, "ref", "");
            Map<String, Object> component = components.get(ref);
            if (component == null) {
                TextView missing = textView("Missing component: " + ref, cfg);
                parent.addView(missing);
                return missing;
            }
            LinearLayout box = column();
            applyBox(box, cfg);
            parent.addView(box);
            buildElements(box, MpJson.arr(component.get("elements")), depth + 1);
            return box;
        }
        if ("field".equals(type) || "select".equals(type) || "switch".equals(type)
                || "range".equals(type) || "stepper".equals(type) || "radio".equals(type)
                || "multiselect".equals(type) || "date".equals(type) || "time".equals(type)
                || "color".equals(type) || "file".equals(type) || "masked".equals(type)
                || "readonly".equals(type)) {
            Field field = addField(parent, cfg, type);
            return field.wrap;
        }
        if ("image".equals(type)) {
            return addImage(parent, cfg);
        }
        if ("card".equals(type)) {
            LinearLayout card = column();
            applyBox(card, cfg);
            String title = MpJson.str(cfg, "title", "");
            if (title.length() > 0) card.addView(sectionTitle(title, cfg));
            buildElements(card, MpJson.arr(cfg.get("elements")), depth + 1);
            parent.addView(card);
            return card;
        }
        if ("section".equals(type)) {
            return addSection(parent, cfg, depth);
        }
        if ("tabs".equals(type)) {
            return addTabs(parent, cfg, depth);
        }
        if ("table".equals(type)) {
            return addTable(parent, cfg);
        }
        if ("summary".equals(type)) {
            return addSummary(parent, cfg);
        }
        if ("progress".equals(type)) {
            return addProgress(parent, cfg);
        }
        if ("result".equals(type)) {
            return addResult(parent, cfg);
        }
        if ("button".equals(type)) {
            return addButton(parent, cfg);
        }
        if ("spacer".equals(type)) {
            View spacer = new View(context);
            int height = (int) MpJson.num(cfg, "height", 12);
            parent.addView(spacer, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(Math.max(1, height))));
            return spacer;
        }
        if ("divider".equals(type)) {
            View divider = new View(context);
            divider.setBackgroundColor(color(MpJson.str(cfg, "color", "#22000000"), 0x22000000));
            parent.addView(divider, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
            return divider;
        }
        TextView text = textView(MpJson.str(cfg, "text", MpJson.str(cfg, "label", "")), cfg);
        parent.addView(text);
        return text;
    }

    private View addSection(LinearLayout parent, Map<String, Object> cfg, int depth) {
        LinearLayout box = column();
        applyBox(box, cfg);
        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setMinimumHeight(dp(44));
        final TextView title = sectionTitle(MpJson.str(cfg, "title", ""), cfg);
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final TextView chevron = new TextView(context);
        chevron.setText(MpJson.bool(cfg, "expanded", true) ? "▾" : "▸");
        chevron.setTextSize(16);
        chevron.setPadding(dp(8), 0, dp(4), 0);
        header.addView(chevron);
        final LinearLayout content = column();
        content.setPadding(0, dp(6), 0, 0);
        content.setVisibility(MpJson.bool(cfg, "expanded", true) ? View.VISIBLE : View.GONE);
        header.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                boolean show = content.getVisibility() != View.VISIBLE;
                content.setVisibility(show ? View.VISIBLE : View.GONE);
                chevron.setText(show ? "▾" : "▸");
            }
        });
        box.addView(header);
        box.addView(content);
        buildElements(content, MpJson.arr(cfg.get("elements")), depth + 1);
        parent.addView(box);
        return box;
    }

    private View addTabs(LinearLayout parent, Map<String, Object> cfg, int depth) {
        LinearLayout box = column();
        applyBox(box, cfg);
        List<Object> raw = MpJson.arr(cfg.get("tabs"));
        if (raw == null) raw = new ArrayList<Object>();
        HorizontalScrollView tabScroll = new HorizontalScrollView(context);
        tabScroll.setHorizontalScrollBarEnabled(false);
        LinearLayout tabRow = new LinearLayout(context);
        tabRow.setOrientation(LinearLayout.HORIZONTAL);
        tabScroll.addView(tabRow);
        box.addView(tabScroll);
        FrameLayout host = new FrameLayout(context);
        box.addView(host);
        final List<View> views = new ArrayList<View>();
        final List<Button> tabs = new ArrayList<Button>();
        int active = (int) MpJson.num(cfg, "active", 0);
        if (active < 0) active = 0;
        for (int i = 0; i < raw.size(); i++) {
            Map<String, Object> tabCfg = MpJson.obj(raw.get(i));
            if (tabCfg == null) continue;
            final int index = views.size();
            Button tab = new Button(context);
            tab.setText(MpJson.str(tabCfg, "title", "Tab " + (index + 1)));
            tab.setAllCaps(false);
            tab.setTextSize(12);
            tab.setMinHeight(dp(38));
            tab.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    for (int j = 0; j < views.size(); j++) {
                        views.get(j).setVisibility(j == index ? View.VISIBLE : View.GONE);
                        tabs.get(j).setAlpha(j == index ? 1f : 0.62f);
                    }
                }
            });
            tabs.add(tab);
            tabRow.addView(tab);
            LinearLayout content = column();
            buildElements(content, MpJson.arr(tabCfg.get("elements")), depth + 1);
            content.setVisibility(index == active ? View.VISIBLE : View.GONE);
            tab.setAlpha(index == active ? 1f : 0.62f);
            host.addView(content);
            views.add(content);
        }
        if (!views.isEmpty() && active >= views.size()) {
            views.get(0).setVisibility(View.VISIBLE);
            tabs.get(0).setAlpha(1f);
        }
        parent.addView(box);
        return box;
    }

    private View addImage(LinearLayout parent, Map<String, Object> cfg) {
        ImageView image = new ImageView(context);
        image.setAdjustViewBounds(true);
        String src = MpJson.str(cfg, "src", MpJson.str(cfg, "image", ""));
        if (src.length() > 0) {
            try {
                Bitmap bitmap = null;
                if (src.startsWith("content://") || src.startsWith("file://")
                        || src.startsWith("android.resource://")) {
                    InputStream input = context.getContentResolver()
                            .openInputStream(Uri.parse(src));
                    if (input != null) {
                        try {
                            bitmap = BitmapFactory.decodeStream(input);
                        } finally {
                            input.close();
                        }
                    }
                } else {
                    int comma = src.indexOf("base64,");
                    if (comma >= 0) src = src.substring(comma + 7);
                    byte[] bytes = Base64.decode(src, Base64.DEFAULT);
                    bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
                }
                if (bitmap != null) image.setImageBitmap(bitmap);
            } catch (Throwable ignored) {
            }
        }
        String scale = MpJson.str(cfg, "scale", "fit");
        image.setScaleType("fill".equals(scale) ? ImageView.ScaleType.CENTER_CROP
                : "center".equals(scale) ? ImageView.ScaleType.CENTER
                : ImageView.ScaleType.FIT_CENTER);
        int height = (int) MpJson.num(cfg, "height", 0);
        parent.addView(image, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                height > 0 ? dp(height) : ViewGroup.LayoutParams.WRAP_CONTENT));
        return image;
    }

    private View addTable(LinearLayout parent, Map<String, Object> cfg) {
        TableLayout table = new TableLayout(context);
        table.setStretchAllColumns(true);
        populateTable(table, cfg, null);
        parent.addView(table);
        return table;
    }

    private void populateTable(TableLayout table, Map<String, Object> cfg,
                               List<Object> overrideRows) {
        table.removeAllViews();
        List<Object> headers = MpJson.arr(cfg.get("headers"));
        if (headers == null) {
            String raw = MpJson.str(cfg, "headers", "");
            if (raw.length() > 0) {
                headers = new ArrayList<Object>();
                headers.addAll(splitOptions(raw));
            }
        }
        if (headers != null && !headers.isEmpty()) {
            TableRow row = new TableRow(context);
            for (Object header : headers) {
                TextView cell = new TextView(context);
                cell.setText(String.valueOf(header));
                cell.setTypeface(Typeface.DEFAULT_BOLD);
                cell.setTextSize(12);
                cell.setPadding(dp(4), dp(4), dp(4), dp(4));
                row.addView(cell);
            }
            table.addView(row);
        }
        List<Object> rows = overrideRows == null ? MpJson.arr(cfg.get("rows")) : overrideRows;
        if (rows != null) {
            for (Object rawRow : rows) {
                List<Object> cells = MpJson.arr(rawRow);
                if (cells == null) {
                    cells = new ArrayList<Object>();
                    cells.addAll(splitOptions(String.valueOf(rawRow)));
                }
                TableRow row = new TableRow(context);
                for (Object value : cells) {
                    TextView cell = new TextView(context);
                    cell.setText(String.valueOf(value));
                    cell.setTextSize(12);
                    cell.setPadding(dp(4), dp(4), dp(4), dp(4));
                    row.addView(cell);
                }
                table.addView(row);
            }
        }
    }

    private void updateDynamic() {
        for (Element element : elements) {
            String type = MpJson.str(element.cfg, "type", "text");
            if ("text".equals(type) && element.view instanceof TextView) {
                String expr = MpJson.str(element.cfg, "textExpr", "");
                if (expr.length() == 0) continue;
                String value = ContentExpr.text(eval(expr));
                TextView text = (TextView) element.view;
                if (MpJson.bool(element.cfg, "html", false)) text.setText(Html.fromHtml(value));
                else text.setText(value);
            } else if ("table".equals(type) && element.view instanceof TableLayout) {
                String expr = MpJson.str(element.cfg, "rowsExpr", "");
                if (expr.length() == 0) continue;
                populateTable((TableLayout) element.view, element.cfg,
                        splitRows(ContentExpr.text(eval(expr))));
            }
        }
    }

    private static List<Object> splitRows(String text) {
        List<Object> rows = new ArrayList<Object>();
        if (text == null || text.trim().isEmpty()) return rows;
        String[] lines = text.split("\\r?\\n|;");
        for (String line : lines) {
            if (line.trim().isEmpty()) continue;
            List<Object> cells = new ArrayList<Object>();
            String[] parts = line.split(",", -1);
            for (String part : parts) cells.add(part.trim());
            rows.add(cells);
        }
        return rows;
    }

    private View addSummary(LinearLayout parent, Map<String, Object> cfg) {
        LinearLayout box = column();
        applyBox(box, cfg);
        String title = MpJson.str(cfg, "title", "");
        if (title.length() > 0) box.addView(sectionTitle(title, cfg));
        TextView body = new TextView(context);
        body.setTextSize(13);
        body.setTextColor(0xFF333333);
        body.setPadding(0, dp(4), 0, dp(4));
        box.addView(body);
        parent.addView(box);
        summaries.add(new SummaryView(cfg, body));
        return box;
    }

    private void updateSummary() {
        for (SummaryView summary : summaries) {
            StringBuilder out = new StringBuilder();
            List<Object> exclude = MpJson.arr(summary.cfg.get("exclude"));
            boolean includeEmpty = MpJson.bool(summary.cfg, "includeEmpty", true);
            boolean onlyVisible = MpJson.bool(summary.cfg, "onlyVisible", false);
            boolean hideLabels = MpJson.bool(summary.cfg, "hideLabels", false);
            String emptyText = MpJson.str(summary.cfg, "emptyText", "");
            String separator = MpJson.str(summary.cfg, "separator", "\n");
            String format = MpJson.str(summary.cfg, "format", "");
            if (format.length() > 0) {
                String rendered = format;
                for (Field field : fields.values()) {
                    rendered = rendered.replace("{" + field.id + "}", field.value);
                }
                summary.view.setText(rendered);
                continue;
            }
            for (Field field : fields.values()) {
                if (exclude != null && exclude.contains(field.id)) continue;
                if (!includeEmpty && field.value.trim().isEmpty()) continue;
                if (onlyVisible && !visibleInHierarchy(field.wrap)) continue;
                String label = MpJson.str(field.cfg, "label", field.id);
                if (label.length() == 0) label = field.id;
                String value = field.value;
                if (value.trim().isEmpty() && emptyText.length() > 0) value = emptyText;
                if (out.length() > 0) out.append(separator);
                if (hideLabels) out.append(value);
                else out.append(label).append(": ").append(value);
            }
            summary.view.setText(out.toString());
        }
    }

    private View addProgress(LinearLayout parent, Map<String, Object> cfg) {
        LinearLayout box = column();
        LinearLayout labelRow = new LinearLayout(context);
        labelRow.setOrientation(LinearLayout.HORIZONTAL);
        labelRow.setGravity(Gravity.CENTER_VERTICAL);
        String label = MpJson.str(cfg, "label", "");
        TextView labelView = new TextView(context);
        labelView.setText(label);
        labelView.setTextSize(12);
        labelView.setTextColor(0xFF555555);
        TextView valueView = new TextView(context);
        valueView.setTextSize(12);
        valueView.setGravity(Gravity.END);
        valueView.setTextColor(0xFF555555);
        valueView.setVisibility(MpJson.bool(cfg, "showValue", true)
                ? View.VISIBLE : View.GONE);
        labelRow.addView(labelView, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        labelRow.addView(valueView);
        box.addView(labelRow);
        ProgressBar bar = new ProgressBar(context, null, android.R.attr.progressBarStyleHorizontal);
        int max = (int) Math.max(1, MpJson.num(cfg, "max", 100));
        bar.setMax(max);
        bar.setIndeterminate(MpJson.bool(cfg, "indeterminate", false));
        box.addView(bar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        parent.addView(box);
        progresses.add(new ProgressView(cfg, bar, max, valueView));
        return box;
    }

    private View addResult(LinearLayout parent, Map<String, Object> cfg) {
        LinearLayout box = column();
        String label = MpJson.str(cfg, "label", "");
        if (label.length() > 0) {
            TextView title = new TextView(context);
            title.setText(label);
            title.setTextSize(12);
            title.setTextColor(0xFF666666);
            box.addView(title);
        }
        TextView value = new TextView(context);
        value.setTextSize(16);
        value.setTextColor(0xFF222222);
        box.addView(value);
        parent.addView(box);
        results.add(new ResultView(cfg, value));
        return box;
    }

    private View addButton(LinearLayout parent, Map<String, Object> cfg) {
        Button button = new Button(context);
        button.setAllCaps(false);
        button.setText(MpJson.str(cfg, "text", MpJson.str(cfg, "label", "Button")));
        button.setMinHeight(dp(44));
        styleButton(button, cfg);
        final Map<String, Object> workflow = MpJson.obj(cfg.get("workflow"));
        final String id = MpJson.str(cfg, "id", "button" + (++generatedIds));
        final boolean resetAll = MpJson.bool(cfg, "resetAll", false);
        button.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (resetAll) {
                    resetAllFields();
                    return;
                }
                if (workflow == null || runner == null) return;
                if (!validate()) return;
                syncVars();
                runner.run(workflow, "content:" + id);
            }
        });
        parent.addView(button, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        buttons.add(new ButtonView(cfg, button));
        return button;
    }

    private void styleButton(Button button, Map<String, Object> cfg) {
        String bg = MpJson.str(cfg, "background", "");
        float radius = (float) MpJson.dbl(cfg, "radius", 0);
        float stroke = (float) MpJson.dbl(cfg, "strokeWidth", 0);
        if (bg.length() > 0 || radius > 0 || stroke > 0) {
            GradientDrawable drawable = new GradientDrawable();
            drawable.setColor(color(bg, 0xFF2196F3));
            if (radius > 0) drawable.setCornerRadius(dp(radius));
            if (stroke > 0) drawable.setStroke(dp(stroke),
                    color(MpJson.str(cfg, "stroke", "#22000000"), 0x22000000));
            button.setBackground(drawable);
        }
        String textColor = MpJson.str(cfg, "textColor", "");
        if (textColor.length() > 0) button.setTextColor(color(textColor, 0xFFFFFFFF));
        float size = (float) MpJson.dbl(cfg, "textSize", 0);
        if (size > 0) button.setTextSize(size);
        if (MpJson.bool(cfg, "bold", false)) button.setTypeface(Typeface.DEFAULT_BOLD);
    }

    private Field addField(LinearLayout parent, Map<String, Object> cfg, String type) {
        String id = MpJson.str(cfg, "id", "field" + (++generatedIds));
        while (fields.containsKey(id)) id = id + "_" + (++generatedIds);
        Field field = new Field(id, type, cfg);
        field.wrap = column();
        field.wrap.setPadding(0, dp(3), 0, dp(5));
        String label = MpJson.str(cfg, "label", "");
        if (label.length() > 0) {
            TextView title = new TextView(context);
            title.setText(label);
            title.setTextSize(12);
            title.setTextColor(0xFF555555);
            field.wrap.addView(title);
        }
        field.input = createInput(field);
        if (field.input != null) addFieldInput(field);
        String helper = MpJson.str(cfg, "helper", MpJson.str(cfg, "description", ""));
        if (helper.length() > 0) {
            TextView help = new TextView(context);
            help.setText(helper);
            help.setTextSize(11);
            help.setTextColor(0xFF777777);
            field.wrap.addView(help);
        }
        field.error = new TextView(context);
        field.error.setTextSize(11);
        field.error.setTextColor(0xFFB3261E);
        field.error.setVisibility(View.GONE);
        field.wrap.addView(field.error);
        parent.addView(field.wrap);
        fields.put(id, field);
        field.setValue(field.initialValue(), false);
        return field;
    }

    private void addCounter(Field field) {
        if (!MpJson.bool(field.cfg, "counter", false)) return;
        TextView counter = new TextView(context);
        counter.setTextSize(11);
        counter.setTextColor(0xFF777777);
        counter.setGravity(Gravity.END);
        field.counter = counter;
        field.wrap.addView(counter);
        field.updateCounter();
    }

    private void addFieldInput(Field field) {
        String prefix = MpJson.str(field.cfg, "prefix", "");
        String suffix = MpJson.str(field.cfg, "suffix", "");
        boolean clearable = MpJson.bool(field.cfg, "clearable", false)
                && field.input instanceof EditText;
        boolean resetable = MpJson.bool(field.cfg, "resetable", false);
        boolean copyable = MpJson.bool(field.cfg, "copyable", false);
        if (prefix.length() == 0 && suffix.length() == 0 && !clearable
                && !resetable && !copyable) {
            field.wrap.addView(field.input, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            addCounter(field);
            return;
        }
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        if (prefix.length() > 0) {
            TextView before = new TextView(context);
            before.setText(prefix);
            before.setTextSize(13);
            before.setTextColor(0xFF666666);
            before.setPadding(0, 0, dp(6), 0);
            row.addView(before);
        }
        row.addView(field.input, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        if (clearable) {
            Button clear = new Button(context);
            clear.setText("×");
            clear.setAllCaps(false);
            clear.setTextSize(18);
            clear.setPadding(dp(8), 0, dp(8), 0);
            clear.setContentDescription(localized("Clear", "مسح"));
            clear.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    ((EditText) field.input).setText("");
                    field.setValue("", false);
                    refresh();
                }
            });
            field.clearButton = clear;
            row.addView(clear, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        if (resetable) {
            Button reset = new Button(context);
            reset.setText("↺");
            reset.setAllCaps(false);
            reset.setTextSize(18);
            reset.setPadding(dp(8), 0, dp(8), 0);
            reset.setContentDescription(localized("Reset", "إعادة تعيين"));
            reset.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    field.setValue(field.initialValue(), false);
                    field.touched = false;
                    field.showError(null);
                    refresh();
                }
            });
            field.resetButton = reset;
            row.addView(reset, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        if (copyable) {
            Button copy = new Button(context);
            copy.setText("⧉");
            copy.setAllCaps(false);
            copy.setTextSize(18);
            copy.setPadding(dp(8), 0, dp(8), 0);
            copy.setContentDescription(localized("Copy", "نسخ"));
            copy.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    ClipboardManager clipboard = (ClipboardManager)
                            context.getSystemService(Context.CLIPBOARD_SERVICE);
                    if (clipboard == null) return;
                    String label = MpJson.str(field.cfg, "label", field.id);
                    clipboard.setPrimaryClip(ClipData.newPlainText(label, field.value));
                    Toast.makeText(context, localized("Copied", "تم النسخ"),
                            Toast.LENGTH_SHORT).show();
                }
            });
            field.copyButton = copy;
            row.addView(copy, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        if (suffix.length() > 0) {
            TextView after = new TextView(context);
            after.setText(suffix);
            after.setTextSize(13);
            after.setTextColor(0xFF666666);
            after.setPadding(dp(6), 0, 0, 0);
            row.addView(after);
        }
        field.wrap.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        addCounter(field);
    }

    private View createInput(Field field) {
        Map<String, Object> cfg = field.cfg;
        String type = field.type;
        String input = MpJson.str(cfg, "input", type);
        if ("select".equals(type) || "select".equals(input)) {
            if (MpJson.bool(cfg, "searchable", false)) {
                Button button = new Button(context);
                button.setAllCaps(false);
                button.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                field.searchButton = button;
                button.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        showSearch(field);
                    }
                });
                return button;
            }
            Spinner spinner = new Spinner(context);
            field.spinner = spinner;
            spinner.setAdapter(new ArrayAdapter<String>(context,
                    android.R.layout.simple_spinner_item, new ArrayList<String>()));
            ((ArrayAdapter<?>) spinner.getAdapter()).setDropDownViewResource(
                    android.R.layout.simple_spinner_dropdown_item);
            spinner.setOnItemSelectedListener(new android.widget.AdapterView.OnItemSelectedListener() {
                public void onItemSelected(android.widget.AdapterView<?> parent, View view,
                                           int position, long id) {
                    if (field.updating) return;
                    Object selected = parent.getItemAtPosition(position);
                    field.setValue(selected == null ? "" : selected, false);
                    refresh();
                }

                public void onNothingSelected(android.widget.AdapterView<?> parent) {
                }
            });
            return spinner;
        }
        if ("radio".equals(type) || "radio".equals(input)) {
            RadioGroup group = new RadioGroup(context);
            field.radio = group;
            List<String> options = options(cfg);
            for (String option : options) {
                RadioButton radio = new RadioButton(context);
                radio.setText(option);
                radio.setTag(option);
                group.addView(radio);
            }
            group.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() {
                public void onCheckedChanged(RadioGroup group, int checkedId) {
                    if (field.updating) return;
                    View checked = group.findViewById(checkedId);
                    field.setValue(checked == null ? "" : checked.getTag(), false);
                    refresh();
                }
            });
            return group;
        }
        if ("multiselect".equals(type) || "multiselect".equals(input)) {
            if (MpJson.bool(cfg, "searchable", false)) {
                Button button = new Button(context);
                button.setAllCaps(false);
                button.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
                field.multiSearchButton = button;
                button.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        showMultiSearch(field);
                    }
                });
                return button;
            }
            LinearLayout box = column();
            if (MpJson.bool(cfg, "selectAll", false)) {
                LinearLayout actions = new LinearLayout(context);
                actions.setOrientation(LinearLayout.HORIZONTAL);
                Button all = new Button(context);
                all.setAllCaps(false);
                all.setText(localized("Select all", "تحديد الكل"));
                all.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        setAllMulti(field, true);
                    }
                });
                Button none = new Button(context);
                none.setAllCaps(false);
                none.setText(localized("Clear all", "مسح الكل"));
                none.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        setAllMulti(field, false);
                    }
                });
                actions.addView(all);
                actions.addView(none);
                box.addView(actions);
            }
            LinearLayout checks = column();
            field.multiBox = checks;
            box.addView(checks);
            List<String> options = options(cfg);
            for (String option : options) {
                CheckBox check = new CheckBox(context);
                check.setText(option);
                check.setTag(option);
                check.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                    public void onCheckedChanged(android.widget.CompoundButton button, boolean checked) {
                        if (field.updating) return;
                        field.setValue(field.checkedCsv(), false);
                        refresh();
                    }
                });
                checks.addView(check);
            }
            return box;
        }
        if ("switch".equals(type) || "switch".equals(input)) {
            CheckBox check = new CheckBox(context);
            field.check = check;
            check.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(android.widget.CompoundButton button, boolean checked) {
                    if (field.updating) return;
                    field.setValue(checked ? "true" : "false", false);
                    refresh();
                }
            });
            return check;
        }
        if ("range".equals(type) || "range".equals(input)) {
            LinearLayout box = new LinearLayout(context);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            SeekBar seek = new SeekBar(context);
            field.seek = seek;
            final TextView value = new TextView(context);
            value.setMinWidth(dp(44));
            value.setGravity(Gravity.END);
            field.rangeValue = value;
            seek.setMax((int) Math.max(1, MpJson.num(cfg, "max", 100)));
            seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
                public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                    double min = MpJson.dbl(cfg, "min", 0);
                    double step = MpJson.dbl(cfg, "step", 1);
                    double actual = min + progress * Math.max(0.0001, step);
                    value.setText(ContentExpr.text(actual));
                    if (fromUser) {
                        field.setValue(ContentExpr.text(actual), false);
                        refresh();
                    }
                }

                public void onStartTrackingTouch(SeekBar bar) {
                }

                public void onStopTrackingTouch(SeekBar bar) {
                }
            });
            box.addView(seek, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            box.addView(value);
            return box;
        }
        if ("stepper".equals(type) || "stepper".equals(input)) {
            LinearLayout box = new LinearLayout(context);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            Button minus = new Button(context);
            minus.setText("−");
            Button plus = new Button(context);
            plus.setText("+");
            final EditText value = new EditText(context);
            value.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL
                    | InputType.TYPE_NUMBER_FLAG_SIGNED);
            value.setGravity(Gravity.CENTER);
            field.edit = value;
            minus.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    double step = MpJson.dbl(cfg, "step", 1);
                    field.setValue(ContentExpr.text(ContentExpr.number(field.value, 0) - step));
                    refresh();
                }
            });
            plus.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    double step = MpJson.dbl(cfg, "step", 1);
                    field.setValue(ContentExpr.text(ContentExpr.number(field.value, 0) + step));
                    refresh();
                }
            });
            value.addTextChangedListener(new SimpleWatcher(field));
            box.addView(minus, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            box.addView(value, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            box.addView(plus, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            return box;
        }
        if ("date".equals(type) || "time".equals(type)
                || "date".equals(input) || "time".equals(input)) {
            EditText edit = new EditText(context);
            edit.setFocusable(false);
            edit.setClickable(true);
            field.edit = edit;
            edit.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if ("date".equals(type) || "date".equals(input)) showDate(field);
                    else showTime(field);
                }
            });
            return edit;
        }
        if ("color".equals(type) || "color".equals(input)) {
            LinearLayout box = new LinearLayout(context);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            EditText edit = new EditText(context);
            edit.setHint("#RRGGBB");
            field.edit = edit;
            final View swatch = new View(context);
            swatch.setMinimumWidth(dp(32));
            swatch.setMinimumHeight(dp(32));
            field.swatch = swatch;
            edit.addTextChangedListener(new SimpleWatcher(field));
            box.addView(edit, new LinearLayout.LayoutParams(0,
                    ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            box.addView(swatch, new LinearLayout.LayoutParams(dp(32), dp(32)));
            return box;
        }
        if ("readonly".equals(type) || "readonly".equals(input)) {
            TextView view = new TextView(context);
            view.setTextSize(14);
            view.setTextColor(0xFF333333);
            field.readonly = view;
            return view;
        }
        EditText edit = new EditText(context);
        field.edit = edit;
        edit.setHint(MpJson.str(cfg, "hint", MpJson.str(cfg, "placeholder", "")));
        edit.setTextSize((float) MpJson.dbl(cfg, "size", 14));
        int lines = (int) MpJson.num(cfg, "lines", "multiline".equals(input) ? 3 : 1);
        if ("multiline".equals(input)) {
            edit.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
            edit.setMinLines(Math.max(2, lines));
            edit.setGravity(Gravity.TOP | Gravity.START);
        } else {
            edit.setSingleLine(true);
            edit.setInputType(inputType(input));
        }
        if ("masked".equals(type) || "masked".equals(input)) {
            edit.addTextChangedListener(new MaskWatcher(edit, MpJson.str(cfg, "mask", ""), field));
        } else {
            edit.addTextChangedListener(new SimpleWatcher(field));
        }
        int maxLength = (int) MpJson.num(cfg, "maxLength", 0);
        if (maxLength > 0) {
            edit.setFilters(new InputFilter[]{new InputFilter.LengthFilter(maxLength)});
        }
        return edit;
    }

    private static int inputType(String input) {
        if ("number".equals(input)) {
            return InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_SIGNED;
        }
        if ("decimal".equals(input)) {
            return InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL
                    | InputType.TYPE_NUMBER_FLAG_SIGNED;
        }
        if ("password".equals(input)) {
            return InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD;
        }
        if ("email".equals(input)) {
            return InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS;
        }
        if ("url".equals(input)) {
            return InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_URI;
        }
        if ("phone".equals(input)) return InputType.TYPE_CLASS_PHONE;
        if ("search".equals(input)) return InputType.TYPE_CLASS_TEXT;
        return InputType.TYPE_CLASS_TEXT;
    }

    private void showDate(final Field field) {
        String current = ContentExpr.text(field.value);
        int year = 2000, month = 0, day = 1;
        try {
            String[] parts = current.split("-");
            if (parts.length == 3) {
                year = Integer.parseInt(parts[0]);
                month = Integer.parseInt(parts[1]) - 1;
                day = Integer.parseInt(parts[2]);
            }
        } catch (Exception ignored) {
        }
        android.app.DatePickerDialog picker = new android.app.DatePickerDialog(context,
                new android.app.DatePickerDialog.OnDateSetListener() {
                    public void onDateSet(android.widget.DatePicker view, int y, int m, int d) {
                        field.setValue(String.format("%04d-%02d-%02d", y, m + 1, d));
                        refresh();
                    }
                }, year, month, day);
        long min = dateMillis(MpJson.str(field.cfg, "minDate", ""));
        long max = dateMillis(MpJson.str(field.cfg, "maxDate", ""));
        if (min > 0) picker.getDatePicker().setMinDate(min);
        if (max > 0) picker.getDatePicker().setMaxDate(max);
        picker.show();
    }

    private static long dateMillis(String text) {
        try {
            String[] parts = text.split("-");
            if (parts.length != 3) return -1;
            Calendar calendar = Calendar.getInstance();
            calendar.set(Integer.parseInt(parts[0]), Integer.parseInt(parts[1]) - 1,
                    Integer.parseInt(parts[2]), 0, 0, 0);
            calendar.set(Calendar.MILLISECOND, 0);
            return calendar.getTimeInMillis();
        } catch (Exception ignored) {
            return -1;
        }
    }

    private void showTime(final Field field) {
        String current = ContentExpr.text(field.value);
        int hour = 0, minute = 0;
        try {
            String[] parts = current.split(":");
            if (parts.length >= 2) {
                hour = Integer.parseInt(parts[0]);
                minute = Integer.parseInt(parts[1]);
            }
        } catch (Exception ignored) {
        }
        new android.app.TimePickerDialog(context,
                new android.app.TimePickerDialog.OnTimeSetListener() {
                    public void onTimeSet(android.widget.TimePicker view, int h, int m) {
                        field.setValue(String.format("%02d:%02d", h, m));
                        refresh();
                    }
                }, hour, minute, true).show();
    }

    private void setAllMulti(Field field, boolean checked) {
        if (field.multiBox == null) return;
        field.updating = true;
        for (int i = 0; i < field.multiBox.getChildCount(); i++) {
            View child = field.multiBox.getChildAt(i);
            if (child instanceof CheckBox) ((CheckBox) child).setChecked(checked);
        }
        field.updating = false;
        field.setValue(field.checkedCsv(), false);
        refresh();
    }

    private void showMultiSearch(final Field field) {
        final List<String> options = resolvedOptions(field);
        if (options.isEmpty()) return;
        final Set<String> selected = new LinkedHashSet<String>();
        for (String item : field.value.split(",")) {
            String value = item.trim();
            if (value.length() > 0) selected.add(value);
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        String title = MpJson.str(field.cfg, "label", "");
        if (title.length() > 0) builder.setTitle(title);
        LinearLayout box = column();
        final EditText filter = new EditText(context);
        filter.setSingleLine(true);
        filter.setHint(localized("Search", "بحث"));
        final ListView list = new ListView(context);
        final ArrayAdapter<String> adapter = new ArrayAdapter<String>(context,
                android.R.layout.simple_list_item_1, new ArrayList<String>(options)) {
            @Override
            public View getView(int position, View convertView, ViewGroup parent) {
                CheckBox check = convertView instanceof CheckBox
                        ? (CheckBox) convertView : new CheckBox(context);
                String item = getItem(position);
                check.setText(item);
                check.setChecked(selected.contains(item));
                check.setClickable(false);
                check.setFocusable(false);
                return check;
            }
        };
        list.setAdapter(adapter);
        if (MpJson.bool(field.cfg, "selectAll", false)) {
            LinearLayout actions = new LinearLayout(context);
            actions.setOrientation(LinearLayout.HORIZONTAL);
            Button all = new Button(context);
            all.setAllCaps(false);
            all.setText(localized("Select all", "تحديد الكل"));
            all.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    selected.clear();
                    selected.addAll(options);
                    adapter.notifyDataSetChanged();
                }
            });
            Button none = new Button(context);
            none.setAllCaps(false);
            none.setText(localized("Clear all", "مسح الكل"));
            none.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    selected.clear();
                    adapter.notifyDataSetChanged();
                }
            });
            actions.addView(all);
            actions.addView(none);
            box.addView(actions);
        }
        filter.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            public void onTextChanged(CharSequence s, int start, int before, int count) {
                adapter.getFilter().filter(s);
            }

            public void afterTextChanged(Editable s) {
            }
        });
        list.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
            public void onItemClick(android.widget.AdapterView<?> parent, View view,
                                    int position, long id) {
                String item = adapter.getItem(position);
                if (item == null) return;
                if (!selected.remove(item)) selected.add(item);
                adapter.notifyDataSetChanged();
            }
        });
        box.addView(filter, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        box.addView(list, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(280)));
        builder.setView(box);
        builder.setPositiveButton(localized("OK", "موافق"),
                new android.content.DialogInterface.OnClickListener() {
                    public void onClick(android.content.DialogInterface dialog, int which) {
                        StringBuilder joined = new StringBuilder();
                        for (String item : options) {
                            if (!selected.contains(item)) continue;
                            if (joined.length() > 0) joined.append(',');
                            joined.append(item);
                        }
                        field.setValue(joined.toString(), false);
                        refresh();
                    }
                });
        builder.setNegativeButton(localized("Cancel", "إلغاء"), null);
        builder.create().show();
    }

    private void showSearch(final Field field) {
        final List<String> options = resolvedOptions(field);
        if (options.isEmpty()) return;
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        String title = MpJson.str(field.cfg, "label", "");
        if (title.length() > 0) builder.setTitle(title);
        LinearLayout box = column();
        final EditText filter = new EditText(context);
        filter.setSingleLine(true);
        filter.setHint(localized("Search", "بحث"));
        final ListView list = new ListView(context);
        final ArrayAdapter<String> adapter = new ArrayAdapter<String>(context,
                android.R.layout.simple_list_item_1, new ArrayList<String>(options));
        list.setAdapter(adapter);
        filter.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            public void onTextChanged(CharSequence s, int start, int before, int count) {
                adapter.getFilter().filter(s);
            }

            public void afterTextChanged(Editable s) {
            }
        });
        box.addView(filter, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        box.addView(list, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(280)));
        builder.setView(box);
        builder.setNegativeButton(localized("Cancel", "إلغاء"), null);
        final AlertDialog dialog = builder.create();
        list.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
            public void onItemClick(android.widget.AdapterView<?> parent, View view,
                                    int position, long id) {
                String selected = adapter.getItem(position);
                if (selected != null) field.setValue(selected);
                refresh();
                dialog.dismiss();
            }
        });
        dialog.show();
    }

    private static boolean visibleInHierarchy(View view) {
        View current = view;
        while (current != null) {
            if (current.getVisibility() != View.VISIBLE) return false;
            Object parent = current.getParent();
            current = parent instanceof View ? (View) parent : null;
        }
        return true;
    }

    private void collectValues() {
        for (Field field : fields.values()) {
            values.put(field.id, field.value);
        }
    }

    private void updateOptions() {
        for (Field field : fields.values()) {
            List<String> next = resolvedOptions(field);
            if (next.isEmpty()) next.add("");
            if (field.spinner != null) updateSpinner(field, next);
            if (field.searchButton != null) updateSearch(field, next);
            if (field.multiSearchButton != null) updateMultiSearch(field, next);
            if (field.radio != null) updateRadio(field, next);
            if (field.multiBox != null) updateMulti(field, next);
        }
    }

    private List<String> resolvedOptions(Field field) {
        List<String> next = options(field.cfg);
        String sourceId = MpJson.str(field.cfg, "optionsFrom", "");
        if (sourceId.length() > 0) {
            Object source = values.get(sourceId);
            Map<String, Object> map = MpJson.obj(field.cfg.get("optionMap"));
            if (map != null) {
                List<Object> mapped = MpJson.arr(map.get(String.valueOf(source)));
                if (mapped != null) next = strings(mapped);
            }
        }
        String expr = MpJson.str(field.cfg, "optionsExpr", "");
        if (expr.length() > 0) {
            next = splitOptions(ContentExpr.text(eval(expr)));
        }
        return next;
    }

    private void updateSpinner(Field field, List<String> next) {
        List<String> current = new ArrayList<String>();
        for (int i = 0; i < field.spinner.getCount(); i++) {
            current.add(String.valueOf(field.spinner.getItemAtPosition(i)));
        }
        if (current.equals(next)) return;
        ArrayAdapter<String> adapter = new ArrayAdapter<String>(context,
                android.R.layout.simple_spinner_item, next);
        adapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        field.updating = true;
        field.spinner.setAdapter(adapter);
        int index = next.indexOf(field.value);
        if (index < 0) index = 0;
        field.spinner.setSelection(index);
        field.value = next.get(index);
        values.put(field.id, field.value);
        field.updating = false;
    }

    private void updateSearch(Field field, List<String> next) {
        if (!next.contains(field.value)) {
            field.value = next.get(0);
            values.put(field.id, field.value);
        }
        field.searchButton.setText(field.value);
    }

    private void updateMultiSearch(Field field, List<String> next) {
        List<String> selected = new ArrayList<String>();
        for (String item : field.value.split(",")) {
            String value = item.trim();
            if (value.length() > 0 && next.contains(value)) selected.add(value);
        }
        StringBuilder joined = new StringBuilder();
        for (String value : selected) {
            if (joined.length() > 0) joined.append(',');
            joined.append(value);
        }
        field.value = joined.toString();
        values.put(field.id, field.value);
        field.multiSearchButton.setText(field.value.length() == 0
                ? localized("Select...", "اختر...") : field.value);
    }

    private void updateRadio(Field field, List<String> next) {
        if (sameOptions(field.radio, next)) return;
        String current = field.value;
        field.updating = true;
        field.radio.removeAllViews();
        for (String option : next) {
            RadioButton radio = new RadioButton(context);
            radio.setText(option);
            radio.setTag(option);
            radio.setChecked(option.equals(current));
            field.radio.addView(radio);
        }
        if (!next.contains(current)) {
            current = next.get(0);
            field.value = current;
            values.put(field.id, current);
            if (field.radio.getChildCount() > 0) {
                ((RadioButton) field.radio.getChildAt(0)).setChecked(true);
            }
        }
        field.updating = false;
    }

    private void updateMulti(Field field, List<String> next) {
        if (sameOptions(field.multiBox, next)) return;
        List<String> selected = splitOptions(field.value);
        field.updating = true;
        field.multiBox.removeAllViews();
        for (String option : next) {
            CheckBox check = new CheckBox(context);
            check.setText(option);
            check.setTag(option);
            check.setChecked(selected.contains(option));
            check.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
                public void onCheckedChanged(android.widget.CompoundButton button, boolean checked) {
                    if (field.updating) return;
                    field.setValue(field.checkedCsv(), false);
                    refresh();
                }
            });
            field.multiBox.addView(check);
        }
        List<String> kept = new ArrayList<String>();
        for (String value : selected) {
            if (next.contains(value)) kept.add(value);
        }
        field.value = joinOptions(kept);
        values.put(field.id, field.value);
        field.updating = false;
    }

    private static boolean sameOptions(ViewGroup group, List<String> next) {
        if (group == null || group.getChildCount() != next.size()) return false;
        for (int i = 0; i < next.size(); i++) {
            Object tag = group.getChildAt(i).getTag();
            if (tag == null || !next.get(i).equals(String.valueOf(tag))) return false;
        }
        return true;
    }

    private static String joinOptions(List<String> values) {
        StringBuilder out = new StringBuilder();
        for (String value : values) {
            if (out.length() > 0) out.append(',');
            out.append(value);
        }
        return out.toString();
    }

    private void updateComputed() {
        for (Field field : fields.values()) {
            String expr = MpJson.str(field.cfg, "compute", "");
            if (expr.length() == 0) continue;
            Object value = eval(expr);
            field.setValue(value, false);
            values.put(field.id, field.value);
        }
    }

    private void updateResults() {
        for (ResultView result : results) {
            String expr = MpJson.str(result.cfg, "expr", "");
            if (expr.length() == 0) continue;
            Object value = eval(expr);
            String text = ContentExpr.text(value);
            String format = MpJson.str(result.cfg, "format", "");
            if ("fixed2".equals(format)) text = String.format("%.2f", ContentExpr.number(value, 0));
            else if ("percent".equals(format)) text = ContentExpr.text(ContentExpr.number(value, 0) * 100) + "%";
            result.view.setText(text);
        }
    }

    private void updateProgress() {
        for (ProgressView progress : progresses) {
            String expr = MpJson.str(progress.cfg, "expr", "");
            if (expr.length() == 0) continue;
            int value = (int) Math.max(0, Math.min(progress.max,
                    ContentExpr.number(eval(expr), 0)));
            progress.bar.setProgress(value);
            if (progress.value != null) {
                boolean show = MpJson.bool(progress.cfg, "showValue", true);
                progress.value.setVisibility(show ? View.VISIBLE : View.GONE);
                if (show) {
                    String text = progress.max == 100 ? value + "%" : value + "/" + progress.max;
                    progress.value.setText(text);
                }
            }
        }
    }

    private void updateVisibility() {
        for (Element element : elements) {
            String expr = MpJson.str(element.cfg, "visibleIf", "");
            element.view.setVisibility(expr.length() == 0 || ContentExpr.truth(eval(expr))
                    ? View.VISIBLE : View.GONE);
        }
    }

    private void updateEnabled() {
        for (Field field : fields.values()) {
            String expr = MpJson.str(field.cfg, "enableIf", "");
            boolean enabled = expr.length() == 0 || ContentExpr.truth(eval(expr));
            boolean readOnly = MpJson.bool(field.cfg, "readOnly", false)
                    || MpJson.str(field.cfg, "compute", "").length() > 0;
            boolean active = enabled && !readOnly;
            if (field.input != null) setEnabledRecursive(field.input, active);
            if (field.edit != null) field.edit.setEnabled(active);
            if (field.spinner != null) field.spinner.setEnabled(active);
            if (field.searchButton != null) field.searchButton.setEnabled(active);
            if (field.multiSearchButton != null) field.multiSearchButton.setEnabled(active);
            if (field.clearButton != null) field.clearButton.setEnabled(active);
            if (field.resetButton != null) field.resetButton.setEnabled(active);
            if (field.check != null) field.check.setEnabled(active);
            if (field.radio != null) setEnabledRecursive(field.radio, active);
            if (field.multiBox != null) setEnabledRecursive(field.multiBox, active);
            if (field.seek != null) field.seek.setEnabled(active);
        }
        for (ButtonView button : buttons) {
            String expr = MpJson.str(button.cfg, "enabledIf", "");
            button.view.setEnabled(expr.length() == 0 || ContentExpr.truth(eval(expr)));
        }
    }

    private static void setEnabledRecursive(View view, boolean enabled) {
        view.setEnabled(enabled);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                setEnabledRecursive(group.getChildAt(i), enabled);
            }
        }
    }

    private void updatePages() {
        if (pages.size() < 2) return;
        int active = -1;
        for (int i = 0; i < pages.size(); i++) {
            PageView page = pages.get(i);
            String expr = MpJson.str(page.cfg, "visibleIf", "");
            boolean visible = expr.length() == 0 || ContentExpr.truth(eval(expr));
            page.tab.setVisibility(visible ? View.VISIBLE : View.GONE);
            if (visible && active < 0) active = i;
            if (!visible) page.view.setVisibility(View.GONE);
        }
        if (active >= 0 && pages.get(active).view.getVisibility() != View.VISIBLE) {
            selectPage(active);
        } else {
            updatePageNav();
        }
    }

    private void updateButtons() {
        for (ButtonView button : buttons) {
            String expr = MpJson.str(button.cfg, "textExpr", "");
            if (expr.length() > 0) button.view.setText(ContentExpr.text(eval(expr)));
        }
    }

    private Object eval(String expression) {
        return ContentExpr.eval(expression, values);
    }

    private List<String> options(Map<String, Object> cfg) {
        List<String> out = new ArrayList<String>();
        Object raw = cfg.get("options");
        if (raw instanceof List) out.addAll(strings((List<Object>) raw));
        else if (raw != null) out.addAll(splitOptions(String.valueOf(raw)));
        String expr = MpJson.str(cfg, "optionsExpr", "");
        if (expr.length() > 0) out = splitOptions(ContentExpr.text(eval(expr)));
        return out;
    }

    private static List<String> strings(List<Object> values) {
        List<String> out = new ArrayList<String>();
        for (Object value : values) out.add(ContentExpr.text(value));
        return out;
    }

    private static List<String> splitOptions(String text) {
        List<String> out = new ArrayList<String>();
        if (text == null) return out;
        String[] parts = text.split("[|,\\n]");
        for (String part : parts) {
            String value = part.trim();
            if (value.length() > 0) out.add(value);
        }
        return out;
    }

    private TextView textView(String value, Map<String, Object> cfg) {
        TextView view = new TextView(context);
        if (MpJson.bool(cfg, "html", false)) view.setText(Html.fromHtml(value));
        else view.setText(value);
        styleText(view, cfg);
        int padding = (int) MpJson.num(cfg, "padding", 2);
        view.setPadding(0, dp(padding), 0, dp(padding));
        return view;
    }

    private TextView sectionTitle(String value, Map<String, Object> cfg) {
        TextView view = new TextView(context);
        view.setText(value);
        view.setTextSize(15);
        view.setTypeface(Typeface.DEFAULT_BOLD);
        view.setTextColor(color(MpJson.str(cfg, "titleColor", "#222222"), 0xFF222222));
        return view;
    }

    private void styleText(TextView view, Map<String, Object> cfg) {
        float size = (float) MpJson.dbl(cfg, "size", 0);
        if (size > 0) view.setTextSize(size);
        String color = MpJson.str(cfg, "color", "");
        if (color.length() > 0) view.setTextColor(color(color, 0xFF222222));
        int style = 0;
        if (MpJson.bool(cfg, "bold", false)) style |= Typeface.BOLD;
        if (MpJson.bool(cfg, "italic", false)) style |= Typeface.ITALIC;
        if (style != 0) view.setTypeface(view.getTypeface(), style);
        String align = MpJson.str(cfg, "align", "");
        if ("center".equals(align)) view.setGravity(Gravity.CENTER);
        else if ("end".equals(align) || "right".equals(align)) view.setGravity(Gravity.END);
        else view.setGravity(Gravity.START);
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private void applyBox(LinearLayout box, Map<String, Object> cfg) {
        String bg = MpJson.str(cfg, "background", "");
        float radius = (float) MpJson.dbl(cfg, "radius", 0);
        float stroke = (float) MpJson.dbl(cfg, "strokeWidth", 0);
        if (bg.length() == 0 && radius <= 0 && stroke <= 0) return;
        GradientDrawable drawable = new GradientDrawable();
        drawable.setColor(color(bg, 0x00FFFFFF));
        if (radius > 0) drawable.setCornerRadius(dp(radius));
        if (stroke > 0) drawable.setStroke(dp(stroke),
                color(MpJson.str(cfg, "stroke", "#22000000"), 0x22000000));
        box.setBackground(drawable);
        int pad = (int) MpJson.num(cfg, "padding", 8);
        box.setPadding(dp(pad), dp(pad), dp(pad), dp(pad));
    }

    private int dp(int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private int dp(float value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static int color(String value, int fallback) {
        if (value == null || value.trim().isEmpty()) return fallback;
        try {
            String text = value.trim();
            if (!text.startsWith("#")) return fallback;
            if (text.length() == 4) {
                char r = text.charAt(1), g = text.charAt(2), b = text.charAt(3);
                text = "#FF" + r + r + g + g + b + b;
            } else if (text.length() == 5) {
                char a = text.charAt(1), r = text.charAt(2), g = text.charAt(3), b = text.charAt(4);
                text = "#" + a + a + r + r + g + g + b + b;
            } else if (text.length() == 7) {
                text = "#FF" + text.substring(1);
            }
            return Color.parseColor(text);
        } catch (Exception ignored) {
            return fallback;
        }
    }

    private final class SimpleWatcher implements TextWatcher {
        private final Field field;

        SimpleWatcher(Field field) {
            this.field = field;
        }

        public void beforeTextChanged(CharSequence s, int start, int count, int after) {
        }

        public void onTextChanged(CharSequence s, int start, int before, int count) {
        }

        public void afterTextChanged(Editable s) {
            if (field.updating) return;
            field.value = s.toString();
            field.touched = true;
            field.updateCounter();
            if (!refreshing) refresh();
        }
    }

    private final class MaskWatcher implements TextWatcher {
        private final EditText edit;
        private final String mask;
        private final Field field;
        private boolean busy;

        MaskWatcher(EditText edit, String mask, Field field) {
            this.edit = edit;
            this.mask = mask == null ? "" : mask;
            this.field = field;
        }

        public void beforeTextChanged(CharSequence s, int start, int count, int after) {
        }

        public void onTextChanged(CharSequence s, int start, int before, int count) {
        }

        public void afterTextChanged(Editable s) {
            if (busy) return;
            String raw = s.toString();
            String formatted = applyMask(raw, mask);
            if (!formatted.equals(raw)) {
                busy = true;
                edit.setText(formatted);
                edit.setSelection(formatted.length());
                busy = false;
            }
            if (field.updating) return;
            field.value = formatted;
            field.touched = true;
            field.updateCounter();
            if (!refreshing) refresh();
        }
    }

    private static String applyMask(String raw, String mask) {
        if (mask == null || mask.isEmpty()) return raw;
        StringBuilder out = new StringBuilder();
        int r = 0;
        for (int i = 0; i < mask.length() && r < raw.length(); i++) {
            char m = mask.charAt(i);
            if (m == '#' || m == 'A' || m == '9') {
                while (r < raw.length()) {
                    char c = raw.charAt(r++);
                    if (m == '9' && !Character.isDigit(c)) continue;
                    if (m == 'A' && !Character.isLetter(c)) continue;
                    out.append(c);
                    break;
                }
            } else {
                out.append(m);
            }
        }
        return out.toString();
    }

    private final class Field {
        final String id;
        final String type;
        final Map<String, Object> cfg;
        LinearLayout wrap;
        View input;
        EditText edit;
        Spinner spinner;
        Button searchButton;
        Button multiSearchButton;
        Button clearButton;
        Button resetButton;
        Button copyButton;
        TextView counter;
        CheckBox check;
        RadioGroup radio;
        LinearLayout multiBox;
        SeekBar seek;
        TextView rangeValue;
        TextView error;
        TextView readonly;
        View swatch;
        String value = "";
        boolean updating;
        boolean touched;

        Field(String id, String type, Map<String, Object> cfg) {
            this.id = id;
            this.type = type;
            this.cfg = cfg;
        }

        String initialValue() {
            Object value = cfg.get("value");
            if (value == null) value = cfg.get("default");
            return ContentExpr.text(value);
        }

        void setValue(Object raw) {
            setValue(raw, true);
        }

        void setValue(Object raw, boolean touch) {
            String next = ContentExpr.text(raw);
            value = next;
            if (touch) touched = true;
            updating = true;
            try {
                if (edit != null && !next.equals(edit.getText().toString())) {
                    edit.setText(next);
                }
                if (check != null) check.setChecked(ContentExpr.truth(next));
                if (searchButton != null) searchButton.setText(next);
                if (multiSearchButton != null) {
                    multiSearchButton.setText(next.length() == 0
                            ? localized("Select...", "اختر...") : next);
                }
                if (spinner != null) {
                    for (int i = 0; i < spinner.getCount(); i++) {
                        if (next.equals(String.valueOf(spinner.getItemAtPosition(i)))) {
                            spinner.setSelection(i);
                            break;
                        }
                    }
                }
                if (radio != null) {
                    for (int i = 0; i < radio.getChildCount(); i++) {
                        View child = radio.getChildAt(i);
                        if (child instanceof RadioButton) {
                            ((RadioButton) child).setChecked(next.equals(child.getTag()));
                        }
                    }
                }
                if (multiBox != null) {
                    List<String> selected = splitOptions(next);
                    for (int i = 0; i < multiBox.getChildCount(); i++) {
                        View child = multiBox.getChildAt(i);
                        if (child instanceof CheckBox) {
                            ((CheckBox) child).setChecked(selected.contains(child.getTag()));
                        }
                    }
                }
                if (seek != null) {
                    double min = MpJson.dbl(cfg, "min", 0);
                    double step = Math.max(0.0001, MpJson.dbl(cfg, "step", 1));
                    seek.setProgress((int) Math.max(0, (ContentExpr.number(next, 0) - min) / step));
                }
                if (rangeValue != null) rangeValue.setText(next);
                if (readonly != null) readonly.setText(next);
                if (swatch != null) swatch.setBackgroundColor(color(next, 0xFFFFFFFF));
                updateCounter();
            } finally {
                updating = false;
            }
        }

        void updateCounter() {
            if (counter == null) return;
            int length = value == null ? 0 : value.length();
            int max = (int) MpJson.num(cfg, "maxLength", 0);
            counter.setText(max > 0 ? length + "/" + max : String.valueOf(length));
        }

        String checkedCsv() {
            if (multiBox == null) return "";
            StringBuilder out = new StringBuilder();
            for (int i = 0; i < multiBox.getChildCount(); i++) {
                View child = multiBox.getChildAt(i);
                if (child instanceof CheckBox && ((CheckBox) child).isChecked()) {
                    if (out.length() > 0) out.append(',');
                    out.append(child.getTag());
                }
            }
            return out.toString();
        }

        String validate() {
            if (MpJson.bool(cfg, "readOnly", false)
                    && MpJson.str(cfg, "compute", "").length() == 0) return null;
            String text = value == null ? "" : value.trim();
            boolean required = MpJson.bool(cfg, "required", false);
            String requiredIf = MpJson.str(cfg, "requiredIf", "");
            if (requiredIf.length() > 0 && ContentExpr.truth(eval(requiredIf))) required = true;
            String message = MpJson.str(cfg, "error", "");
            if (required && text.isEmpty()) {
                return message.isEmpty() ? localized("Required", "مطلوب") : message;
            }
            int minSelections = (int) MpJson.num(cfg, "minSelections", 0);
            int maxSelections = (int) MpJson.num(cfg, "maxSelections", 0);
            if (minSelections > 0 || maxSelections > 0) {
                int count = splitOptions(text).size();
                if (count < minSelections) {
                    return message.isEmpty()
                            ? localized("Too few selections", "اختيارات قليلة جداً") : message;
                }
                if (maxSelections > 0 && count > maxSelections) {
                    return message.isEmpty()
                            ? localized("Too many selections", "اختيارات كثيرة جداً") : message;
                }
            }
            if (text.isEmpty()) return null;
            String input = MpJson.str(cfg, "input", type);
            if ("number".equals(input) || "decimal".equals(input) || "range".equals(type)
                    || "stepper".equals(type) || "range".equals(input) || "stepper".equals(input)) {
                try {
                    double number = Double.parseDouble(text);
                    double min = MpJson.dbl(cfg, "min", Double.NEGATIVE_INFINITY);
                    double max = MpJson.dbl(cfg, "max", Double.POSITIVE_INFINITY);
                    if (number < min || number > max) {
                        return message.isEmpty()
                                ? localized("Out of range", "خارج النطاق") : message;
                    }
                } catch (Exception e) {
                    return message.isEmpty()
                            ? localized("Enter a number", "أدخل رقماً") : message;
                }
            }
            int minLength = (int) MpJson.num(cfg, "minLength", 0);
            int maxLength = (int) MpJson.num(cfg, "maxLength", 0);
            if (minLength > 0 && text.length() < minLength) {
                return message.isEmpty()
                        ? localized("Too short", "قصير جداً") : message;
            }
            if (maxLength > 0 && text.length() > maxLength) {
                return message.isEmpty()
                        ? localized("Too long", "طويل جداً") : message;
            }
            String pattern = MpJson.str(cfg, "pattern", "");
            if (pattern.length() > 0) {
                try {
                    if (!text.matches(pattern)) {
                        return message.isEmpty()
                                ? localized("Invalid format", "تنسيق غير صالح") : message;
                    }
                } catch (Exception ignored) {
                }
            }
            if ("email".equals(input)
                    && !android.util.Patterns.EMAIL_ADDRESS.matcher(text).matches()) {
                return message.isEmpty()
                        ? localized("Invalid email", "بريد إلكتروني غير صالح") : message;
            }
            if ("url".equals(input)
                    && !android.util.Patterns.WEB_URL.matcher(text).matches()) {
                return message.isEmpty()
                        ? localized("Invalid URL", "رابط غير صالح") : message;
            }
            if ("phone".equals(input)
                    && !android.util.Patterns.PHONE.matcher(text).matches()) {
                return message.isEmpty()
                        ? localized("Invalid phone", "رقم هاتف غير صالح") : message;
            }
            if (("color".equals(type) || "color".equals(input))
                    && !text.matches("#([0-9a-fA-F]{3}|[0-9a-fA-F]{4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})")) {
                return message.isEmpty()
                        ? localized("Invalid color", "لون غير صالح") : message;
            }
            if (("date".equals(type) || "date".equals(input))
                    && !text.matches("\\d{4}-\\d{2}-\\d{2}")) {
                return message.isEmpty()
                        ? localized("Use YYYY-MM-DD", "استخدم YYYY-MM-DD") : message;
            }
            if ("date".equals(type) || "date".equals(input)) {
                String minDate = MpJson.str(cfg, "minDate", "");
                String maxDate = MpJson.str(cfg, "maxDate", "");
                if (minDate.length() > 0 && text.compareTo(minDate) < 0) {
                    return message.isEmpty()
                            ? localized("Date is before minimum", "التاريخ قبل الحد الأدنى") : message;
                }
                if (maxDate.length() > 0 && text.compareTo(maxDate) > 0) {
                    return message.isEmpty()
                            ? localized("Date is after maximum", "التاريخ بعد الحد الأقصى") : message;
                }
            }
            if (("time".equals(type) || "time".equals(input))
                    && !text.matches("\\d{2}:\\d{2}")) {
                return message.isEmpty()
                        ? localized("Use HH:MM", "استخدم HH:MM") : message;
            }
            if ("time".equals(type) || "time".equals(input)) {
                String minTime = MpJson.str(cfg, "minTime", "");
                String maxTime = MpJson.str(cfg, "maxTime", "");
                if (minTime.length() > 0 && text.compareTo(minTime) < 0) {
                    return message.isEmpty()
                            ? localized("Time is before minimum", "الوقت قبل الحد الأدنى") : message;
                }
                if (maxTime.length() > 0 && text.compareTo(maxTime) > 0) {
                    return message.isEmpty()
                            ? localized("Time is after maximum", "الوقت بعد الحد الأقصى") : message;
                }
            }
            String validIf = MpJson.str(cfg, "validIf", "");
            if (validIf.length() > 0 && !ContentExpr.truth(eval(validIf))) {
                return message.isEmpty()
                        ? localized("Invalid value", "قيمة غير صالحة") : message;
            }
            return null;
        }

        void showError(String message) {
            if (error == null) return;
            if (message == null) {
                error.setVisibility(View.GONE);
            } else {
                error.setText(message);
                error.setVisibility(View.VISIBLE);
            }
        }
    }

    private static final class Element {
        final Map<String, Object> cfg;
        final View view;

        Element(Map<String, Object> cfg, View view) {
            this.cfg = cfg;
            this.view = view;
        }
    }

    private static final class ResultView {
        final Map<String, Object> cfg;
        final TextView view;

        ResultView(Map<String, Object> cfg, TextView view) {
            this.cfg = cfg;
            this.view = view;
        }
    }

    private static final class SummaryView {
        final Map<String, Object> cfg;
        final TextView view;

        SummaryView(Map<String, Object> cfg, TextView view) {
            this.cfg = cfg;
            this.view = view;
        }
    }

    private static final class ProgressView {
        final Map<String, Object> cfg;
        final ProgressBar bar;
        final int max;
        final TextView value;

        ProgressView(Map<String, Object> cfg, ProgressBar bar, int max, TextView value) {
            this.cfg = cfg;
            this.bar = bar;
            this.max = max;
            this.value = value;
        }
    }

    private static final class ButtonView {
        final Map<String, Object> cfg;
        final Button view;

        ButtonView(Map<String, Object> cfg, Button view) {
            this.cfg = cfg;
            this.view = view;
        }
    }

    private static final class PageView {
        final Map<String, Object> cfg;
        final View view;
        final Button tab;
        final int index;
        final String title;
        boolean invalid;

        PageView(Map<String, Object> cfg, View view, Button tab, int index, String title) {
            this.cfg = cfg;
            this.view = view;
            this.tab = tab;
            this.index = index;
            this.title = title;
        }
    }
}
