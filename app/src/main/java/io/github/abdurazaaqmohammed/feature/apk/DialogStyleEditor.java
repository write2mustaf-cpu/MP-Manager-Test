package io.github.abdurazaaqmohammed.feature.apk;

import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.widget.LinearLayout;


import com.google.android.material.materialswitch.MaterialSwitch;

/** Sizes, gravity, dim, window geometry and icon applied by the injected engine. */
public final class DialogStyleEditor {

    private static final String[] TEXT_GRAVITY = {"Default", "Left", "Center", "Right"};
    private static final String[] TEXT_GRAVITY_AR = {"افتراضي", "يسار", "وسط", "يمين"};
    private static final int[] TEXT_GRAVITY_VALUES = {-1, Gravity.LEFT, Gravity.CENTER, Gravity.RIGHT};
    private static final String[] DIALOG_GRAVITY = {"Default", "Top", "Center", "Bottom"};
    private static final String[] DIALOG_GRAVITY_AR = {"افتراضي", "أعلى", "وسط", "أسفل"};
    private static final int[] DIALOG_GRAVITY_VALUES = {-1, Gravity.TOP, Gravity.CENTER, Gravity.BOTTOM};

    public interface ImageProvider {
        String get();
    }

    private final Context context;
    private final DialogStyleConfig config;
    private final ImageProvider imageProvider;
    private final Runnable onChange;
    private final DialogUi ui;

    private DialogStyleEditor(Context context, DialogStyleConfig config,
                              ImageProvider imageProvider, Runnable onChange) {
        this.context = context;
        this.config = config;
        this.imageProvider = imageProvider;
        this.onChange = onChange == null ? new Runnable() {
            public void run() {
            }
        } : onChange;
        this.ui = new DialogUi(context);
    }

    public static void show(Context context, DialogStyleConfig config, ImageProvider imageProvider,
                            Runnable onChange) {
        new DialogStyleEditor(context, config, imageProvider, onChange).open();
    }

    private void open() {
        LinearLayout form = ui.form();
        form.addView(ui.caption("Sizes are in sp. Width and height are in dp; leave empty to wrap "
                + "content. Tap a section to expand or collapse it."));

        DialogUi.Section text = ui.section("Text", true);
        DialogUi.Field titleSize = ui.decimalField("Title size", value(config.titleSizeSp));
        DialogUi.Field msgSize = ui.decimalField("Message size", value(config.msgSizeSp));
        DialogUi.Field btnSize = ui.decimalField("Button size", value(config.btnSizeSp));
        DialogUi.Field dim = ui.decimalField("Dim 0..1",
                config.dimAmount < 0 ? "" : String.valueOf(config.dimAmount));
        DialogUi.Dropdown titleGravity = ui.dropdown("Title gravity", TEXT_GRAVITY,
                DialogText.labels(context, TEXT_GRAVITY, TEXT_GRAVITY_AR),
                label(TEXT_GRAVITY, TEXT_GRAVITY_VALUES, config.titleGravity));
        DialogUi.Dropdown msgGravity = ui.dropdown("Message gravity", TEXT_GRAVITY,
                DialogText.labels(context, TEXT_GRAVITY, TEXT_GRAVITY_AR),
                label(TEXT_GRAVITY, TEXT_GRAVITY_VALUES, config.msgGravity));
        MaterialSwitch titleBold = ui.switchRow("Bold title", config.titleBold);
        MaterialSwitch msgBold = ui.switchRow("Bold message", config.msgBold);
        MaterialSwitch btnCaps = ui.switchRow("Button text all caps", config.btnAllCaps);
        LinearLayout sizes = ui.row();
        DialogUi.addPair(sizes, titleSize.layout, msgSize.layout);
        LinearLayout sizeDim = ui.row();
        DialogUi.addPair(sizeDim, btnSize.layout, dim.layout);
        LinearLayout gravities = ui.row();
        DialogUi.addPair(gravities, titleGravity.layout, msgGravity.layout);
        text.content.addView(sizes);
        text.content.addView(sizeDim);
        text.content.addView(gravities);
        text.content.addView(titleBold);
        text.content.addView(msgBold);
        text.content.addView(btnCaps);
        form.addView(text.card);

        DialogUi.Section window = ui.section("Window", false);
        DialogUi.Dropdown dialogGravity = ui.dropdown("Dialog position", DIALOG_GRAVITY,
                DialogText.labels(context, DIALOG_GRAVITY, DIALOG_GRAVITY_AR),
                label(DIALOG_GRAVITY, DIALOG_GRAVITY_VALUES, config.dialogGravity));
        DialogUi.Field width = ui.numberField("Width (dp)", value(config.dialogWidthDp));
        DialogUi.Field height = ui.numberField("Height (dp)", value(config.dialogHeightDp));
        LinearLayout geometry = ui.row();
        DialogUi.addPair(geometry, width.layout, height.layout);
        window.content.addView(dialogGravity.layout);
        window.content.addView(geometry);
        form.addView(window.card);

        DialogUi.Section iconSection = ui.section("Icon", false);
        DialogUi.Field icon = ui.multilineField("Icon base64 PNG", config.iconBase64);
        LinearLayout iconActions = ui.row();
        DialogUi.addWeighted(iconActions, ui.secondary("Use dialog image", v -> {
            String image = imageProvider == null ? null : imageProvider.get();
            if (image != null && !image.isEmpty()) icon.setText(image);
        }));
        DialogUi.addWeighted(iconActions, ui.danger("Clear icon", v -> icon.setText("")));
        iconSection.content.addView(icon.layout);
        iconSection.content.addView(iconActions);
        form.addView(iconSection.card);

        LinearLayout firstActions = ui.row();
        DialogUi.addWeighted(firstActions, ui.secondary("Preview", v -> {
            DialogStyleConfig preview = new DialogStyleConfig();
            read(preview, titleSize, msgSize, btnSize, dim, titleGravity, msgGravity,
                    titleBold, msgBold, btnCaps, dialogGravity, width, height, icon);
            DialogStylePreview.show(context, preview, imageProvider);
        }));
        DialogUi.addWeighted(firstActions, ui.danger("Reset", v -> {
            config.clear();
            titleSize.setText("");
            msgSize.setText("");
            btnSize.setText("");
            dim.setText("");
            icon.setText("");
            titleGravity.select(TEXT_GRAVITY[0]);
            msgGravity.select(TEXT_GRAVITY[0]);
            dialogGravity.select(DIALOG_GRAVITY[0]);
            width.setText("");
            height.setText("");
            titleBold.setChecked(false);
            msgBold.setChecked(false);
            btnCaps.setChecked(false);
            onChange.run();
        }));
        form.addView(firstActions);

        ui.dialog("Dialog appearance", form, "Save", () -> {
            read(config, titleSize, msgSize, btnSize, dim, titleGravity, msgGravity,
                    titleBold, msgBold, btnCaps, dialogGravity, width, height, icon);
            onChange.run();
        }, "Cancel", null, 0.86f);
    }

