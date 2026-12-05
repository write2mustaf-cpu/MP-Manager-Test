.class final Lmpovl/engine/MpDialogEngine$DismissTask;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/MpDialogEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DismissTask"
.end annotation


# instance fields
.field private final content:Lmpovl/engine/ContentController;

.field private final runner:Lmpovl/engine/WorkflowRunner;

.field private final workflow:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/WorkflowRunner;",
            "Lmpovl/engine/ContentController;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->runner:Lmpovl/engine/WorkflowRunner;

    iput-object p2, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->content:Lmpovl/engine/ContentController;

    iput-object p3, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->workflow:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->content:Lmpovl/engine/ContentController;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->content:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->syncVars()V

    :cond_9
    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->runner:Lmpovl/engine/WorkflowRunner;

    invoke-virtual {p1}, Lmpovl/engine/WorkflowRunner;->cancel()V

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->runner:Lmpovl/engine/WorkflowRunner;

    iget-object v0, p0, Lmpovl/engine/MpDialogEngine$DismissTask;->workflow:Ljava/util/Map;

    const-string v1, "dismissed"

    invoke-virtual {p1, v0, v1}, Lmpovl/engine/WorkflowRunner;->run(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method
