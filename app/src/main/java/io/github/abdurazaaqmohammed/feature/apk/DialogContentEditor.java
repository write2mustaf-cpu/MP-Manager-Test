package io.github.abdurazaaqmohammed.feature.apk;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.text.InputType;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.TextView;

import com.google.android.material.card.MaterialCardView;
import com.google.android.material.materialswitch.MaterialSwitch;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import mpovl.engine.MpDialogEngine;
import mpovl.engine.MpJson;

/** Visual editor for the interactive dialog content schema. */
final class DialogContentEditor {

    private static final String[] FIELD_TYPES = {
            "text", "multiline", "number", "decimal", "password", "search", "email", "url",
            "phone", "date", "time", "color", "range", "file", "readonly", "masked",
            "select", "switch", "radio", "multiselect", "stepper"
    };
    private static final String[] ELEMENT_TYPES = {
            "text", "field", "select", "switch", "range", "stepper", "radio", "multiselect",
            "date", "time", "color", "file", "masked", "readonly", "image", "card", "section",
            "tabs", "table", "summary", "progress", "result", "button", "spacer", "divider",
            "component"
    };

    private final Context context;
    private final DialogUi ui;
    private final DialogContentConfig config;
    private final Runnable onChange;
    private final Map<String, Object> root;
    private LinearLayout pagesBox;
    private Runnable render;

    private DialogContentEditor(Context context, DialogContentConfig config, Runnable onChange) {
        this.context = context;
        this.ui = new DialogUi(context);
        this.config = config;
        this.onChange = onChange;
        this.root = parseContent(config.json);
    }

    static void show(Context context, DialogContentConfig config, Runnable onChange) {
        new DialogContentEditor(context, config, onChange).open();
    }

    private void open() {
        LinearLayout form = ui.form();
        form.addView(ui.caption("Build pages, fields, lists, images, tables, calculations and "
                + "nested sections inside one dialog. Fields are saved as JSON and stay "
                + "compatible with existing dialogs."));
        pagesBox = ui.column();
        form.addView(pagesBox);
        form.addView(ui.primary("Add page", v -> addPage()));
        LinearLayout tools = ui.row();
        DialogUi.addPair(tools, ui.secondary("Components", v -> openComponents()),
                ui.secondary("JSON", v -> rawJson()));
        form.addView(tools);
        form.addView(ui.secondary("Preview", v -> preview()));
        render = this::render;
        render.run();
        ui.dialog("Dialog content", form, "Save", () -> {
            config.json = MpJson.stringify(root);
            if (onChange != null) onChange.run();
        }, "Cancel", null, 0.9f);
    }

    private void render() {
        if (pagesBox == null) return;
        pagesBox.removeAllViews();
        List<Object> pages = pages();
        if (pages.isEmpty()) {
            pagesBox.addView(ui.caption("No pages yet. Add a page to begin."));
            return;
        }
        for (int i = 0; i < pages.size(); i++) {
            final int index = i;
            Map<String, Object> page = MpJson.obj(pages.get(i));
            if (page == null) continue;
            pagesBox.addView(pageCard(page, index));
        }
    }

