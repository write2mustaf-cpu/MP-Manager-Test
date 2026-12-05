.class final Lmpovl/engine/WorkflowRunner$DrainTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/WorkflowRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DrainTask"
.end annotation


# instance fields
.field private final runner:Lmpovl/engine/WorkflowRunner;


# direct methods
.method constructor <init>(Lmpovl/engine/WorkflowRunner;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner$DrainTask;->runner:Lmpovl/engine/WorkflowRunner;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$DrainTask;->runner:Lmpovl/engine/WorkflowRunner;

    # invokes: Lmpovl/engine/WorkflowRunner;->drain()V
    invoke-static {v0}, Lmpovl/engine/WorkflowRunner;->access$000(Lmpovl/engine/WorkflowRunner;)V

    return-void
.end method