    private void read(DialogStyleConfig target, DialogUi.Field titleSize, DialogUi.Field msgSize,
                      DialogUi.Field btnSize, DialogUi.Field dim, DialogUi.Dropdown titleGravity,
                      DialogUi.Dropdown msgGravity, MaterialSwitch titleBold,
                      MaterialSwitch msgBold, MaterialSwitch btnCaps,
                      DialogUi.Dropdown dialogGravity, DialogUi.Field width,
                      DialogUi.Field height, DialogUi.Field icon) {
        target.titleSizeSp = DialogUi.parseFloat(DialogUi.textOf(titleSize), 0);
        target.msgSizeSp = DialogUi.parseFloat(DialogUi.textOf(msgSize), 0);
        target.btnSizeSp = DialogUi.parseFloat(DialogUi.textOf(btnSize), 0);
        target.titleGravity = gravityValue(TEXT_GRAVITY, TEXT_GRAVITY_VALUES,
                titleGravity.selected());
        target.msgGravity = gravityValue(TEXT_GRAVITY, TEXT_GRAVITY_VALUES, msgGravity.selected());
        target.titleBold = titleBold.isChecked();
        target.msgBold = msgBold.isChecked();
        target.btnAllCaps = btnCaps.isChecked();
        target.dimAmount = DialogUi.parseFloat(DialogUi.textOf(dim), -1);
        target.dialogGravity = gravityValue(DIALOG_GRAVITY, DIALOG_GRAVITY_VALUES,
                dialogGravity.selected());
        target.dialogWidthDp = DialogUi.parseInt(DialogUi.textOf(width), 0);
        target.dialogHeightDp = DialogUi.parseInt(DialogUi.textOf(height), 0);
        target.iconBase64 = DialogUi.textOf(icon).trim();
    }

    private static String value(float value) {
        return value <= 0 ? "" : String.valueOf(value);
    }

    private static String value(int value) {
        return value <= 0 ? "" : String.valueOf(value);
    }

    private static String label(String[] labels, int[] values, int selected) {
        for (int i = 0; i < values.length; i++) {
            if (values[i] == selected) return labels[i];
        }
        return labels[0];
    }

    private static int gravityValue(String[] labels, int[] values, String selected) {
        for (int i = 0; i < labels.length; i++) {
            if (labels[i].equals(selected)) return values[i];
        }
        return values[0];
    }
}
