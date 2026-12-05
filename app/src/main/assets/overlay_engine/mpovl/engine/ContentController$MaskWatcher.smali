.class final Lmpovl/engine/ContentController$MaskWatcher;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MaskWatcher"
.end annotation


# instance fields
.field private busy:Z

.field private final edit:Landroid/widget/EditText;

.field private final field:Lmpovl/engine/ContentController$Field;

.field private final mask:Ljava/lang/String;

.field final synthetic this$0:Lmpovl/engine/ContentController;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Landroid/widget/EditText;Ljava/lang/String;Lmpovl/engine/ContentController$Field;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->this$0:Lmpovl/engine/ContentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmpovl/engine/ContentController$MaskWatcher;->edit:Landroid/widget/EditText;

    if-nez p3, :cond_b

    const-string p3, ""

    :cond_b
    iput-object p3, p0, Lmpovl/engine/ContentController$MaskWatcher;->mask:Ljava/lang/String;

    iput-object p4, p0, Lmpovl/engine/ContentController$MaskWatcher;->field:Lmpovl/engine/ContentController$Field;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 5

    iget-boolean v0, p0, Lmpovl/engine/ContentController$MaskWatcher;->busy:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lmpovl/engine/ContentController$MaskWatcher;->mask:Ljava/lang/String;

    # invokes: Lmpovl/engine/ContentController;->applyMask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$1100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_29

    iput-boolean v1, p0, Lmpovl/engine/ContentController$MaskWatcher;->busy:Z

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->edit:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->edit:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setSelection(I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->busy:Z

    :cond_29
    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->field:Lmpovl/engine/ContentController$Field;

    iget-boolean p1, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    if-eqz p1, :cond_30

    return-void

    :cond_30
    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->field:Lmpovl/engine/ContentController$Field;

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->field:Lmpovl/engine/ContentController$Field;

    iput-boolean v1, p1, Lmpovl/engine/ContentController$Field;->touched:Z

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {p1}, Lmpovl/engine/ContentController$Field;->updateCounter()V

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->refreshing:Z
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$1000(Lmpovl/engine/ContentController;)Z

    move-result p1

    if-nez p1, :cond_4a

    iget-object p1, p0, Lmpovl/engine/ContentController$MaskWatcher;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    :cond_4a
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
