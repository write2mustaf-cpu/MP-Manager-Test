.class final Lmpovl/engine/ContentController$SimpleWatcher;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SimpleWatcher"
.end annotation


# instance fields
.field private final field:Lmpovl/engine/ContentController$Field;

.field final synthetic this$0:Lmpovl/engine/ContentController;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$SimpleWatcher;->this$0:Lmpovl/engine/ContentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmpovl/engine/ContentController$SimpleWatcher;->field:Lmpovl/engine/ContentController$Field;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController$SimpleWatcher;->field:Lmpovl/engine/ContentController$Field;

    iget-boolean v0, v0, Lmpovl/engine/ContentController$Field;->updating:Z

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lmpovl/engine/ContentController$SimpleWatcher;->field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p1, p0, Lmpovl/engine/ContentController$SimpleWatcher;->field:Lmpovl/engine/ContentController$Field;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lmpovl/engine/ContentController$Field;->touched:Z

    iget-object p1, p0, Lmpovl/engine/ContentController$SimpleWatcher;->field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {p1}, Lmpovl/engine/ContentController$Field;->updateCounter()V

    iget-object p1, p0, Lmpovl/engine/ContentController$SimpleWatcher;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->refreshing:Z
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$1000(Lmpovl/engine/ContentController;)Z

    move-result p1

    if-nez p1, :cond_26

    iget-object p1, p0, Lmpovl/engine/ContentController$SimpleWatcher;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    :cond_26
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
