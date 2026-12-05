package mpovl.engine;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.widget.Button;
import android.widget.Toast;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Real host: applies workflow effects to the live AlertDialog. */
public final class AndroidHost implements WorkflowHost {
    private final Context context;
    private final AlertDialog dialog;
    private final Map<String, String> originalText = new HashMap<String, String>();

    public AndroidHost(Context context, AlertDialog dialog) {
        this.context = context;
        this.dialog = dialog;
    }

    private Button button(String id) {
        int which;
        if ("negative".equals(id)) which = AlertDialog.BUTTON_NEGATIVE;
        else if ("neutral".equals(id)) which = AlertDialog.BUTTON_NEUTRAL;
        else which = AlertDialog.BUTTON_POSITIVE;
        return dialog.getButton(which);
    }

    public void setTitle(String text) {
        dialog.setTitle(text);
    }

    public void setMessage(String text) {
        dialog.setMessage(text);
    }

    public void setButtonText(String button, String text) {
        Button view = button(button);
        if (view != null) view.setText(text);
    }

    public void setButtonEnabled(String button, boolean enabled) {
        Button view = button(button);
        if (view != null) view.setEnabled(enabled);
    }

    public void setButtonState(String button, String state, String text) {
        Button view = button(button);
        if (view == null) return;
        String id = button == null ? "positive" : button;
        if (!originalText.containsKey(id)) originalText.put(id, String.valueOf(view.getText()));
        String original = originalText.get(id);
        if ("disabled".equals(state)) {
            view.setEnabled(false);
        } else if ("loading".equals(state)) {
            view.setEnabled(false);
            view.setText(text == null || text.length() == 0 ? "..." : text);
        } else if ("normal".equals(state)) {
            view.setEnabled(true);
            view.setText(text == null || text.length() == 0 ? original : text);
        } else {
            view.setEnabled(true);
            view.setText(text == null || text.length() == 0 ? original : text);
        }
    }

    public void dismiss() {
        dialog.dismiss();
    }

    public void toast(String text) {
        Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
    }

    public boolean openUrl(String target) {
        try {
            Uri uri = Uri.parse(target);
            if (uri.getScheme() == null) uri = Uri.parse("https://" + target);
            return launch(new Intent(Intent.ACTION_VIEW, uri));
        } catch (Exception e) {
            return fail(e);
        }
    }

    public boolean sendEmail(String target) {
        try {
            String value = target.startsWith("mailto:") ? target : "mailto:" + target;
            return launch(new Intent(Intent.ACTION_SENDTO, Uri.parse(value)));
        } catch (Exception e) {
            return fail(e);
        }
    }

    public boolean dial(String target) {
        try {
            String value = target.startsWith("tel:") ? target : "tel:" + target;
            return launch(new Intent(Intent.ACTION_DIAL, Uri.parse(value)));
        } catch (Exception e) {
            return fail(e);
        }
    }

    public boolean sendSms(String target) {
        try {
            String value = target.startsWith("smsto:") || target.startsWith("sms:")
                    ? target : "smsto:" + target;
            return launch(new Intent(Intent.ACTION_SENDTO, Uri.parse(value)));
        } catch (Exception e) {
            return fail(e);
        }
    }

    public boolean copy(String text) {
        try {
            Object service = context.getSystemService(Context.CLIPBOARD_SERVICE);
            if (!(service instanceof ClipboardManager)) return false;
            ((ClipboardManager) service).setPrimaryClip(
                    ClipData.newPlainText("MP Manager", text));
            return true;
        } catch (Exception e) {
            return fail(e);
        }
    }

    public boolean share(String text) {
        try {
            Intent send = new Intent(Intent.ACTION_SEND);
            send.setType("text/plain");
            send.putExtra(Intent.EXTRA_TEXT, text);
            return launch(Intent.createChooser(send, null));
        } catch (Exception e) {
            return fail(e);
        }
    }

    public void showDialog(String title, String text, String button) {
        try {
            AlertDialog.Builder builder = new AlertDialog.Builder(context);
            if (title != null && title.length() > 0) builder.setTitle(title);
            if (text != null && text.length() > 0) builder.setMessage(text);
            builder.setPositiveButton(button == null || button.length() == 0 ? "OK" : button, null);
            builder.show();
        } catch (Throwable ignored) {
        }
    }

    public void showLog(List<String> log) {
        StringBuilder sb = new StringBuilder();
        int start = Math.max(0, log.size() - 60);
        for (int i = start; i < log.size(); i++) {
            if (sb.length() > 0) sb.append('\n');
            sb.append(log.get(i));
        }
        if (sb.length() > 6000) sb.setLength(6000);
        showDialog("Execution log", sb.toString(), "OK");
    }

    public void log(String line) {
        android.util.Log.d("MpDialogEngine", line);
    }

    private boolean launch(Intent intent) {
        if (!(context instanceof Activity)) {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        }
        context.startActivity(intent);
        return true;
    }

    private boolean fail(Exception e) {
        String message = e instanceof ActivityNotFoundException
                ? "No app found for this action" : "Action failed";
        try {
            Toast.makeText(context, message, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {
        }
        return false;
    }
}
