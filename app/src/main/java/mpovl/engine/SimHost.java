package mpovl.engine;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Non-executing host used by the editor's simulation mode. It records what the workflow
 * would do; it never opens links, dials numbers or touches the clipboard.
 */
public final class SimHost implements WorkflowHost {
    public final List<String> events = new ArrayList<String>();
    public final Map<String, String> buttons = new HashMap<String, String>();
    public final Map<String, Boolean> enabled = new HashMap<String, Boolean>();
    public String title = "";
    public String message = "";
    public boolean dismissed;
    public boolean failNext;

    public void setTitle(String text) {
        title = text;
        events.add("title: " + text);
    }

    public void setMessage(String text) {
        message = text;
        events.add("message: " + text);
    }

    public void setButtonText(String button, String text) {
        buttons.put(button, text);
        events.add("button " + button + " text: " + text);
    }

    public void setButtonEnabled(String button, boolean value) {
        enabled.put(button, value);
        events.add("button " + button + " enabled: " + value);
    }

    public void setButtonState(String button, String state, String text) {
        enabled.put(button, !"loading".equals(state) && !"disabled".equals(state));
        events.add("button " + button + " state: " + state
                + (text == null || text.length() == 0 ? "" : " (" + text + ")"));
    }

    public void dismiss() {
        dismissed = true;
        events.add("dismiss");
    }

    public void toast(String text) {
        events.add("toast: " + text);
    }

    public boolean openUrl(String target) {
        return done("open_url", target);
    }

    public boolean sendEmail(String target) {
        return done("email", target);
    }

    public boolean dial(String target) {
        return done("call", target);
    }

    public boolean sendSms(String target) {
        return done("sms", target);
    }

    public boolean copy(String text) {
        return done("copy", text);
    }

    public boolean share(String text) {
        return done("share", text);
    }

    public void showDialog(String title, String text, String button) {
        events.add("dialog: " + title + " | " + text + " | " + button);
    }

    public void showLog(List<String> log) {
        events.add("show_log: " + log.size() + " lines");
    }

    public void log(String line) {
        events.add("log: " + line);
    }

    private boolean done(String action, String target) {
        events.add(action + ": " + target);
        if (failNext) {
            failNext = false;
            return false;
        }
        return true;
    }
}
