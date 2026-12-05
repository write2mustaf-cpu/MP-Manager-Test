package mpovl.engine;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.util.Base64;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.TextView;

import java.util.Map;

/**
 * Entry point called from generated smali right after AlertDialog.show().
 * It binds workflows to the three standard dialog buttons and to dialog events.
 */
public final class MpDialogEngine {

    private MpDialogEngine() {
    }

    public static View content(Context context, String configJson) {
        try {
            if (context == null || configJson == null || configJson.length() == 0) return null;
            Map<String, Object> config = MpJson.obj(MpJson.parse(configJson));
            if (config == null) return null;
            Map<String, Object> content = MpJson.obj(config.get("content"));
            if (content == null) return null;
            return ContentController.build(context, content).getView();
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static void attach(Context context, AlertDialog dialog, String configJson) {
        try {
            if (dialog == null || configJson == null || configJson.length() == 0) return;
            Map<String, Object> config = MpJson.obj(MpJson.parse(configJson));
            if (config == null) return;

            applyStyle(context, dialog, MpJson.obj(config.get("style")));
            AndroidHost host = new AndroidHost(context, dialog);
            HandlerScheduler scheduler = new HandlerScheduler();
            WorkflowRunner runner = new WorkflowRunner(host, scheduler,
                    MpJson.obj(config.get("vars")));
            ContentController content = ContentController.forView(
                    dialog.getWindow() == null ? null : dialog.getWindow().getDecorView());
            if (content != null) content.attach(runner);

            Map<String, Object> buttons = MpJson.obj(config.get("buttons"));
            if (buttons != null) {
                bind(dialog, runner, content, "positive", AlertDialog.BUTTON_POSITIVE,
                        MpJson.obj(buttons.get("positive")), true);
                bind(dialog, runner, content, "negative", AlertDialog.BUTTON_NEGATIVE,
                        MpJson.obj(buttons.get("negative")), false);
                bind(dialog, runner, content, "neutral", AlertDialog.BUTTON_NEUTRAL,
                        MpJson.obj(buttons.get("neutral")), false);
            }

            Map<String, Object> events = MpJson.obj(config.get("events"));
            if (events != null) {
                Map<String, Object> shown = MpJson.obj(events.get("shown"));
                if (shown != null) {
                    scheduler.postDelayed(new RunTask(runner, shown, "shown"),
                            MpJson.num(shown, "delay", 0));
                }
                Map<String, Object> dismissed = MpJson.obj(events.get("dismissed"));
                if (dismissed != null) {
                    dialog.setOnDismissListener(new DismissTask(runner, content, dismissed));
                }
            }
        } catch (Throwable ignored) {
            // A broken workflow must never take down the host application.
        }
    }

    private static void applyStyle(Context context, AlertDialog dialog, Map<String, Object> style) {
        if (style == null) return;
        Window window = dialog.getWindow();
        if (window != null) {
            double dim = MpJson.dbl(style, "dim", -1);
            if (dim >= 0) {
                window.setDimAmount((float) Math.max(0, Math.min(1, dim)));
            }
            int gravity = (int) MpJson.num(style, "gravity", -1);
            if (gravity >= 0) window.setGravity(gravity);
            int width = (int) MpJson.num(style, "widthDp", 0);
            int height = (int) MpJson.num(style, "heightDp", 0);
            if (width > 0 || height > 0) {
                int w = width > 0 ? dp(context, width) : WindowManager.LayoutParams.WRAP_CONTENT;
                int h = height > 0 ? dp(context, height) : WindowManager.LayoutParams.WRAP_CONTENT;
                window.setLayout(w, h);
            }
        }
        styleText((TextView) dialog.findViewById(android.R.id.title), style,
                "titleSize", "titleGravity", "titleBold");
        styleText((TextView) dialog.findViewById(android.R.id.message), style,
                "msgSize", "msgGravity", "msgBold");
        float btnSize = (float) MpJson.dbl(style, "btnSize", 0);
        boolean caps = MpJson.bool(style, "btnAllCaps", false);
        styleButton(dialog.getButton(AlertDialog.BUTTON_POSITIVE), btnSize, caps);
        styleButton(dialog.getButton(AlertDialog.BUTTON_NEGATIVE), btnSize, caps);
        styleButton(dialog.getButton(AlertDialog.BUTTON_NEUTRAL), btnSize, caps);
        String icon = MpJson.str(style, "icon", null);
        if (icon != null && icon.length() > 0) {
            try {
                int comma = icon.indexOf("base64,");
                if (comma >= 0) icon = icon.substring(comma + 7);
                byte[] bytes = Base64.decode(icon, Base64.DEFAULT);
                Bitmap bitmap = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
                if (bitmap != null) {
                    dialog.setIcon(new BitmapDrawable(context.getResources(), bitmap));
                }
            } catch (Throwable ignored) {
            }
        }
    }

    private static void styleText(TextView view, Map<String, Object> style, String sizeKey,
                                  String gravityKey, String boldKey) {
        if (view == null) return;
        float size = (float) MpJson.dbl(style, sizeKey, 0);
        if (size > 0) view.setTextSize(size);
        int gravity = (int) MpJson.num(style, gravityKey, -1);
        if (gravity >= 0) view.setGravity(gravity);
        if (MpJson.bool(style, boldKey, false)) {
            view.setTypeface(view.getTypeface(), Typeface.BOLD);
        }
    }

    private static void styleButton(Button button, float size, boolean caps) {
        if (button == null) return;
        if (size > 0) button.setTextSize(size);
        button.setAllCaps(caps);
    }

    private static int dp(Context context, int value) {
        return (int) (value * context.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static void bind(AlertDialog dialog, WorkflowRunner runner,
                             ContentController content, String id, int which,
                             Map<String, Object> config, boolean validate) {
        if (config == null) return;
        Button button = dialog.getButton(which);
        if (button == null) return;
        String text = MpJson.str(config, "text", null);
        if (text != null) button.setText(text);
        Map<String, Object> workflow = MpJson.obj(config.get("workflow"));
        if (workflow != null) {
            button.setOnClickListener(new ClickTask(runner, content, workflow, id, validate));
        } else if (validate && content != null) {
            final ContentController controller = content;
            final AlertDialog target = dialog;
            button.setOnClickListener(new View.OnClickListener() {
                public void onClick(View view) {
                    if (!controller.validate()) return;
                    controller.syncVars();
                    target.dismiss();
                }
            });
        }
        Map<String, Object> longPress = MpJson.obj(config.get("longPress"));
        if (longPress != null) {
            button.setOnLongClickListener(new LongClickTask(runner, content, longPress, id, validate));
        }
    }

    private static final class ClickTask implements View.OnClickListener {
        private final WorkflowRunner runner;
        private final ContentController content;
        private final Map<String, Object> workflow;
        private final String button;
        private final boolean validate;

        ClickTask(WorkflowRunner runner, ContentController content,
                  Map<String, Object> workflow, String button, boolean validate) {
            this.runner = runner;
            this.content = content;
            this.workflow = workflow;
            this.button = button;
            this.validate = validate;
        }

        public void onClick(View view) {
            if (validate && content != null && !content.validate()) return;
            if (content != null) content.syncVars();
            runner.run(workflow, button);
        }
    }

    private static final class LongClickTask implements View.OnLongClickListener {
        private final WorkflowRunner runner;
        private final ContentController content;
        private final Map<String, Object> workflow;
        private final String button;
        private final boolean validate;

        LongClickTask(WorkflowRunner runner, ContentController content,
                      Map<String, Object> workflow, String button, boolean validate) {
            this.runner = runner;
            this.content = content;
            this.workflow = workflow;
            this.button = button;
            this.validate = validate;
        }

        public boolean onLongClick(View view) {
            if (validate && content != null && !content.validate()) return true;
            if (content != null) content.syncVars();
            runner.run(workflow, button);
            return true;
        }
    }

    private static final class DismissTask implements DialogInterface.OnDismissListener {
        private final WorkflowRunner runner;
        private final ContentController content;
        private final Map<String, Object> workflow;

        DismissTask(WorkflowRunner runner, ContentController content,
                    Map<String, Object> workflow) {
            this.runner = runner;
            this.content = content;
            this.workflow = workflow;
        }

        public void onDismiss(DialogInterface dialog) {
            if (content != null) content.syncVars();
            runner.cancel();
            runner.run(workflow, "dismissed");
        }
    }

    private static final class RunTask implements Runnable {
        private final WorkflowRunner runner;
        private final Map<String, Object> workflow;
        private final String button;

        RunTask(WorkflowRunner runner, Map<String, Object> workflow, String button) {
            this.runner = runner;
            this.workflow = workflow;
            this.button = button;
        }

        public void run() {
            runner.run(workflow, button);
        }
    }
}