    private View pageCard(Map<String, Object> page, int index) {
        MaterialCardView card = ui.card();
        LinearLayout header = ui.row();
        TextView title = ui.sectionTitle((index + 1) + ". "
                + MpJson.str(page, "title", "Page " + (index + 1)));
        header.addView(title, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        header.addView(ui.overflow(v -> pageMenu(v, page, index)));
        card.addView(header);
        card.addView(ui.caption(elements(page).size() + " elements"
                + (MpJson.str(page, "visibleIf", "").isEmpty() ? "" : " · conditional")));
        LinearLayout list = ui.column();
        List<Object> elements = elements(page);
        for (int i = 0; i < elements.size(); i++) {
            Map<String, Object> element = MpJson.obj(elements.get(i));
            if (element == null) continue;
            list.addView(elementRow(element, i, page));
        }
        if (elements.isEmpty()) list.addView(ui.caption("No elements in this page."));
        card.addView(list);
        card.addView(ui.secondary("Add element", v -> addElement(page)));
        return card;
    }

    private View elementRow(Map<String, Object> element, int index,
                            Map<String, Object> page) {
        LinearLayout row = ui.row();
        LinearLayout info = ui.column();
        info.addView(ui.body(typeLabel(MpJson.str(element, "type", "text")) + " · "
                + elementSummary(element)));
        String id = MpJson.str(element, "id", "");
        if (!id.isEmpty()) info.addView(ui.caption("id: " + id));
        row.addView(info, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(ui.overflow(v -> elementMenu(v, element, index, page)));
        return row;
    }

    private void pageMenu(View anchor, Map<String, Object> page, int index) {
        PopupMenu menu = new PopupMenu(context, anchor);
        menu.getMenu().add(0, 1, 0, "Edit page");
        menu.getMenu().add(0, 2, 1, "Add element");
        menu.getMenu().add(0, 3, 2, "Save as component");
        menu.getMenu().add(0, 4, 3, "Move up");
        menu.getMenu().add(0, 5, 4, "Move down");
        menu.getMenu().add(0, 6, 5, "Duplicate page");
        menu.getMenu().add(0, 7, 6, "Delete page");
        menu.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case 1: editPage(page, index); break;
                case 2: addElement(page); break;
                case 3: saveComponent(page); break;
                case 4: move(pages(), index, -1); render.run(); break;
                case 5: move(pages(), index, 1); render.run(); break;
                case 6: duplicatePage(page, index); break;
                case 7:
                    if (pages().size() > 1) {
                        pages().remove(index);
                        render.run();
                    }
                    break;
                default: break;
            }
            return true;
        });
        menu.show();
    }

    private void elementMenu(View anchor, Map<String, Object> element, int index,
                             Map<String, Object> page) {
        PopupMenu menu = new PopupMenu(context, anchor);
        menu.getMenu().add(0, 1, 0, "Edit properties");
        menu.getMenu().add(0, 2, 1, "Duplicate");
        menu.getMenu().add(0, 3, 2, "Move up");
        menu.getMenu().add(0, 4, 3, "Move down");
        menu.getMenu().add(0, 5, 4, "Delete");
        menu.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case 1: editElement(element, index); break;
                case 2: duplicateElement(element, index, page); break;
                case 3: move(elements(page), index, -1); render.run(); break;
                case 4: move(elements(page), index, 1); render.run(); break;
                case 5: elements(page).remove(index); render.run(); break;
                default: break;
            }
            return true;
        });
        menu.show();
    }

    private void duplicateElement(Map<String, Object> element, int index,
                                  Map<String, Object> page) {
        Map<String, Object> copy = parseMapStrict(MpJson.stringify(element));
        if (copy == null) return;
        copy.put("id", MpJson.str(copy, "id", "element") + "_copy"
                + System.currentTimeMillis());
        elements(page).add(index + 1, copy);
        render.run();
    }

    private void duplicatePage(Map<String, Object> page, int index) {
        Map<String, Object> copy = parseMapStrict(MpJson.stringify(page));
        if (copy == null) return;
        String base = MpJson.str(copy, "id", "page");
        copy.put("id", base + "_copy" + System.currentTimeMillis());
        copy.put("title", MpJson.str(copy, "title", "Page") + " copy");
        pages().add(index + 1, copy);
        render.run();
    }

    private void addPage() {
        Map<String, Object> page = new LinkedHashMap<>();
        page.put("id", "page" + (pages().size() + 1));
        page.put("title", "Page " + (pages().size() + 1));
        page.put("elements", new ArrayList<Object>());
        pages().add(page);
        render.run();
        editPage(page, pages().size() - 1);
    }

    private void addElement(Map<String, Object> page) {
        PopupMenu menu = new PopupMenu(context, pagesBox);
        for (int i = 0; i < ELEMENT_TYPES.length; i++) {
            menu.getMenu().add(0, i + 1, i, typeLabel(ELEMENT_TYPES[i]));
        }
        menu.setOnMenuItemClickListener(item -> {
            String type = ELEMENT_TYPES[item.getItemId() - 1];
            Map<String, Object> element = defaultElement(type);
            elements(page).add(element);
            render.run();
            editElement(element, elements(page).size() - 1);
            return true;
        });
        menu.show();
    }

    private void editPage(Map<String, Object> page, int index) {
        LinearLayout form = ui.form();
        DialogUi.Field title = ui.textField("Title", MpJson.str(page, "title", ""));
        DialogUi.Field id = ui.textField("Page id", MpJson.str(page, "id", "page" + (index + 1)));
        DialogUi.Field visible = ui.textField("Visible if (expression)",
                MpJson.str(page, "visibleIf", ""));
        DialogUi.Field empty = ui.textField("Empty text", MpJson.str(page, "empty", ""));
        DialogUi.Field raw = ui.multilineField("Raw page JSON (optional)",
                MpJson.stringify(page));
        form.addView(title.layout);
        form.addView(id.layout);
        form.addView(visible.layout);
        form.addView(empty.layout);
        form.addView(raw.layout);
        ui.dialog("Edit page", form, "Save", () -> {
            Map<String, Object> next = raw.text().trim().isEmpty()
                    ? new LinkedHashMap<>(page) : parseMapStrict(raw.text());
            if (next == null) {
                toast("Invalid page JSON");
                return;
            }
            put(next, "title", title.text());
            put(next, "id", id.text());
            put(next, "visibleIf", visible.text());
            put(next, "empty", empty.text());
            page.clear();
            page.putAll(next);
            render.run();
        }, "Cancel", null, 0.9f);
    }

    private void editElement(Map<String, Object> element, int index) {
        String type = MpJson.str(element, "type", "text");
        LinearLayout form = ui.form();
        Map<String, Object> props = new LinkedHashMap<>();
        addCommonProps(form, element, props);
        addTypeProps(form, element, type, props);
        DialogUi.Field raw = ui.multilineField("Raw element JSON (overrides fields)",
                "");
        form.addView(raw.layout);
        ui.dialog("Edit " + typeLabel(type), form, "Save", () -> {
            Map<String, Object> next;
            if (!raw.text().trim().isEmpty()) {
                next = parseMapStrict(raw.text());
                if (next == null) {
                    toast("Invalid element JSON");
                    return;
                }
            } else {
                next = new LinkedHashMap<>(element);
                for (Map.Entry<String, Object> entry : props.entrySet()) {
                    applyProp(next, entry.getKey(), propValue(entry.getValue()));
                }
            }
            element.clear();
            element.putAll(next);
            element.put("type", type);
            render.run();
        }, "Cancel", null, 0.9f);
    }

    private void addCommonProps(LinearLayout form, Map<String, Object> element,
                                Map<String, Object> props) {
        DialogUi.Field id = ui.textField("Element id", MpJson.str(element, "id", ""));
        DialogUi.Field label = ui.textField("Label", MpJson.str(element, "label", ""));
        DialogUi.Field text = ui.textField("Text", MpJson.str(element, "text", ""));
        DialogUi.Field hint = ui.textField("Hint / helper", MpJson.str(element, "hint", ""));
        DialogUi.Field helper = ui.textField("Helper text", MpJson.str(element, "helper", ""));
        DialogUi.Field prefix = ui.textField("Prefix", MpJson.str(element, "prefix", ""));
        DialogUi.Field suffix = ui.textField("Suffix", MpJson.str(element, "suffix", ""));
        DialogUi.Field value = ui.textField("Value", MpJson.str(element, "value", ""));
        DialogUi.Field def = ui.textField("Default", MpJson.str(element, "default", ""));
        DialogUi.Field visible = ui.textField("Visible if (expression)",
                MpJson.str(element, "visibleIf", ""));
        DialogUi.Field enable = ui.textField("Enabled if (expression)",
                MpJson.str(element, "enableIf", ""));
        MaterialSwitch required = ui.switchRow("Required", MpJson.bool(element, "required", false));
        DialogUi.Field requiredIf = ui.textField("Required if (expression)",
                MpJson.str(element, "requiredIf", ""));
        MaterialSwitch readOnly = ui.switchRow("Read only", MpJson.bool(element, "readOnly", false));
        form.addView(id.layout);
        form.addView(label.layout);
        form.addView(text.layout);
        form.addView(hint.layout);
        form.addView(helper.layout);
        form.addView(prefix.layout);
        form.addView(suffix.layout);
        form.addView(value.layout);
        form.addView(def.layout);
        form.addView(visible.layout);
        form.addView(enable.layout);
        form.addView(required);
        form.addView(requiredIf.layout);
        form.addView(readOnly);
        props.put("id", id);
        props.put("label", label);
        props.put("text", text);
        props.put("hint", hint);
        props.put("helper", helper);
        props.put("prefix", prefix);
        props.put("suffix", suffix);
        props.put("value", value);
        props.put("default", def);
        props.put("visibleIf", visible);
        props.put("enableIf", enable);
        props.put("required", required);
        props.put("requiredIf", requiredIf);
        props.put("readOnly", readOnly);
    }

    private void addTypeProps(LinearLayout form, Map<String, Object> element, String type,
                              Map<String, Object> props) {
        if (isField(type)) {
            DialogUi.Dropdown input = ui.dropdown("Input type", FIELD_TYPES,
                    MpJson.str(element, "input", type));
            DialogUi.Field options = ui.textField("Options (comma separated)",
                    optionsText(element.get("options")));
            DialogUi.Field from = ui.textField("Options from field id",
                    MpJson.str(element, "optionsFrom", ""));
            DialogUi.Field map = ui.multilineField("Option map JSON",
                    jsonText(element.get("optionMap")));
            DialogUi.Field expr = ui.textField("Options expression",
                    MpJson.str(element, "optionsExpr", ""));
            DialogUi.Field compute = ui.textField("Compute expression",
                    MpJson.str(element, "compute", ""));
            DialogUi.Field min = ui.textField("Min", numberText(element.get("min")));
            DialogUi.Field max = ui.textField("Max", numberText(element.get("max")));
            DialogUi.Field step = ui.textField("Step", numberText(element.get("step")));
            DialogUi.Field minLen = ui.textField("Min length", numberText(element.get("minLength")));
            DialogUi.Field maxLen = ui.textField("Max length", numberText(element.get("maxLength")));
            DialogUi.Field pattern = ui.textField("Pattern", MpJson.str(element, "pattern", ""));
            DialogUi.Field error = ui.textField("Validation message",
                    MpJson.str(element, "error", ""));
            DialogUi.Field valid = ui.textField("Valid if (expression)",
                    MpJson.str(element, "validIf", ""));
            DialogUi.Field lines = ui.textField("Lines", numberText(element.get("lines")));
            DialogUi.Field mask = ui.textField("Mask (e.g. ###-##-####)",
                    MpJson.str(element, "mask", ""));
            MaterialSwitch searchable = ui.switchRow("Searchable",
                    MpJson.bool(element, "searchable", false));
            MaterialSwitch clearable = ui.switchRow("Clearable",
                    MpJson.bool(element, "clearable", false));
            MaterialSwitch resetable = ui.switchRow("Reset button",
                    MpJson.bool(element, "resetable", false));
            MaterialSwitch copyable = ui.switchRow("Copy button",
                    MpJson.bool(element, "copyable", false));
            MaterialSwitch counter = ui.switchRow("Character counter",
                    MpJson.bool(element, "counter", false));
            MaterialSwitch selectAll = ui.switchRow("Select all buttons",
                    MpJson.bool(element, "selectAll", false));
            DialogUi.Field minSelections = ui.textField("Min selections",
                    numberText(element.get("minSelections")));
            DialogUi.Field maxSelections = ui.textField("Max selections",
                    numberText(element.get("maxSelections")));
            DialogUi.Field minDate = ui.textField("Min date (YYYY-MM-DD)",
                    MpJson.str(element, "minDate", ""));
            DialogUi.Field maxDate = ui.textField("Max date (YYYY-MM-DD)",
                    MpJson.str(element, "maxDate", ""));
            DialogUi.Field minTime = ui.textField("Min time (HH:MM)",
                    MpJson.str(element, "minTime", ""));
            DialogUi.Field maxTime = ui.textField("Max time (HH:MM)",
                    MpJson.str(element, "maxTime", ""));
            form.addView(input.layout);
            form.addView(options.layout);
            form.addView(from.layout);
            form.addView(map.layout);
            form.addView(expr.layout);
            form.addView(compute.layout);
            LinearLayout row1 = ui.row();
            DialogUi.addPair(row1, min.layout, max.layout);
            form.addView(row1);
            LinearLayout row2 = ui.row();
            DialogUi.addPair(row2, minLen.layout, maxLen.layout);
            form.addView(row2);
            form.addView(step.layout);
            form.addView(pattern.layout);
            form.addView(error.layout);
            form.addView(valid.layout);
            form.addView(lines.layout);
            form.addView(mask.layout);
            form.addView(searchable);
            form.addView(clearable);
            form.addView(resetable);
            form.addView(copyable);
            form.addView(counter);
            form.addView(selectAll);
            form.addView(minSelections.layout);
            form.addView(maxSelections.layout);
            form.addView(minDate.layout);
            form.addView(maxDate.layout);
            form.addView(minTime.layout);
            form.addView(maxTime.layout);
            props.put("input", input);
            props.put("options", options);
            props.put("optionsFrom", from);
            props.put("optionMap", map);
            props.put("optionsExpr", expr);
            props.put("compute", compute);
            props.put("min", min);
            props.put("max", max);
            props.put("step", step);
            props.put("minLength", minLen);
            props.put("maxLength", maxLen);
            props.put("pattern", pattern);
            props.put("error", error);
            props.put("validIf", valid);
            props.put("lines", lines);
            props.put("mask", mask);
            props.put("searchable", searchable);
            props.put("clearable", clearable);
            props.put("resetable", resetable);
            props.put("copyable", copyable);
            props.put("counter", counter);
            props.put("selectAll", selectAll);
            props.put("minSelections", minSelections);
            props.put("maxSelections", maxSelections);
            props.put("minDate", minDate);
            props.put("maxDate", maxDate);
            props.put("minTime", minTime);
            props.put("maxTime", maxTime);
        }
        if ("text".equals(type)) {
            DialogUi.Field textExpr = ui.textField("Text expression",
                    MpJson.str(element, "textExpr", ""));
            DialogUi.Field size = ui.textField("Text size (sp)", numberText(element.get("size")));
            DialogUi.Field color = ui.textField("Color", MpJson.str(element, "color", ""));
            DialogUi.Dropdown align = ui.dropdown("Align", new String[]{"start", "center", "end"},
                    MpJson.str(element, "align", "start"));
            MaterialSwitch bold = ui.switchRow("Bold", MpJson.bool(element, "bold", false));
            MaterialSwitch italic = ui.switchRow("Italic", MpJson.bool(element, "italic", false));
            MaterialSwitch html = ui.switchRow("HTML", MpJson.bool(element, "html", false));
            form.addView(textExpr.layout);
            form.addView(size.layout);
            form.addView(color.layout);
            form.addView(align.layout);
            form.addView(bold);
            form.addView(italic);
            form.addView(html);
            props.put("textExpr", textExpr);
            props.put("size", size);
            props.put("color", color);
            props.put("align", align);
            props.put("bold", bold);
            props.put("italic", italic);
            props.put("html", html);
        }
        if ("image".equals(type)) {
            DialogUi.Field src = ui.multilineField("Image base64",
                    MpJson.str(element, "src", MpJson.str(element, "image", "")));
            DialogUi.Field height = ui.textField("Height (dp)", numberText(element.get("height")));
            DialogUi.Dropdown scale = ui.dropdown("Scale", new String[]{"fit", "fill", "center"},
                    MpJson.str(element, "scale", "fit"));
            form.addView(src.layout);
            form.addView(height.layout);
            form.addView(scale.layout);
            props.put("src", src);
            props.put("height", height);
            props.put("scale", scale);
        }
        if ("card".equals(type) || "section".equals(type)) {
            DialogUi.Field title = ui.textField("Title", MpJson.str(element, "title", ""));
            DialogUi.Field bg = ui.textField("Background color",
                    MpJson.str(element, "background", ""));
            DialogUi.Field radius = ui.textField("Corner radius (dp)",
                    numberText(element.get("radius")));
            DialogUi.Field padding = ui.textField("Padding (dp)",
                    numberText(element.get("padding")));
            DialogUi.Field strokeWidth = ui.textField("Stroke width",
                    numberText(element.get("strokeWidth")));
            DialogUi.Field stroke = ui.textField("Stroke color",
                    MpJson.str(element, "stroke", ""));
            MaterialSwitch expanded = ui.switchRow("Expanded",
                    MpJson.bool(element, "expanded", true));
            DialogUi.Field children = ui.multilineField("Child elements JSON",
                    jsonText(element.get("elements")));
            form.addView(title.layout);
            form.addView(bg.layout);
            form.addView(radius.layout);
            form.addView(padding.layout);
            form.addView(strokeWidth.layout);
            form.addView(stroke.layout);
            form.addView(expanded);
            form.addView(children.layout);
            props.put("title", title);
            props.put("background", bg);
            props.put("radius", radius);
            props.put("padding", padding);
            props.put("strokeWidth", strokeWidth);
            props.put("stroke", stroke);
            props.put("expanded", expanded);
            props.put("elements", children);
        }
        if ("button".equals(type)) {
            DialogUi.Field textExpr = ui.textField("Text expression",
                    MpJson.str(element, "textExpr", ""));
            DialogUi.Field workflow = ui.multilineField("Workflow JSON",
                    jsonText(element.get("workflow")));
            DialogUi.Field enabled = ui.textField("Enabled if (expression)",
                    MpJson.str(element, "enabledIf", ""));
            DialogUi.Field background = ui.textField("Background color",
                    MpJson.str(element, "background", ""));
            DialogUi.Field textColor = ui.textField("Text color",
                    MpJson.str(element, "textColor", ""));
            DialogUi.Field radius = ui.textField("Corner radius (dp)",
                    numberText(element.get("radius")));
            DialogUi.Field textSize = ui.textField("Text size (sp)",
                    numberText(element.get("textSize")));
            MaterialSwitch bold = ui.switchRow("Bold", MpJson.bool(element, "bold", false));
            MaterialSwitch resetAll = ui.switchRow("Reset all fields",
                    MpJson.bool(element, "resetAll", false));
            form.addView(textExpr.layout);
            form.addView(workflow.layout);
            form.addView(enabled.layout);
            form.addView(background.layout);
            form.addView(textColor.layout);
            form.addView(radius.layout);
            form.addView(textSize.layout);
            form.addView(bold);
            form.addView(resetAll);
            props.put("textExpr", textExpr);
            props.put("workflow", workflow);
            props.put("enabledIf", enabled);
            props.put("background", background);
            props.put("textColor", textColor);
            props.put("radius", radius);
            props.put("textSize", textSize);
            props.put("bold", bold);
            props.put("resetAll", resetAll);
        }
        if ("result".equals(type)) {
            DialogUi.Field expr = ui.textField("Expression", MpJson.str(element, "expr", ""));
            DialogUi.Field format = ui.textField("Format (fixed2, percent)",
                    MpJson.str(element, "format", ""));
            form.addView(expr.layout);
            form.addView(format.layout);
            props.put("expr", expr);
            props.put("format", format);
        }
        if ("summary".equals(type)) {
            DialogUi.Field title = ui.textField("Title", MpJson.str(element, "title", ""));
            DialogUi.Field exclude = ui.textField("Exclude field ids (comma separated)",
                    optionsText(element.get("exclude")));
            DialogUi.Field separator = ui.textField("Separator",
                    MpJson.str(element, "separator", "\n"));
            MaterialSwitch includeEmpty = ui.switchRow("Include empty values",
                    MpJson.bool(element, "includeEmpty", true));
            MaterialSwitch onlyVisible = ui.switchRow("Only visible fields",
                    MpJson.bool(element, "onlyVisible", false));
            MaterialSwitch hideLabels = ui.switchRow("Hide labels",
                    MpJson.bool(element, "hideLabels", false));
            DialogUi.Field emptyText = ui.textField("Empty value text",
                    MpJson.str(element, "emptyText", ""));
            DialogUi.Field format = ui.textField("Format template (e.g. {name})",
                    MpJson.str(element, "format", ""));
            form.addView(title.layout);
            form.addView(exclude.layout);
            form.addView(separator.layout);
            form.addView(includeEmpty);
            form.addView(onlyVisible);
            form.addView(hideLabels);
            form.addView(emptyText.layout);
            form.addView(format.layout);
            props.put("title", title);
            props.put("exclude", exclude);
            props.put("separator", separator);
            props.put("includeEmpty", includeEmpty);
            props.put("onlyVisible", onlyVisible);
            props.put("hideLabels", hideLabels);
            props.put("emptyText", emptyText);
            props.put("format", format);
        }
        if ("progress".equals(type)) {
            DialogUi.Field expr = ui.textField("Value expression",
                    MpJson.str(element, "expr", ""));
            DialogUi.Field max = ui.textField("Max", numberText(element.get("max")));
            MaterialSwitch indeterminate = ui.switchRow("Indeterminate",
                    MpJson.bool(element, "indeterminate", false));
            MaterialSwitch showValue = ui.switchRow("Show value",
                    MpJson.bool(element, "showValue", true));
            form.addView(expr.layout);
            form.addView(max.layout);
            form.addView(indeterminate);
            form.addView(showValue);
            props.put("expr", expr);
            props.put("max", max);
            props.put("indeterminate", indeterminate);
            props.put("showValue", showValue);
        }
        if ("table".equals(type)) {
            DialogUi.Field headers = ui.textField("Headers (comma separated)",
                    optionsText(element.get("headers")));
            DialogUi.Field rows = ui.multilineField("Rows JSON",
                    jsonText(element.get("rows")));
            DialogUi.Field rowsExpr = ui.textField("Rows expression",
                    MpJson.str(element, "rowsExpr", ""));
            form.addView(headers.layout);
            form.addView(rows.layout);
            form.addView(rowsExpr.layout);
            props.put("headers", headers);
            props.put("rows", rows);
            props.put("rowsExpr", rowsExpr);
        }
        if ("tabs".equals(type)) {
            DialogUi.Field tabs = ui.multilineField("Tabs JSON",
                    jsonText(element.get("tabs")));
            form.addView(tabs.layout);
            props.put("tabs", tabs);
        }
        if ("component".equals(type)) {
            List<String> names = new ArrayList<>(componentsMap().keySet());
            if (names.isEmpty()) {
                form.addView(ui.caption("Save a page as a component first."));
            } else {
                DialogUi.Dropdown ref = ui.dropdown("Component", names.toArray(new String[0]),
                        MpJson.str(element, "ref", names.get(0)));
                form.addView(ref.layout);
                props.put("ref", ref);
            }
        }
    }

    private Object propValue(Object prop) {
        if (prop instanceof DialogUi.Field) return ((DialogUi.Field) prop).text().trim();
        if (prop instanceof DialogUi.Dropdown) return ((DialogUi.Dropdown) prop).selected();
        if (prop instanceof MaterialSwitch) return ((MaterialSwitch) prop).isChecked();
        return null;
    }

    private void openComponents() {
        Map<String, Object> components = componentsMap();
        LinearLayout form = ui.form();
        if (components.isEmpty()) {
            form.addView(ui.caption("No saved components yet. Use a page menu → Save as component."));
        } else {
            for (String key : new ArrayList<>(components.keySet())) {
                LinearLayout row = ui.row();
                row.addView(ui.body(key), new LinearLayout.LayoutParams(0,
                        LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
                row.addView(ui.secondary("Insert", v -> {
                    Map<String, Object> element = new LinkedHashMap<>();
                    element.put("type", "component");
                    element.put("ref", key);
                    elements(currentPage()).add(element);
                    render.run();
                }));
                row.addView(ui.overflow(v -> componentMenu(v, key)));
                form.addView(row);
            }
        }
        ui.dialog("Components", form, null, null, "Close", null, 0.9f);
    }

    private void componentMenu(View anchor, String key) {
        PopupMenu menu = new PopupMenu(context, anchor);
        menu.getMenu().add(0, 1, 0, "Edit JSON");
        menu.getMenu().add(0, 2, 1, "Delete");
        menu.setOnMenuItemClickListener(item -> {
            if (item.getItemId() == 1) editComponent(key);
            else if (item.getItemId() == 2) {
                componentsMap().remove(key);
                render.run();
            }
            return true;
        });
        menu.show();
    }

    private void editComponent(String key) {
        Map<String, Object> component = MpJson.obj(componentsMap().get(key));
        if (component == null) return;
        LinearLayout form = ui.form();
        DialogUi.Field raw = ui.multilineField("Component JSON", MpJson.stringify(component));
        form.addView(raw.layout);
        ui.dialog("Component " + key, form, "Save", () -> {
            Map<String, Object> next = parseMapStrict(raw.text());
            if (next == null) {
                toast("Invalid component JSON");
                return;
            }
            component.clear();
            component.putAll(next);
            render.run();
        }, "Cancel", null, 0.9f);
    }

    private void saveComponent(Map<String, Object> page) {
        LinearLayout form = ui.form();
        DialogUi.Field name = ui.textField("Component name", "component" + (componentsMap().size() + 1));
        form.addView(name.layout);
        ui.dialog("Save as component", form, "Save", () -> {
            String key = name.text().trim();
            if (key.isEmpty()) return;
            Map<String, Object> component = new LinkedHashMap<>();
            component.put("elements", deepCopy(MpJson.arr(page.get("elements"))));
            componentsMap().put(key, component);
            render.run();
        }, "Cancel", null, 0.9f);
    }

    private void preview() {
        Map<String, Object> preview = new LinkedHashMap<>();
        preview.put("content", root);
        Map<String, Object> buttons = new LinkedHashMap<>();
        buttons.put("positive", new LinkedHashMap<String, Object>());
        preview.put("buttons", buttons);
        String json = MpJson.stringify(preview);
        View content = MpDialogEngine.content(context, json);
        if (content == null) {
            toast("Nothing to preview");
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("Dialog preview");
        builder.setView(content);
        builder.setPositiveButton("Close", null);
        AlertDialog dialog = builder.create();
        dialog.show();
        MpDialogEngine.attach(context, dialog, json);
    }

    private void rawJson() {
        LinearLayout form = ui.form();
        DialogUi.Field raw = ui.multilineField("Content JSON", MpJson.stringify(root));
        form.addView(raw.layout);
        LinearLayout tools = ui.row();
        DialogUi.addPair(tools, ui.secondary("Copy", v -> copy(raw.text())),
                ui.secondary("Paste", v -> raw.setText(paste())));
        form.addView(tools);
        ui.dialog("Content JSON", form, "Save", () -> {
            Map<String, Object> next = parseMapStrict(raw.text());
            if (next == null) {
                toast("Invalid content JSON");
                return;
            }
            root.clear();
            root.putAll(next);
            render.run();
        }, "Cancel", null, 0.9f);
    }

    private void copy(String text) {
        try {
            Object service = context.getSystemService(Context.CLIPBOARD_SERVICE);
            if (service instanceof ClipboardManager) {
                ((ClipboardManager) service).setPrimaryClip(
                        ClipData.newPlainText("MP dialog content", text));
            }
        } catch (Throwable ignored) {
        }
    }

    private String paste() {
        try {
            Object service = context.getSystemService(Context.CLIPBOARD_SERVICE);
            if (service instanceof ClipboardManager) {
                ClipData clip = ((ClipboardManager) service).getPrimaryClip();
                if (clip != null && clip.getItemCount() > 0) {
                    CharSequence text = clip.getItemAt(0).coerceToText(context);
                    return text == null ? "" : text.toString();
                }
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    private void toast(String text) {
        android.widget.Toast.makeText(context, text, android.widget.Toast.LENGTH_SHORT).show();
    }

    private List<Object> pages() {
        List<Object> pages = MpJson.arr(root.get("pages"));
        if (pages == null) {
            pages = new ArrayList<>();
            root.put("pages", pages);
        }
        return pages;
    }

    private List<Object> elements(Map<String, Object> page) {
        List<Object> elements = MpJson.arr(page.get("elements"));
        if (elements == null) {
            elements = new ArrayList<>();
            page.put("elements", elements);
        }
        return elements;
    }

    private Map<String, Object> currentPage() {
        List<Object> pages = pages();
        if (pages.isEmpty()) {
            Map<String, Object> page = new LinkedHashMap<>();
            page.put("id", "page1");
            page.put("title", "Page 1");
            page.put("elements", new ArrayList<>());
            pages.add(page);
            return page;
        }
        Map<String, Object> page = MpJson.obj(pages.get(0));
        return page == null ? new LinkedHashMap<>() : page;
    }

    private Map<String, Object> componentsMap() {
        Map<String, Object> components = MpJson.obj(root.get("components"));
        if (components == null) {
            components = new LinkedHashMap<>();
            root.put("components", components);
        }
        return components;
    }

    private static Map<String, Object> defaultElement(String type) {
        Map<String, Object> element = new LinkedHashMap<>();
        element.put("type", type);
        element.put("id", type + "_" + System.currentTimeMillis());
        if ("text".equals(type)) {
            element.put("text", "Text");
            element.put("size", 14);
        } else if ("field".equals(type)) {
            element.put("label", "Field");
            element.put("input", "text");
        } else if ("select".equals(type)) {
            element.put("label", "Select");
            element.put("options", "Option A,Option B,Option C");
        } else if ("switch".equals(type)) {
            element.put("label", "Switch");
            element.put("value", "false");
        } else if ("range".equals(type)) {
            element.put("label", "Range");
            element.put("min", 0);
            element.put("max", 100);
            element.put("step", 1);
            element.put("value", 50);
        } else if ("stepper".equals(type)) {
            element.put("label", "Value");
            element.put("min", 0);
            element.put("max", 100);
            element.put("step", 1);
            element.put("value", 0);
        } else if ("radio".equals(type) || "multiselect".equals(type)) {
            element.put("label", "Choose");
            element.put("options", "One,Two,Three");
        } else if ("image".equals(type)) {
            element.put("height", 160);
            element.put("scale", "fit");
        } else if ("card".equals(type)) {
            element.put("title", "Card");
            element.put("elements", new ArrayList<>());
        } else if ("section".equals(type)) {
            element.put("title", "Section");
            element.put("expanded", true);
            element.put("elements", new ArrayList<>());
        } else if ("tabs".equals(type)) {
            element.put("tabs", new ArrayList<>());
        } else if ("table".equals(type)) {
            List<Object> headers = new ArrayList<>();
            headers.add("Column A");
            headers.add("Column B");
            element.put("headers", headers);
            element.put("rows", new ArrayList<>());
        } else if ("summary".equals(type)) {
            element.put("title", "Summary");
            element.put("includeEmpty", true);
        } else if ("progress".equals(type)) {
            element.put("label", "Progress");
            element.put("max", 100);
            element.put("expr", "50");
        } else if ("result".equals(type)) {
            element.put("label", "Result");
            element.put("expr", "1 + 1");
        } else if ("button".equals(type)) {
            element.put("text", "Run");
            element.put("workflow", new LinkedHashMap<>());
        } else if ("spacer".equals(type)) {
            element.put("height", 12);
        } else if ("component".equals(type)) {
            element.put("ref", "");
        } else if ("date".equals(type) || "time".equals(type) || "color".equals(type)
                || "file".equals(type) || "masked".equals(type) || "readonly".equals(type)) {
            element.put("label", type);
        }
        return element;
    }

    private static Map<String, Object> parseContent(String json) {
        if (json != null && !json.trim().isEmpty()) {
            Map<String, Object> parsed = parseMap(json, null);
            if (parsed != null) {
                if (MpJson.arr(parsed.get("pages")) == null) {
                    Map<String, Object> page = new LinkedHashMap<>();
                    page.put("id", "page1");
                    page.put("title", "Page 1");
                    page.put("elements", parsed.get("elements"));
                    List<Object> pages = new ArrayList<>();
                    pages.add(page);
                    parsed.put("pages", pages);
                }
                return parsed;
            }
        }
        Map<String, Object> root = new LinkedHashMap<>();
        root.put("version", 2);
        List<Object> pages = new ArrayList<>();
        Map<String, Object> page = new LinkedHashMap<>();
        page.put("id", "page1");
        page.put("title", "Page 1");
        page.put("elements", new ArrayList<>());
        pages.add(page);
        root.put("pages", pages);
        return root;
    }

    private static Map<String, Object> parseMapStrict(String text) {
        if (text == null || text.trim().isEmpty()) return null;
        try {
            return MpJson.obj(MpJson.parse(text));
        } catch (Exception e) {
            return null;
        }
    }

    private static void applyProp(Map<String, Object> map, String key, Object value) {
        if (value == null) return;
        if (value instanceof String) {
            String text = ((String) value).trim();
            if (text.isEmpty()) {
                map.remove(key);
                return;
            }
            if ("options".equals(key) || "headers".equals(key) || "exclude".equals(key)) {
                List<Object> list = new ArrayList<>();
                for (String part : text.split(",")) {
                    String item = part.trim();
                    if (!item.isEmpty()) list.add(item);
                }
                map.put(key, list);
                return;
            }
            if ("optionMap".equals(key) || "workflow".equals(key)) {
                Map<String, Object> parsed = parseMapStrict(text);
                if (parsed != null) map.put(key, parsed);
                return;
            }
            if ("rows".equals(key) || "tabs".equals(key) || "elements".equals(key)) {
                try {
                    Object parsed = MpJson.parse(text);
                    if (parsed != null) map.put(key, parsed);
                } catch (Exception ignored) {
                }
                return;
            }
            if ("min".equals(key) || "max".equals(key) || "step".equals(key)
                    || "size".equals(key) || "height".equals(key) || "radius".equals(key)
                    || "padding".equals(key) || "minLength".equals(key)
                    || "maxLength".equals(key) || "lines".equals(key)
                    || "strokeWidth".equals(key) || "textSize".equals(key)) {
                try {
                    map.put(key, Double.parseDouble(text));
                    return;
                } catch (Exception ignored) {
                }
            }
            map.put(key, text);
        } else {
            map.put(key, value);
        }
    }

    private static Map<String, Object> parseMap(String text, Map<String, Object> fallback) {
        if (text == null || text.trim().isEmpty()) return fallback;
        try {
            Map<String, Object> map = MpJson.obj(MpJson.parse(text));
            return map == null ? fallback : map;
        } catch (Exception e) {
            return fallback;
        }
    }

    private static void move(List<Object> list, int index, int delta) {
        int target = index + delta;
        if (index < 0 || index >= list.size() || target < 0 || target >= list.size()) return;
        Object value = list.remove(index);
        list.add(target, value);
    }

    private static List<Object> deepCopy(List<Object> source) {
        if (source == null) return new ArrayList<>();
        List<Object> copy = new ArrayList<>();
        for (Object item : source) {
            Map<String, Object> map = MpJson.obj(item);
            if (map == null) {
                copy.add(item);
            } else {
                try {
                    copy.add(MpJson.parse(MpJson.stringify(map)));
                } catch (Exception e) {
                    copy.add(map);
                }
            }
        }
        return copy;
    }

    private static void put(Map<String, Object> map, String key, String value) {
        if (value == null || value.trim().isEmpty()) map.remove(key);
        else map.put(key, value.trim());
    }

    private static String numberText(Object value) {
        return value == null ? "" : String.valueOf(value);
    }

    private static String optionsText(Object value) {
        if (value instanceof List) {
            StringBuilder out = new StringBuilder();
            for (Object item : (List<?>) value) {
                if (out.length() > 0) out.append(',');
                out.append(String.valueOf(item));
            }
            return out.toString();
        }
        return value == null ? "" : String.valueOf(value);
    }

    private static String jsonText(Object value) {
        return value == null ? "" : MpJson.stringify(value);
    }

    private static boolean isField(String type) {
        return "field".equals(type) || "select".equals(type) || "switch".equals(type)
                || "range".equals(type) || "stepper".equals(type) || "radio".equals(type)
                || "multiselect".equals(type) || "date".equals(type) || "time".equals(type)
                || "color".equals(type) || "file".equals(type) || "masked".equals(type)
                || "readonly".equals(type);
    }

    private static String typeLabel(String type) {
        if ("field".equals(type)) return "Text field";
        if ("select".equals(type)) return "Dropdown";
        if ("switch".equals(type)) return "Switch";
        if ("range".equals(type)) return "Range";
        if ("stepper".equals(type)) return "Stepper";
        if ("multiselect".equals(type)) return "Multi select";
        if ("result".equals(type)) return "Calculated result";
        if ("progress".equals(type)) return "Progress";
        return type.substring(0, 1).toUpperCase() + type.substring(1);
    }

    private static String elementSummary(Map<String, Object> element) {
        String id = MpJson.str(element, "id", "");
        String text = MpJson.str(element, "text", MpJson.str(element, "label", ""));
        if (text.length() > 40) text = text.substring(0, 40) + "…";
        if (!id.isEmpty() && !text.isEmpty()) return id + " · " + text;
        return id.isEmpty() ? text : id;
    }
}
