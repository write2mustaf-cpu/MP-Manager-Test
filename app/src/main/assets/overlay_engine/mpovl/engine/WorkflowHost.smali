.class public interface abstract Lmpovl/engine/WorkflowHost;
.super Ljava/lang/Object;


# virtual methods
.method public abstract copy(Ljava/lang/String;)Z
.end method

.method public abstract dial(Ljava/lang/String;)Z
.end method

.method public abstract dismiss()V
.end method

.method public abstract log(Ljava/lang/String;)V
.end method

.method public abstract openUrl(Ljava/lang/String;)Z
.end method

.method public abstract sendEmail(Ljava/lang/String;)Z
.end method

.method public abstract sendSms(Ljava/lang/String;)Z
.end method

.method public abstract setButtonEnabled(Ljava/lang/String;Z)V
.end method

.method public abstract setButtonState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setButtonText(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract setMessage(Ljava/lang/String;)V
.end method

.method public abstract setTitle(Ljava/lang/String;)V
.end method

.method public abstract share(Ljava/lang/String;)Z
.end method

.method public abstract showDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract showLog(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract toast(Ljava/lang/String;)V
.end method
