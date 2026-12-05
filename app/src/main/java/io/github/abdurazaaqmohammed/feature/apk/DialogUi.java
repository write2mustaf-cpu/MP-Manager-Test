package io.github.abdurazaaqmohammed.feature.apk;

import android.app.Dialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.text.InputType;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.core.widget.NestedScrollView;

import com.google.android.material.button.MaterialButton;
import com.google.android.material.card.MaterialCardView;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.materialswitch.MaterialSwitch;
import com.google.android.material.textfield.MaterialAutoCompleteTextView;
import com.google.android.material.textfield.TextInputEditText;
import com.google.android.material.textfield.TextInputLayout;

import io.github.abdurazaaqmohammed.MPManager.R;

/** Shared Material 3 building blocks and window shell for the dialog editors. */
final class DialogUi {

    private final Context context;
    private final int spaceField;
    private final int spaceSwitch;
    private final int spaceSection;
    private final int sectionPadding;
    private final int windowMargin;
    private final int fieldMinHeight;
    private final int multilineMinHeight;
    private final int buttonMinHeight;
    private final int contentBottomPadding;
    private final int cornerRadius;
    private final int maxDialogWidth;

    DialogUi(Context context) {
        this.context = context;
        spaceField = context.getResources().getDimensionPixelSize(R.dimen.dialog_space_field);
        spaceSwitch = context.getResources().getDimensionPixelSize(R.dimen.dialog_space_switch);
        spaceSection = context.getResources().getDimensionPixelSize(R.dimen.dialog_space_section);
        sectionPadding = context.getResources().getDimensionPixelSize(R.dimen.dialog_section_padding);
        windowMargin = context.getResources().getDimensionPixelSize(R.dimen.dialog_window_margin);
        fieldMinHeight = context.getResources().getDimensionPixelSize(R.dimen.dialog_field_min_height);
        multilineMinHeight = context.getResources().getDimensionPixelSize(R.dimen.dialog_multiline_min_height);
        buttonMinHeight = context.getResources().getDimensionPixelSize(R.dimen.dialog_button_min_height);
        contentBottomPadding = context.getResources().getDimensionPixelSize(R.dimen.dialog_content_bottom_padding);
        cornerRadius = context.getResources().getDimensionPixelSize(R.dimen.dialog_corner_radius);
        maxDialogWidth = context.getResources().getDimensionPixelSize(R.dimen.dialog_max_width);
    }

