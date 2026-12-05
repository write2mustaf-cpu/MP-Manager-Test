package mpovl.engine;

import java.util.List;

/** Everything the workflow engine is allowed to do to its dialog host. */
public interface WorkflowHost {
    void setTitle(String text);

    void setMessage(String text);

    void setButtonText(String button, String text);

    void setButtonEnabled(String button, boolean enabled);

    void setButtonState(String button, String state, String text);

    void dismiss();

    void toast(String text);

    boolean openUrl(String target);

    boolean sendEmail(String target);

    boolean dial(String target);

    boolean sendSms(String target);

    boolean copy(String text);

    boolean share(String text);

    void showDialog(String title, String text, String button);

    void showLog(List<String> log);

    void log(String line);
}
