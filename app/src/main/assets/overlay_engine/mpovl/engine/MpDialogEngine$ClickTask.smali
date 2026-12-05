.class final Lmpovl/engine/MpDialogEngine$ClickTask;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/MpDialogEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ClickTask"
.end annotation


# instance fields
.field private final button:Ljava/lang/String;

.field private final content:Lmpovl/engine/ContentController;

.field private final runner:Lmpovl/engine/WorkflowRunner;

.field private final validate:Z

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
.method constructor <init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/util/Map;Ljava/lang/String;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/WorkflowRunner;",
            "Lmpovl/engine/ContentController;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->runner:Lmpovl/engine/WorkflowRunner;

    iput-object p2, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->content:Lmpovl/engine/ContentController;

    iput-object p3, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->workflow:Ljava/util/Map;

    iput-object p4, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->button:Ljava/lang/String;

    iput-boolean p5, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->validate:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-boolean p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->validate:Z

    if-eqz p1, :cond_11

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->content:Lmpovl/engine/ContentController;

    if-eqz p1, :cond_11

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->content:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->validate()Z

    move-result p1

    if-nez p1, :cond_11

    return-void

    :cond_11
    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->content:Lmpovl/engine/ContentController;

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->content:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->syncVars()V

    :cond_1a
    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->runner:Lmpovl/engine/WorkflowRunner;

    iget-object v0, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->workflow:Ljava/util/Map;

    iget-object v1, p0, Lmpovl/engine/MpDialogEngine$ClickTask;->button:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lmpovl/engine/WorkflowRunner;->run(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method
