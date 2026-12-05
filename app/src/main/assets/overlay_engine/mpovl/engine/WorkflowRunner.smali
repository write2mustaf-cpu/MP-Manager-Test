.class public final Lmpovl/engine/WorkflowRunner;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmpovl/engine/WorkflowRunner$RunRequest;,
        Lmpovl/engine/WorkflowRunner$Pending;,
        Lmpovl/engine/WorkflowRunner$DrainTask;,
        Lmpovl/engine/WorkflowRunner$StartTask;,
        Lmpovl/engine/WorkflowRunner$DismissTask;
    }
.end annotation


# static fields
.field private static final LOG_LIMIT:I = 0x12c

.field private static final QUEUE_LIMIT:I = 0x10


# instance fields
.field private autoDismiss:Z

.field private autoDismissOnError:Z

.field private cancelled:Z

.field private currentButton:Ljava/lang/String;

.field private currentWorkflow:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private deadline:J

.field private dismissOnTimeout:Z

.field private final host:Lmpovl/engine/WorkflowHost;

.field private final initialVars:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final lastEnd:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final lastStart:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private logEnabled:Z

.field private maxSteps:I

.field private final pendingRuns:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lmpovl/engine/WorkflowRunner$RunRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lmpovl/engine/WorkflowRunner$Pending;",
            ">;"
        }
    .end annotation
.end field

.field private running:Z

.field private final runs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private scheduled:Z

.field private final scheduler:Lmpovl/engine/WorkflowScheduler;

.field private startedAt:J

.field private stepDelay:I

.field private final stepRuns:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private stepsExecuted:I

.field private stopOnError:Z

.field private final vars:Ljava/util/Map;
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
.method public constructor <init>(Lmpovl/engine/WorkflowHost;Lmpovl/engine/WorkflowScheduler;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/WorkflowHost;",
            "Lmpovl/engine/WorkflowScheduler;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->lastStart:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->lastEnd:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/WorkflowRunner;->stepRuns:Ljava/util/Map;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->stopOnError:Z

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->logEnabled:Z

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    iput-object p2, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    if-nez p3, :cond_44

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    :cond_44
    iput-object p3, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner;->initialVars:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lmpovl/engine/WorkflowRunner;)V
    .registers 1

    invoke-direct {p0}, Lmpovl/engine/WorkflowRunner;->drain()V

    return-void
.end method

.method static synthetic access$100(Lmpovl/engine/WorkflowRunner;)Lmpovl/engine/WorkflowScheduler;
    .registers 1

    iget-object p0, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    return-object p0
.end method

