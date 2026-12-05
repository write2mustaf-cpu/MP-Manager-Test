.class Lmpovl/engine/ContentController$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->addFieldInput(Lmpovl/engine/ContentController$Field;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$field:Lmpovl/engine/ContentController$Field;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$8;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$8;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lmpovl/engine/ContentController$8;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v0, p0, Lmpovl/engine/ContentController$8;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {v0}, Lmpovl/engine/ContentController$Field;->initialValue()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lmpovl/engine/ContentController$8;->val$field:Lmpovl/engine/ContentController$Field;

    iput-boolean v1, p1, Lmpovl/engine/ContentController$Field;->touched:Z

    iget-object p1, p0, Lmpovl/engine/ContentController$8;->val$field:Lmpovl/engine/ContentController$Field;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    iget-object p1, p0, Lmpovl/engine/ContentController$8;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method
