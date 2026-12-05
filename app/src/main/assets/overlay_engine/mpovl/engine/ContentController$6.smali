.class Lmpovl/engine/ContentController$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->addButton(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$resetAll:Z

.field final synthetic val$workflow:Ljava/util/Map;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;ZLjava/util/Map;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    iput-boolean p2, p0, Lmpovl/engine/ContentController$6;->val$resetAll:Z

    iput-object p3, p0, Lmpovl/engine/ContentController$6;->val$workflow:Ljava/util/Map;

    iput-object p4, p0, Lmpovl/engine/ContentController$6;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-boolean p1, p0, Lmpovl/engine/ContentController$6;->val$resetAll:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->resetAllFields()V

    return-void

    :cond_a
    iget-object p1, p0, Lmpovl/engine/ContentController$6;->val$workflow:Ljava/util/Map;

    if-eqz p1, :cond_46

    iget-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$200(Lmpovl/engine/ContentController;)Lmpovl/engine/WorkflowRunner;

    move-result-object p1

    if-nez p1, :cond_17

    goto :goto_46

    :cond_17
    iget-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->validate()Z

    move-result p1

    if-nez p1, :cond_20

    return-void

    :cond_20
    iget-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->syncVars()V

    iget-object p1, p0, Lmpovl/engine/ContentController$6;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$200(Lmpovl/engine/ContentController;)Lmpovl/engine/WorkflowRunner;

    move-result-object p1

    iget-object v0, p0, Lmpovl/engine/ContentController$6;->val$workflow:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lmpovl/engine/ContentController$6;->val$id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lmpovl/engine/WorkflowRunner;->run(Ljava/util/Map;Ljava/lang/String;)V

    return-void

    :cond_46
    :goto_46
    return-void
.end method