.method static synthetic access$200(Lmpovl/engine/WorkflowRunner;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lmpovl/engine/WorkflowRunner;->start(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V

    return-void
.end method

.method private addLog(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v1}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_22
    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x12c

    if-le v0, v1, :cond_33

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_22

    :cond_33
    iget-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->logEnabled:Z

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->log(Ljava/lang/String;)V

    :cond_3c
    return-void
.end method

.method private buttonOf(Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "button"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    :cond_f
    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    :cond_11
    if-nez p1, :cond_15

    const-string p1, "positive"

    :cond_15
    return-object p1
.end method

.method private drain()V
    .registers 16

    const-string v0, ": "

    const/4 v1, 0x0

    iput-boolean v1, p0, Lmpovl/engine/WorkflowRunner;->scheduled:Z

    :goto_5
    iget-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    if-nez v2, :cond_a

    return-void

    :cond_a
    iget-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->cancelled:Z

    if-eqz v2, :cond_14

    const-string v0, "cancelled"

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_14
    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v2}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v2

    iget-wide v4, p0, Lmpovl/engine/WorkflowRunner;->deadline:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_2e

    iget-wide v4, p0, Lmpovl/engine/WorkflowRunner;->deadline:J

    cmp-long v4, v2, v4

    if-ltz v4, :cond_2e

    const-string v0, "timeout"

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_2e
    iget-object v4, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmpovl/engine/WorkflowRunner$Pending;

    const-string v5, "done"

    if-nez v4, :cond_3e

    invoke-direct {p0, v5}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_3e
    iget-wide v8, v4, Lmpovl/engine/WorkflowRunner$Pending;->readyAt:J

    cmp-long v8, v8, v2

    const/4 v9, 0x1

    if-lez v8, :cond_6d

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v4}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    iget-wide v0, v4, Lmpovl/engine/WorkflowRunner$Pending;->readyAt:J

    sub-long/2addr v0, v2

    iget-wide v4, p0, Lmpovl/engine/WorkflowRunner;->deadline:J

    cmp-long v4, v4, v6

    if-lez v4, :cond_60

    iget-wide v4, p0, Lmpovl/engine/WorkflowRunner;->deadline:J

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :cond_60
    iput-boolean v9, p0, Lmpovl/engine/WorkflowRunner;->scheduled:Z

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    new-instance v3, Lmpovl/engine/WorkflowRunner$DrainTask;

    invoke-direct {v3, p0}, Lmpovl/engine/WorkflowRunner$DrainTask;-><init>(Lmpovl/engine/WorkflowRunner;)V

    invoke-interface {v2, v3, v0, v1}, Lmpovl/engine/WorkflowScheduler;->postDelayed(Ljava/lang/Runnable;J)V

    return-void

    :cond_6d
    iget-object v2, v4, Lmpovl/engine/WorkflowRunner$Pending;->step:Ljava/util/Map;

    const-string v3, "enabled"

    invoke-static {v2, v3, v9}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_78

    goto :goto_5

    :cond_78
    const-string v3, "action"

    const-string v8, ""

    invoke-static {v2, v3, v8}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v10, "condition"

    invoke-interface {v2, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v10

    const-string v11, "if"

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b2

    if-eqz v10, :cond_b2

    invoke-direct {p0, v10}, Lmpovl/engine/WorkflowRunner;->eval(Ljava/util/Map;)Z

    move-result v10

    if-nez v10, :cond_b2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "condition false: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_b2
    const-string v10, "maxRuns"

    invoke-static {v2, v10, v6, v7}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v10, v10

    if-lez v10, :cond_fa

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->stepKey(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v11

    iget-object v12, p0, Lmpovl/engine/WorkflowRunner;->stepRuns:Ljava/util/Map;

    invoke-interface {v12, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_d4

    iget-object v12, p0, Lmpovl/engine/WorkflowRunner;->stepRuns:Ljava/util/Map;

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_d5

    :cond_d4
    move v12, v1

    :goto_d5
    if-lt v12, v10, :cond_ef

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "skip step max runs: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_ef
    iget-object v10, p0, Lmpovl/engine/WorkflowRunner;->stepRuns:Ljava/util/Map;

    add-int/lit8 v12, v12, 0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_fa
    iget v10, p0, Lmpovl/engine/WorkflowRunner;->maxSteps:I

    if-lez v10, :cond_10d

    iget v10, p0, Lmpovl/engine/WorkflowRunner;->stepsExecuted:I

    add-int/2addr v10, v9

    iput v10, p0, Lmpovl/engine/WorkflowRunner;->stepsExecuted:I

    iget v11, p0, Lmpovl/engine/WorkflowRunner;->maxSteps:I

    if-le v10, v11, :cond_10d

    const-string v0, "max steps"

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_10d
    const-string v10, "label"

    invoke-static {v2, v10, v8}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "log"

    invoke-static {v2, v10, v9}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_139

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "step "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_12d

    goto :goto_12e

    :cond_12d
    move-object v8, v3

    :goto_12e
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    :cond_139
    :try_start_139
    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->perform(Ljava/util/Map;)Z

    move-result v8
    :try_end_13d
    .catchall {:try_start_139 .. :try_end_13d} :catchall_13e

    goto :goto_16a

    :catchall_13e
    move-exception v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "error "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v8}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    move v8, v1

    :goto_16a
    iget-boolean v10, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    if-nez v10, :cond_16f

    return-void

    :cond_16f
    if-nez v8, :cond_1cd

    const-string v8, "retry"

    invoke-static {v2, v8, v6, v7}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v8, v10

    iget v10, v4, Lmpovl/engine/WorkflowRunner$Pending;->attempt:I

    if-ge v10, v8, :cond_1bc

    const-string v8, "retryDelay"

    invoke-static {v2, v8, v6, v7}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    iget-object v8, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    new-instance v12, Lmpovl/engine/WorkflowRunner$Pending;

    iget-object v13, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v13}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v13

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    add-long/2addr v13, v6

    iget v6, v4, Lmpovl/engine/WorkflowRunner$Pending;->attempt:I

    add-int/2addr v6, v9

    invoke-direct {v12, v2, v13, v14, v6}, Lmpovl/engine/WorkflowRunner$Pending;-><init>(Ljava/util/Map;JI)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "retry "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v4, Lmpovl/engine/WorkflowRunner$Pending;->attempt:I

    add-int/2addr v4, v9

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    goto :goto_1cc

    :cond_1bc
    const-string v3, "stopOnError"

    iget-boolean v4, p0, Lmpovl/engine/WorkflowRunner;->stopOnError:Z

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1cc

    const-string v0, "error"

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_1cc
    :goto_1cc
    nop

    :cond_1cd
    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e1

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1e1

    invoke-direct {p0, v5}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void

    :cond_1e1
    goto/16 :goto_5
.end method

.method private eval(Ljava/util/Map;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    const-string v1, "always"

    invoke-static {p1, v1, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    return v2

    :cond_e
    const-string v1, "never"

    invoke-static {p1, v1, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_17

    return v0

    :cond_17
    const-string v1, "var"

    const-string v3, ""

    invoke-static {p1, v1, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "op"

    const-string v5, "eq"

    invoke-static {p1, v4, v5}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "value"

    invoke-static {p1, v5, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v6, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3f

    iget-object v3, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :cond_3f
    const-string v1, "empty"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_50

    move v1, v2

    goto/16 :goto_198

    :cond_50
    move v1, v0

    goto/16 :goto_198

    :cond_53
    const-string v1, "not_empty"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_64

    move v1, v2

    goto/16 :goto_198

    :cond_64
    move v1, v0

    goto/16 :goto_198

    :cond_67
    const-string v1, "truthy"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-static {v3}, Lmpovl/engine/WorkflowRunner;->isTruthy(Ljava/lang/String;)Z

    move-result v1

    goto/16 :goto_198

    :cond_75
    const-string v1, "falsy"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_84

    invoke-static {v3}, Lmpovl/engine/WorkflowRunner;->isTruthy(Ljava/lang/String;)Z

    move-result v1

    xor-int/2addr v1, v2

    goto/16 :goto_198

    :cond_84
    const-string v1, "contains"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    goto/16 :goto_198

    :cond_92
    const-string v1, "starts_with"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a0

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    goto/16 :goto_198

    :cond_a0
    const-string v1, "ends_with"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ae

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    goto/16 :goto_198

    :cond_ae
    const-string v1, "matches"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c1

    :try_start_b6
    invoke-virtual {v3, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_ba} :catch_bc

    goto/16 :goto_198

    :catch_bc
    move-exception v1

    nop

    move v1, v0

    goto/16 :goto_198

    :cond_c1
    const-string v1, "in"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e9

    nop

    const-string v1, ","

    invoke-virtual {v5, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    move v4, v0

    :goto_d1
    array-length v5, v1

    if-ge v4, v5, :cond_e6

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e3

    nop

    move v1, v2

    goto :goto_e7

    :cond_e3
    add-int/lit8 v4, v4, 0x1

    goto :goto_d1

    :cond_e6
    move v1, v0

    :goto_e7
    goto/16 :goto_198

    :cond_e9
    const-string v1, "gt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "lt"

    const-string v8, "gte"

    if-nez v6, :cond_11f

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11f

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11f

    const-string v6, "lte"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10a

    goto :goto_11f

    :cond_10a
    const-string v1, "neq"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_119

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v2

    goto/16 :goto_198

    :cond_119
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto/16 :goto_198

    :cond_11f
    :goto_11f
    const-wide/high16 v9, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v3, v9, v10}, Lmpovl/engine/WorkflowRunner;->toNum(Ljava/lang/String;D)D

    move-result-wide v11

    invoke-static {v5, v9, v10}, Lmpovl/engine/WorkflowRunner;->toNum(Ljava/lang/String;D)D

    move-result-wide v9

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_16a

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-nez v6, :cond_16a

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_145

    cmpl-double v1, v11, v9

    if-lez v1, :cond_142

    move v1, v2

    goto/16 :goto_197

    :cond_142
    move v1, v0

    goto/16 :goto_197

    :cond_145
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_154

    cmpl-double v1, v11, v9

    if-ltz v1, :cond_152

    move v1, v2

    goto/16 :goto_197

    :cond_152
    move v1, v0

    goto :goto_197

    :cond_154
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_162

    cmpg-double v1, v11, v9

    if-gez v1, :cond_160

    move v1, v2

    goto :goto_197

    :cond_160
    move v1, v0

    goto :goto_197

    :cond_162
    cmpg-double v1, v11, v9

    if-gtz v1, :cond_168

    move v1, v2

    goto :goto_197

    :cond_168
    move v1, v0

    goto :goto_197

    :cond_16a
    invoke-virtual {v3, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17a

    if-lez v3, :cond_178

    move v1, v2

    goto :goto_197

    :cond_178
    move v1, v0

    goto :goto_197

    :cond_17a
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_186

    if-ltz v3, :cond_184

    move v1, v2

    goto :goto_197

    :cond_184
    move v1, v0

    goto :goto_197

    :cond_186
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_192

    if-gez v3, :cond_190

    move v1, v2

    goto :goto_197

    :cond_190
    move v1, v0

    goto :goto_197

    :cond_192
    if-gtz v3, :cond_196

    move v1, v2

    goto :goto_197

    :cond_196
    move v1, v0

    :goto_197
    nop

    :goto_198
    const-string v3, "negate"

    invoke-static {p1, v3, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1a4

    if-nez v1, :cond_1a5

    move v0, v2

    goto :goto_1a5

    :cond_1a4
    move v0, v1

    :cond_1a5
    :goto_1a5
    return v0
.end method

.method private finish(Ljava/lang/String;)V
    .registers 8

    iget-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->scheduled:Z

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v1}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v1

    iget-object v3, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    if-eqz v3, :cond_1f

    iget-object v3, p0, Lmpovl/engine/WorkflowRunner;->lastEnd:Ljava/util/Map;

    iget-object v4, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "finish "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lmpovl/engine/WorkflowRunner;->startedAt:J

    sub-long/2addr v1, v4

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    invoke-static {v1}, Lmpovl/engine/WorkflowRunner;->isDialogButton(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_76

    const-string v1, "done"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-boolean v1, p0, Lmpovl/engine/WorkflowRunner;->autoDismiss:Z

    if-nez v1, :cond_74

    :cond_5c
    const-string v1, "error"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_68

    iget-boolean v1, p0, Lmpovl/engine/WorkflowRunner;->autoDismissOnError:Z

    if-nez v1, :cond_74

    :cond_68
    const-string v1, "timeout"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_76

    iget-boolean p1, p0, Lmpovl/engine/WorkflowRunner;->dismissOnTimeout:Z

    if-eqz p1, :cond_76

    :cond_74
    const/4 v0, 0x1

    goto :goto_77

    :cond_76
    nop

    :goto_77
    const/4 p1, 0x0

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner;->currentWorkflow:Ljava/util/Map;

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    const-wide/16 v1, 0x0

    if-nez p1, :cond_98

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmpovl/engine/WorkflowRunner$RunRequest;

    iget-object v3, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    new-instance v4, Lmpovl/engine/WorkflowRunner$StartTask;

    invoke-direct {v4, p0, p1}, Lmpovl/engine/WorkflowRunner$StartTask;-><init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/WorkflowRunner$RunRequest;)V

    invoke-interface {v3, v4, v1, v2}, Lmpovl/engine/WorkflowScheduler;->postDelayed(Ljava/lang/Runnable;J)V

    :cond_98
    if-eqz v0, :cond_a6

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    new-instance v0, Lmpovl/engine/WorkflowRunner$DismissTask;

    iget-object v3, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {v0, v3}, Lmpovl/engine/WorkflowRunner$DismissTask;-><init>(Lmpovl/engine/WorkflowHost;)V

    invoke-interface {p1, v0, v1, v2}, Lmpovl/engine/WorkflowScheduler;->postDelayed(Ljava/lang/Runnable;J)V

    :cond_a6
    return-void
.end method

.method private static formatNum(D)Ljava/lang/String;
    .registers 4

    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    cmpl-double v0, p0, v0

    if-nez v0, :cond_14

    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_14

    double-to-long p0, p0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private interp(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const-string v0, ""

    if-eqz p1, :cond_6d

    const-string v1, "${"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_d

    goto :goto_6d

    :cond_d
    nop

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-gez v3, :cond_17

    goto :goto_21

    :cond_17
    add-int/lit8 v4, v3, 0x2

    const/16 v5, 0x7d

    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    if-gez v5, :cond_22

    :goto_21
    return-object p1

    :cond_22
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    nop

    const/16 v6, 0x7c

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-ltz v6, :cond_3a

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_3b

    :cond_3a
    move-object v7, v0

    :goto_3b
    iget-object v6, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_44

    goto :goto_48

    :cond_44
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    :goto_48
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    goto :goto_10

    :cond_6d
    :goto_6d
    if-nez p1, :cond_70

    move-object p1, v0

    :cond_70
    return-object p1
.end method

.method private static isDialogButton(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "positive"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "negative"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "neutral"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method private static isTruthy(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_28

    const-string v1, "0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "false"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "null"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    nop

    :goto_29
    return v0
.end method

.method private perform(Ljava/util/Map;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "action"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    return v3

    :cond_10
    const-string v2, "if"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_56

    const-string v0, "condition"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->eval(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string v1, "then"

    goto :goto_2e

    :cond_2c
    const-string v1, "else"

    :goto_2e
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v1}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v1

    invoke-direct {p0, p1, v1, v2}, Lmpovl/engine/WorkflowRunner;->pushSteps(Ljava/util/List;J)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "if "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_56
    const-string v2, "wait"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5f

    return v4

    :cond_5f
    const-string v2, "stop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_72

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    const-string p1, "stopped"

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return v4

    :cond_72
    const-string v2, "restart"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_98

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->currentWorkflow:Ljava/util/Map;

    const-string v0, "steps"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {v0}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lmpovl/engine/WorkflowRunner;->pushSteps(Ljava/util/List;J)V

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_98
    const-string v2, "dismiss"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35f

    const-string v2, "close"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_aa

    goto/16 :goto_35f

    :cond_aa
    const-string v2, "set_text"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "text"

    if-nez v2, :cond_351

    const-string v2, "set_message"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_be

    goto/16 :goto_351

    :cond_be
    const-string v2, "set_title"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d4

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->setTitle(Ljava/lang/String;)V

    return v4

    :cond_d4
    const-string v2, "set_button_text"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ee

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->buttonOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Lmpovl/engine/WorkflowHost;->setButtonText(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_ee
    const-string v2, "button_state"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_110

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->buttonOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "state"

    const-string v6, "normal"

    invoke-static {p1, v3, v6}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, v3, p1}, Lmpovl/engine/WorkflowHost;->setButtonState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_110
    const-string v2, "enable_button"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_122

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->buttonOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v4}, Lmpovl/engine/WorkflowHost;->setButtonEnabled(Ljava/lang/String;Z)V

    return v4

    :cond_122
    const-string v2, "disable_button"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_134

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->buttonOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, v3}, Lmpovl/engine/WorkflowHost;->setButtonEnabled(Ljava/lang/String;Z)V

    return v4

    :cond_134
    const-string v2, "toast"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14a

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->toast(Ljava/lang/String;)V

    return v4

    :cond_14a
    const-string v2, "log"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15e

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_15e
    const-string v2, "clear_log"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16c

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return v4

    :cond_16c
    const-string v2, "show_log"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_181

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {p1, v0}, Lmpovl/engine/WorkflowHost;->showLog(Ljava/util/List;)V

    return v4

    :cond_181
    const-string v2, "show_dialog"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1ad

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    const-string v2, "title"

    invoke-static {p1, v2, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "button"

    const-string v5, "OK"

    invoke-static {p1, v3, v5}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v2, v1, p1}, Lmpovl/engine/WorkflowHost;->showDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v4

    :cond_1ad
    const-string v2, "set_var"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v5, "="

    const-string v6, "var "

    const-string v7, "name"

    if-eqz v2, :cond_1f8

    invoke-static {p1, v7, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1c6

    return v3

    :cond_1c6
    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    const-string v3, "value"

    invoke-static {p1, v3, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_1f8
    const-string v2, "unset_var"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20a

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-static {p1, v7, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return v4

    :cond_20a
    const-string v2, "inc_var"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v8, "1"

    const-string v9, "0"

    if-eqz v2, :cond_272

    invoke-static {p1, v7, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_221

    return v3

    :cond_221
    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22f

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    :cond_22f
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lmpovl/engine/WorkflowRunner;->toNum(Ljava/lang/String;D)D

    move-result-wide v1

    const-string v3, "by"

    invoke-static {p1, v3, v8}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, v7, v8}, Lmpovl/engine/WorkflowRunner;->toNum(Ljava/lang/String;D)D

    move-result-wide v7

    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    add-double/2addr v1, v7

    invoke-static {v1, v2}, Lmpovl/engine/WorkflowRunner;->formatNum(D)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_272
    const-string v2, "toggle_var"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c8

    invoke-static {p1, v7, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_285

    return v3

    :cond_285
    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_294

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_295

    :cond_294
    move-object v0, v9

    :goto_295
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/WorkflowRunner;->isTruthy(Ljava/lang/String;)Z

    move-result v0

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    if-eqz v0, :cond_2a2

    move-object v8, v9

    :cond_2a2
    invoke-interface {v1, p1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v4

    :cond_2c8
    const-string v1, "open_url"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2db

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->openUrl(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_2db
    const-string v1, "email"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2ee

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->sendEmail(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_2ee
    const-string v1, "call"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_301

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->dial(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_301
    const-string v1, "sms"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_314

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->sendSms(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_314
    const-string v1, "copy"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_327

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->copy(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_327
    const-string v1, "share"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33a

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->targetOf(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->share(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_33a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "unknown action: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return v3

    :cond_351
    :goto_351
    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-static {p1, v5, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lmpovl/engine/WorkflowHost;->setMessage(Ljava/lang/String;)V

    return v4

    :cond_35f
    :goto_35f
    iget-object p1, p0, Lmpovl/engine/WorkflowRunner;->host:Lmpovl/engine/WorkflowHost;

    invoke-interface {p1}, Lmpovl/engine/WorkflowHost;->dismiss()V

    return v4
.end method

.method private pushSteps(Ljava/util/List;J)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;J)V"
        }
    .end annotation

    if-eqz p1, :cond_40

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_40

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_f
    if-ltz v0, :cond_3f

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    if-nez v1, :cond_1c

    goto :goto_3c

    :cond_1c
    const-string v2, "delay"

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    iget v2, p0, Lmpovl/engine/WorkflowRunner;->stepDelay:I

    const/4 v7, 0x0

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v8, v2

    add-long/2addr v5, v8

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    new-instance v8, Lmpovl/engine/WorkflowRunner$Pending;

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    add-long/2addr v3, p2

    invoke-direct {v8, v1, v3, v4, v7}, Lmpovl/engine/WorkflowRunner$Pending;-><init>(Ljava/util/Map;JI)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    :goto_3c
    add-int/lit8 v0, v0, -0x1

    goto :goto_f

    :cond_3f
    return-void

    :cond_40
    :goto_40
    return-void
.end method

.method private start(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;J)V"
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lmpovl/engine/WorkflowRunner;->cancelled:Z

    iput-boolean v1, p0, Lmpovl/engine/WorkflowRunner;->scheduled:Z

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner;->currentWorkflow:Ljava/util/Map;

    iput-object p2, p0, Lmpovl/engine/WorkflowRunner;->currentButton:Ljava/lang/String;

    iput-wide p4, p0, Lmpovl/engine/WorkflowRunner;->startedAt:J

    const-string v2, "stopOnError"

    invoke-static {p3, v2, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->stopOnError:Z

    const-string v2, "log"

    invoke-static {p3, v2, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->logEnabled:Z

    const-string v2, "autoDismiss"

    invoke-static {p2}, Lmpovl/engine/WorkflowRunner;->isDialogButton(Ljava/lang/String;)Z

    move-result v3

    invoke-static {p3, v2, v3}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->autoDismiss:Z

    const-string v2, "autoDismissOnError"

    invoke-static {p3, v2, v1}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->autoDismissOnError:Z

    const-string v2, "dismissOnTimeout"

    invoke-static {p3, v2, v1}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lmpovl/engine/WorkflowRunner;->dismissOnTimeout:Z

    const-string v2, "stepDelay"

    const-wide/16 v3, 0x0

    invoke-static {p3, v2, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v2, v5

    iput v2, p0, Lmpovl/engine/WorkflowRunner;->stepDelay:I

    const-string v2, "maxSteps"

    invoke-static {p3, v2, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v2, v5

    iput v2, p0, Lmpovl/engine/WorkflowRunner;->maxSteps:I

    iput v1, p0, Lmpovl/engine/WorkflowRunner;->stepsExecuted:I

    const-string v2, "resetVars"

    invoke-static {p3, v2, v1}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_64

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    iget-object v5, p0, Lmpovl/engine/WorkflowRunner;->initialVars:Ljava/util/Map;

    invoke-interface {v2, v5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_64
    const-string v2, "timeout"

    invoke-static {p3, v2, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_70

    add-long/2addr v5, p4

    goto :goto_71

    :cond_70
    move-wide v5, v3

    :goto_71
    iput-wide v5, p0, Lmpovl/engine/WorkflowRunner;->deadline:J

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->lastStart:Ljava/util/Map;

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, p2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_90

    iget-object v1, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_90
    iget-object v2, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v2, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const-string v0, "initialDelay"

    invoke-static {p3, v0, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    const-string p3, "steps"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    add-long/2addr p4, v0

    invoke-direct {p0, p1, p4, p5}, Lmpovl/engine/WorkflowRunner;->pushSteps(Ljava/util/List;J)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "start "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    invoke-direct {p0}, Lmpovl/engine/WorkflowRunner;->drain()V

    return-void
.end method

.method private stepKey(Ljava/util/Map;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "id"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "action"

    const-string v2, "?"

    invoke-static {p1, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private targetOf(Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "target"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    const-string v0, "text"

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_f
    if-nez v0, :cond_19

    const-string v0, "value"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_19
    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->interp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static toNum(Ljava/lang/String;D)D
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-wide p0

    :catch_9
    move-exception p0

    return-wide p1
.end method


# virtual methods
.method public cancel()V
    .registers 2

    iget-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->cancelled:Z

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const-string v0, "cancelled"

    invoke-direct {p0, v0}, Lmpovl/engine/WorkflowRunner;->finish(Ljava/lang/String;)V

    return-void
.end method

.method public getLog()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->log:Ljava/util/List;

    return-object v0
.end method

.method public getVars()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner;->vars:Ljava/util/Map;

    return-object v0
.end method

.method public isRunning()Z
    .registers 2

    iget-boolean v0, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    return v0
.end method

.method public run(Ljava/util/Map;Ljava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    if-nez p2, :cond_7

    const-string p2, "dialog"

    :cond_7
    move-object v2, p2

    const-string p2, "guard"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string p2, "enabled"

    const/4 v0, 0x1

    invoke-static {v3, p2, v0}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_1c

    return-void

    :cond_1c
    const-string p2, "maxRuns"

    const-wide/16 v4, 0x0

    invoke-static {v3, p2, v4, v5}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v6

    long-to-int p2, v6

    const-string v1, "runOnce"

    const/4 v6, 0x0

    invoke-static {v3, v1, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2f

    goto :goto_30

    :cond_2f
    move v0, p2

    :goto_30
    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_45

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->runs:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_46

    :cond_45
    move p2, v6

    :goto_46
    const-string v1, "skip "

    if-lez v0, :cond_67

    if-lt p2, v0, :cond_67

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": max runs reached"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return-void

    :cond_67
    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->scheduler:Lmpovl/engine/WorkflowScheduler;

    invoke-interface {p2}, Lmpovl/engine/WorkflowScheduler;->now()J

    move-result-wide v7

    const-string p2, "debounce"

    invoke-static {v3, p2, v4, v5}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long p2, v9, v4

    if-lez p2, :cond_ac

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->lastStart:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ac

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->lastStart:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    sub-long v11, v7, v11

    cmp-long p2, v11, v9

    if-gez p2, :cond_ac

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": debounce"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return-void

    :cond_ac
    const-string p2, "cooldown"

    invoke-static {v3, p2, v4, v5}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long p2, v9, v4

    if-lez p2, :cond_eb

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->lastEnd:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_eb

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->lastEnd:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v7, v4

    cmp-long p2, v4, v9

    if-gez p2, :cond_eb

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": cooldown"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    return-void

    :cond_eb
    iget-boolean p2, p0, Lmpovl/engine/WorkflowRunner;->running:Z

    if-eqz p2, :cond_13d

    const-string p2, "queue"

    invoke-static {v3, p2, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_122

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    const/16 v0, 0x10

    if-ge p2, v0, :cond_122

    iget-object p2, p0, Lmpovl/engine/WorkflowRunner;->pendingRuns:Ljava/util/ArrayDeque;

    new-instance v0, Lmpovl/engine/WorkflowRunner$RunRequest;

    invoke-direct {v0, p1, v2}, Lmpovl/engine/WorkflowRunner$RunRequest;-><init>(Ljava/util/Map;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "queued "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    goto :goto_13c

    :cond_122
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": busy"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/WorkflowRunner;->addLog(Ljava/lang/String;)V

    :goto_13c
    return-void

    :cond_13d
    move-object v0, p0

    move-object v1, p1

    move-wide v4, v7

    invoke-direct/range {v0 .. v5}, Lmpovl/engine/WorkflowRunner;->start(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;J)V

    return-void
.end method
