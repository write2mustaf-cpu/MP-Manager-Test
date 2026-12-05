.class final Lmpovl/engine/WorkflowRunner$StartTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/WorkflowRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StartTask"
.end annotation


# instance fields
.field private final request:Lmpovl/engine/WorkflowRunner$RunRequest;

.field private final runner:Lmpovl/engine/WorkflowRunner;


# direct methods
.method constructor <init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/WorkflowRunner$RunRequest;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner$StartTask;->runner:Lmpovl/engine/WorkflowRunner;

    iput-object p2, p0, Lmpovl/engine/WorkflowRunner$StartTask;->request:Lmpovl/engine/WorkflowRunner$RunRequest;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$StartTask;->request:Lmpovl/engine/WorkflowRunner$RunRequest;

    iget-object v0, v0, Lmpovl/engine/WorkflowRunner$RunRequest;->workflow:Ljava/util/Map;

    const-string v1, "guard"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner$StartTask;->runner:Lmpovl/engine/WorkflowRunner;

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$StartTask;->request:Lmpovl/engine/WorkflowRunner$RunRequest;

    iget-object v2, v0, Lmpovl/engine/WorkflowRunner$RunRequest;->workflow:Ljava/util/Map;

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$StartTask;->request:Lmpovl/engine/WorkflowRunner$RunRequest;

    iget-object v3, v0, Lmpovl/engine/WorkflowRunner$RunRequest;->button:Ljava/lang/String;

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$StartTask;->runner:Lmpovl/engine/WorkflowRunner;

    # getter for: Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;
    invoke-static {v0}, Lmpovl/engine/WorkflowRunner;->access$100(Lmpovl/engine/WorkflowRunner;)Lmpovl/engine/WorkflowScheduler;

    move-result-object v0

    invoke-interface {v0}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v5

    # invokes: Lmpovl/engine/WorkflowRunner;->start(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V
    invoke-static/range {v1 .. v6}, Lmpovl/engine/WorkflowRunner;->access$200(Lmpovl/engine/WorkflowRunner;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V

    return-void
.end method
