package io.github.abdurazaaqmohammed.feature.apk;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Base64;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.TextView;

import androidx.appcompat.app.AlertDialog;

import com.google.android.material.dialog.MaterialAlertDialogBuilder;

/** Material preview of the size, gravity, dim, geometry and icon options. */
final class DialogStylePreview {

    private DialogStylePreview() {
    }

    static void show(Context context, DialogStyleConfig config,
                     DialogStyleEditor.ImageProvider provider) {
        show(context, config, provider, null, null, null, null, null);
    }

    static void show(Context context, DialogStyleConfig config,
                     DialogStyleEditor.ImageProvider provider, String title, String message,
                     String positive, String negative, String neutral) {
        MaterialAlertDialogBuilder builder = new MaterialAlertDialogBuilder(context);
        String previewTitle = title == null || title.isEmpty()
                ? DialogText.tr(context, "Preview title") : title;
        String previewMessage = message == null || message.isEmpty()
                ? DialogText.tr(context, "Preview message. Check the title, message, buttons, dim, position and icon.")
                : message;
        String previewPositive = positive == null || positive.isEmpty()
                ? DialogText.tr(context, "OK") : positive;
        builder.setTitle(previewTitle);
        builder.setMessage(previewMessage);
        builder.setPositiveButton(previewPositive, null);
        if (negative != null && !negative.isEmpty()) builder.setNegativeButton(negative, null);
        if (neutral != null && !neutral.isEmpty()) builder.setNeutralButton(neutral, null);
        String icon = config.iconBase64;
        if ((icon == null || icon.isEmpty()) && provider != null) icon = provider.get();
        Drawable drawable = decode(context, icon);
        if (drawable != null) builder.setIcon(drawable);
        AlertDialog dialog = builder.create();
        dialog.setOnShowListener(d -> apply(context, dialog, config));
        dialog.show();
    }

    private static void apply(Context context, AlertDialog dialog, DialogStyleConfig config) {
        Window window = dialog.getWindow();
        if (window != null) {
            if (config.dimAmount >= 0) {
                window.setDimAmount(Math.max(0f, Math.min(1f, config.dimAmount)));
            }
            if (config.dialogGravity >= 0) window.setGravity(config.dialogGravity);
            if (config.dialogWidthDp > 0 || config.dialogHeightDp > 0) {
                int width = config.dialogWidthDp > 0
                        ? dp(context, config.dialogWidthDp) : ViewGroup.LayoutParams.WRAP_CONTENT;
                int height = config.dialogHeightDp > 0
                        ? dp(context, config.dialogHeightDp) : ViewGroup.LayoutParams.WRAP_CONTENT;
                window.setLayout(width, height);
            }
        }
        TextView title = dialog.findViewById(com.google.android.material.R.id.alertTitle);
        if (title == null) title = dialog.findViewById(android.R.id.title);
        style(title, config.titleSizeSp, config.titleGravity, config.titleBold);
        style(dialog.findViewById(android.R.id.message), config.msgSizeSp, config.msgGravity,
                config.msgBold);
        styleButton(dialog.getButton(AlertDialog.BUTTON_POSITIVE), config);
        styleButton(dialog.getButton(AlertDialog.BUTTON_NEGATIVE), config);
        styleButton(dialog.getButton(AlertDialog.BUTTON_NEUTRAL), config);
    }

    private static void style(TextView view, float sizeSp, int gravity, boolean bold) {
        if (view == null) return;
        if (sizeSp > 0) view.setTextSize(sizeSp);
        if (gravity >= 0) view.setGravity(gravity);
        view.setTypeface(null, bold ? Typeface.BOLD : Typeface.NORMAL);
    }

    private static void styleButton(Button button, DialogStyleConfig config) {
        if (button == null) return;
        if (config.btnSizeSp > 0) button.setTextSize(config.btnSizeSp);
        button.setAllCaps(config.btnAllCaps);
    }

    private static Drawable decode(Context context, String base64) {
        if (base64 == null || base64.isEmpty()) return null;
        try {
            byte[] bytes = Base64.decode(base64, Base64.DEFAULT);
            Bitmap bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
            return bitmap == null ? null : new BitmapDrawable(context.getResources(), bitmap);
        } catch (Exception e) {
            return null;
        }
    }

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }
}