    int dp(int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    LinearLayout column() {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    LinearLayout row() {
        LinearLayout layout = new LinearLayout(context);
        layout.setOrientation(LinearLayout.HORIZONTAL);
        layout.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = spaceField;
        layout.setLayoutParams(params);
        return layout;
    }

    LinearLayout form() {
        LinearLayout layout = column();
        layout.setPadding(sectionPadding, dp(8), sectionPadding, contentBottomPadding);
        layout.setClipToPadding(false);
        return layout;
    }

    MaxHeightScrollView scroll(View content, float maxHeightFraction) {
        MaxHeightScrollView scroll = new MaxHeightScrollView(context);
        scroll.setFillViewport(false);
        scroll.setClipToPadding(false);
        scroll.setMaxHeightFraction(maxHeightFraction);
        scroll.addView(content, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return scroll;
    }

    TextView title(String text) {
        TextView view = new TextView(context);
        view.setText(DialogText.tr(context, text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        view.setTypeface(Typeface.DEFAULT_BOLD);
        view.setPaddingRelative(0, 0, 0, dp(4));
        return view;
    }

    TextView sectionTitle(String text) {
        TextView view = new TextView(context);
        view.setText(DialogText.tr(context, text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        view.setTypeface(Typeface.DEFAULT_BOLD);
        return view;
    }

    TextView body(String text) {
        TextView view = new TextView(context);
        view.setText(DialogText.tr(context, text == null ? "" : text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        view.setLineSpacing(0, 1.1f);
        return view;
    }

    TextView caption(String text) {
        TextView view = new TextView(context);
        view.setText(DialogText.tr(context, text == null ? "" : text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        view.setTextColor(MaterialColors.getColor(view,
                com.google.android.material.R.attr.colorOnSurfaceVariant, 0xFF444444));
        view.setLineSpacing(0, 1.08f);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(8);
        view.setLayoutParams(params);
        return view;
    }

    TextView mono(String text) {
        TextView view = new TextView(context);
        view.setText(DialogText.tr(context, text == null ? "" : text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        view.setTypeface(Typeface.MONOSPACE);
        view.setTextIsSelectable(true);
        view.setLineSpacing(0, 1.1f);
        return view;
    }

    MaterialCardView card() {
        MaterialCardView card = new MaterialCardView(context);
        card.setCardElevation(0);
        card.setRadius(dp(16));
        card.setStrokeWidth(dp(1));
        card.setStrokeColor(ColorStateList.valueOf(MaterialColors.getColor(card,
                com.google.android.material.R.attr.colorOutlineVariant, 0xFFDDDDDD)));
        card.setCardBackgroundColor(MaterialColors.getColor(card,
                com.google.android.material.R.attr.colorSurfaceContainerLow, 0xFFFFFFFF));
        card.setContentPadding(sectionPadding, sectionPadding, sectionPadding, sectionPadding);
        card.setUseCompatPadding(false);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = spaceSection;
        card.setLayoutParams(params);
        return card;
    }

    Section section(String title, boolean expanded) {
        MaterialCardView card = card();
        LinearLayout box = column();
        LinearLayout header = row();
        header.setMinimumHeight(buttonMinHeight);
        LinearLayout.LayoutParams headerParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        header.setLayoutParams(headerParams);
        TextView label = sectionTitle(title);
        header.addView(label, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView chevron = new TextView(context);
        chevron.setText(expanded ? "▾" : "▸");
        chevron.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
        chevron.setPaddingRelative(dp(8), 0, 0, 0);
        chevron.setTextColor(MaterialColors.getColor(chevron,
                com.google.android.material.R.attr.colorPrimary, 0xFF6750A4));
        header.addView(chevron);
        LinearLayout content = column();
        content.setPadding(0, dp(8), 0, 0);
        content.setVisibility(expanded ? View.VISIBLE : View.GONE);
        header.setOnClickListener(v -> {
            boolean show = content.getVisibility() != View.VISIBLE;
            content.setVisibility(show ? View.VISIBLE : View.GONE);
            chevron.setText(show ? "▾" : "▸");
        });
        box.addView(header);
        box.addView(content);
        card.addView(box, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardParams.bottomMargin = spaceSection;
        card.setLayoutParams(cardParams);
        return new Section(card, content);
    }

    MaterialButton primary(String text, View.OnClickListener listener) {
        MaterialButton button = new MaterialButton(context);
        style(button, text, listener);
        return button;
    }

    MaterialButton secondary(String text, View.OnClickListener listener) {
        MaterialButton button = new MaterialButton(context, null,
                com.google.android.material.R.attr.materialButtonOutlinedStyle);
        style(button, text, listener);
        return button;
    }

    MaterialButton danger(String text, View.OnClickListener listener) {
        MaterialButton button = secondary(text, listener);
        int error = MaterialColors.getColor(button,
                com.google.android.material.R.attr.colorError, 0xFFB3261E);
        button.setTextColor(ColorStateList.valueOf(error));
        button.setStrokeColor(ColorStateList.valueOf(error));
        return button;
    }

    MaterialButton overflow(View.OnClickListener listener) {
        MaterialButton button = secondary("⋮", listener);
        button.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
        button.setMinWidth(0);
        button.setMinimumWidth(0);
        button.setPaddingRelative(dp(8), 0, dp(8), 0);
        return button;
    }

    private void style(MaterialButton button, String text, View.OnClickListener listener) {
        button.setText(DialogText.tr(context, text));
        button.setAllCaps(false);
        button.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        button.setMinHeight(buttonMinHeight);
        button.setMinimumHeight(buttonMinHeight);
        button.setMaxLines(2);
        button.setSingleLine(false);
        button.setInsetTop(0);
        button.setInsetBottom(0);
        button.setPaddingRelative(dp(16), dp(8), dp(16), dp(8));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = dp(4);
        button.setLayoutParams(params);
        if (listener != null) button.setOnClickListener(listener);
    }

    Field field(String hint, String value, int inputType) {
        TextInputLayout layout = new TextInputLayout(context, null,
                com.google.android.material.R.attr.textInputOutlinedDenseStyle);
        layout.setHint(DialogText.tr(context, hint));
        layout.setMinimumHeight(fieldMinHeight);
        TextInputEditText edit = new TextInputEditText(layout.getContext());
        edit.setInputType(inputType);
        edit.setText(value == null ? "" : value);
        edit.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        edit.setMinHeight(dp(48));
        layout.addView(edit, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if ((inputType & InputType.TYPE_TEXT_FLAG_MULTI_LINE) != 0) {
            edit.setSingleLine(false);
            edit.setMinLines(3);
            edit.setMinHeight(multilineMinHeight);
            edit.setGravity(Gravity.TOP | Gravity.START);
            layout.setMinimumHeight(multilineMinHeight);
            layout.setEndIconMode(TextInputLayout.END_ICON_NONE);
        }
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = spaceField;
        layout.setLayoutParams(params);
        return new Field(layout, edit);
    }

    Field textField(String hint, String value) {
        return field(hint, value, InputType.TYPE_CLASS_TEXT);
    }

    Field multilineField(String hint, String value) {
        return field(hint, value, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
    }

    Field numberField(String hint, String value) {
        return field(hint, value, InputType.TYPE_CLASS_NUMBER);
    }

    Field decimalField(String hint, String value) {
        return field(hint, value,
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
    }

    Dropdown dropdown(String hint, String[] values, String selected) {
        return dropdown(hint, values, values, selected);
    }

    Dropdown dropdown(String hint, String[] values, String[] labels, String selected) {
        TextInputLayout layout = new TextInputLayout(context, null,
                com.google.android.material.R.attr.textInputOutlinedExposedDropdownMenuStyle);
        layout.setHint(DialogText.tr(context, hint));
        layout.setMinimumHeight(fieldMinHeight);
        MaterialAutoCompleteTextView view = new MaterialAutoCompleteTextView(layout.getContext());
        view.setInputType(InputType.TYPE_NULL);
        view.setKeyListener(null);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        view.setMinHeight(fieldMinHeight);
        ArrayAdapter<String> adapter = new ArrayAdapter<>(context,
                android.R.layout.simple_list_item_1, labels);
        view.setAdapter(adapter);
        int selectedIndex = indexOf(values, selected);
        view.setText(labels[selectedIndex], false);
        view.setOnItemClickListener((parent, item, position, id) ->
                view.setText(labels[position], false));
        view.setOnClickListener(v -> view.showDropDown());
        layout.setEndIconOnClickListener(v -> view.showDropDown());
        layout.addView(view, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = spaceField;
        layout.setLayoutParams(params);
        return new Dropdown(layout, view, values, labels);
    }

    private static int indexOf(String[] values, String value) {
        if (value != null) {
            for (int i = 0; i < values.length; i++) {
                if (values[i].equals(value)) return i;
            }
        }
        return 0;
    }

    MaterialSwitch switchRow(String text, boolean checked) {
        MaterialSwitch view = new MaterialSwitch(context);
        view.setText(DialogText.tr(context, text));
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        view.setChecked(checked);
        view.setMinHeight(buttonMinHeight);
        view.setPaddingRelative(0, dp(4), 0, dp(4));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        params.bottomMargin = spaceSwitch;
        view.setLayoutParams(params);
        return view;
    }

    Dialog dialog(String title, View content, String positive, Runnable positiveAction,
                  String negative, Runnable negativeAction, float heightFraction) {
        final Dialog dialog = new Dialog(context);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        final int dialogWidth = dialogWidth();
        if (title != null && !title.isEmpty()) dialog.setTitle(DialogText.tr(context, title));

        LinearLayout root = column();
        root.setOrientation(LinearLayout.VERTICAL);

        int headerHeight = 0;
        if (title != null && !title.isEmpty()) {
            TextView header = new TextView(context);
            header.setText(DialogText.tr(context, title));
            header.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20);
            header.setTypeface(Typeface.DEFAULT_BOLD);
            header.setTextColor(MaterialColors.getColor(header,
                    com.google.android.material.R.attr.colorOnSurface, 0xFF000000));
            header.setPaddingRelative(dp(24), dp(20), dp(24), dp(12));
            header.setMaxLines(2);
            header.setEllipsize(TextUtils.TruncateAt.END);
            root.addView(header, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            root.addView(divider(), new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));
            header.measure(View.MeasureSpec.makeMeasureSpec(dialogWidth, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
            headerHeight = header.getMeasuredHeight() + dp(1);
        }

        View body = content;
        if (content instanceof MaxHeightScrollView) {
            MaxHeightScrollView wrapper = (MaxHeightScrollView) content;
            if (wrapper.getChildCount() == 1) {
                body = wrapper.getChildAt(0);
                wrapper.removeView(body);
            }
        }
        NestedScrollView scroll = new NestedScrollView(context);
        scroll.setFillViewport(false);
        scroll.setClipToPadding(false);
        scroll.setPaddingRelative(0, dp(4), 0, 0);
        scroll.addView(body, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        root.addView(divider(), new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));
        LinearLayout footer = row();
        footer.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        footer.setPaddingRelative(dp(16), dp(8), dp(16), dp(8));
        if (negative != null) {
            MaterialButton button = secondary(negative, v -> {
                if (negativeAction != null) negativeAction.run();
                dialog.dismiss();
            });
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            params.setMarginEnd(dp(8));
            footer.addView(button, params);
        }
        if (positive != null) {
            MaterialButton button = primary(positive, v -> {
                if (positiveAction != null) positiveAction.run();
                dialog.dismiss();
            });
            footer.addView(button, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        root.addView(footer, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        MaterialCardView card = new MaterialCardView(context);
        card.setRadius(cornerRadius);
        card.setCardElevation(0);
        card.setUseCompatPadding(false);
        card.setClipToOutline(true);
        card.setCardBackgroundColor(MaterialColors.getColor(card,
                com.google.android.material.R.attr.colorSurfaceContainerHigh, 0xFFFFFFFF));
        card.addView(root, new MaterialCardView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        dialog.setContentView(card, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        dialog.setCanceledOnTouchOutside(true);

        int screenHeight = context.getResources().getDisplayMetrics().heightPixels;
        float fraction = Math.max(0.85f, Math.min(0.90f, heightFraction));
        int maxHeight = (int) (screenHeight * fraction);
        body.measure(View.MeasureSpec.makeMeasureSpec(dialogWidth, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        footer.measure(View.MeasureSpec.makeMeasureSpec(dialogWidth, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        int desired = headerHeight + body.getMeasuredHeight()
                + footer.getMeasuredHeight() + dp(2);
        final int rootHeight = Math.max(dp(160), Math.min(desired, maxHeight));

        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            window.setDimAmount(0.32f);
            window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }
        dialog.setOnShowListener(d -> {
            Window shown = dialog.getWindow();
            if (shown == null) return;
            shown.setLayout(dialogWidth, rootHeight);
            shown.setGravity(Gravity.CENTER);
            card.getViewTreeObserver().addOnGlobalLayoutListener(() -> {
                Rect frame = new Rect();
                card.getWindowVisibleDisplayFrame(frame);
                int visible = frame.height();
                if (visible <= 0) return;
                int target = visible < rootHeight - dp(120)
                        ? Math.max(visible, dp(240)) : rootHeight;
                if (Math.abs(target - shown.getAttributes().height) > dp(8)) {
                    shown.setLayout(dialogWidth, target);
                }
            });
        });
        dialog.show();
        return dialog;
    }

    private int dialogWidth() {
        int screen = context.getResources().getDisplayMetrics().widthPixels;
        int available = screen - windowMargin * 2;
        return Math.max(dp(240), Math.min(available, maxDialogWidth));
    }

    private View divider() {
        View divider = new View(context);
        divider.setBackgroundColor(MaterialColors.getColor(divider,
                com.google.android.material.R.attr.colorOutlineVariant, 0xFFE0E0E0));
        divider.setAlpha(0.6f);
        return divider;
    }

    static final class MaxHeightScrollView extends NestedScrollView {
        private float maxHeightFraction = 0.86f;

        MaxHeightScrollView(Context context) {
            super(context);
        }

        void setMaxHeightFraction(float fraction) {
            maxHeightFraction = Math.max(0.35f, Math.min(0.95f, fraction));
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int screen = getResources().getDisplayMetrics().heightPixels;
            int reserved = (int) (160 * getResources().getDisplayMetrics().density);
            int desired = Math.min((int) (screen * maxHeightFraction), screen - reserved);
            desired = Math.max(desired, (int) (screen * 0.35f));
            int parentMax = MeasureSpec.getMode(heightMeasureSpec) == MeasureSpec.UNSPECIFIED
                    ? Integer.MAX_VALUE : MeasureSpec.getSize(heightMeasureSpec);
            int max = Math.min(desired, parentMax);
            super.onMeasure(widthMeasureSpec,
                    MeasureSpec.makeMeasureSpec(max, MeasureSpec.AT_MOST));
        }
    }

    static void addWeighted(LinearLayout row, View view) {
        addWeighted(row, view, 1);
    }

    static void addWeighted(LinearLayout row, View view, int weight) {
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, weight);
        params.setMarginEnd(dp(row, 12));
        row.addView(view, params);
    }

    static void addPair(LinearLayout row, View left, View right) {
        LinearLayout.LayoutParams leftParams = new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        leftParams.setMarginEnd(dp(row, 12));
        row.addView(left, leftParams);
        row.addView(right, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
    }

    private static int dp(View view, int value) {
        return (int) (value * view.getResources().getDisplayMetrics().density + 0.5f);
    }

    static String textOf(Field field) {
        return field == null ? "" : field.text();
    }

    static float parseFloat(String value, float fallback) {
        try {
            return Float.parseFloat(normalizeDigits(value).trim());
        } catch (Exception e) {
            return fallback;
        }
    }

    static int parseInt(String value, int fallback) {
        try {
            return Integer.parseInt(normalizeDigits(value).trim());
        } catch (Exception e) {
            return fallback;
        }
    }

    static long parseLong(String value, long fallback) {
        try {
            return Long.parseLong(normalizeDigits(value).trim());
        } catch (Exception e) {
            return fallback;
        }
    }

    static String normalizeDigits(String value) {
        if (value == null) return "";
        StringBuilder out = new StringBuilder(value.length());
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            if (c >= '\u0660' && c <= '\u0669') {
                out.append((char) ('0' + (c - '\u0660')));
            } else if (c >= '\u06F0' && c <= '\u06F9') {
                out.append((char) ('0' + (c - '\u06F0')));
            } else {
                out.append(c);
            }
        }
        return out.toString();
    }

    static final class Section {
        final MaterialCardView card;
        final LinearLayout content;

        Section(MaterialCardView card, LinearLayout content) {
            this.card = card;
            this.content = content;
        }
    }

    static final class Field {
        final TextInputLayout layout;
        final TextInputEditText edit;

        Field(TextInputLayout layout, TextInputEditText edit) {
            this.layout = layout;
            this.edit = edit;
        }

        String text() {
            return edit.getText() == null ? "" : edit.getText().toString();
        }

        void setText(String value) {
            edit.setText(value == null ? "" : value);
        }
    }

    static final class Dropdown {
        final TextInputLayout layout;
        final MaterialAutoCompleteTextView view;
        final String[] values;
        final String[] labels;

        Dropdown(TextInputLayout layout, MaterialAutoCompleteTextView view,
                 String[] values, String[] labels) {
            this.layout = layout;
            this.view = view;
            this.values = values;
            this.labels = labels;
        }

        String selected() {
            String text = view.getText() == null ? "" : view.getText().toString();
            for (int i = 0; i < labels.length; i++) {
                if (labels[i].equals(text)) return values[i];
            }
            return values[0];
        }

        void select(String value) {
            view.setText(labels[indexOf(values, value)], false);
        }
    }
}
