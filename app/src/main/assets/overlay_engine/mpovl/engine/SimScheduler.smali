.class public final Lmpovl/engine/SimScheduler;
.super Ljava/lang/Object;

# interfaces
.implements Lmpovl/engine/WorkflowScheduler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmpovl/engine/SimScheduler$Task;
    }
.end annotation


# instance fields
.field private now:J

.field private final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/SimScheduler$Task;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public now()J
    .registers 3

    iget-wide v0, p0, Lmpovl/engine/SimScheduler;->now:J

    return-wide v0
.end method

.method public postDelayed(Ljava/lang/Runnable;J)V
    .registers 10

    iget-object v0, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    new-instance v1, Lmpovl/engine/SimScheduler$Task;

    iget-wide v2, p0, Lmpovl/engine/SimScheduler;->now:J

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    add-long/2addr v2, p2

    invoke-direct {v1, v2, v3, p1}, Lmpovl/engine/SimScheduler$Task;-><init>(JLjava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public runAll()V
    .registers 9

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4e

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x2710

    if-ge v1, v3, :cond_4e

    nop

    const/4 v1, 0x1

    move v3, v0

    :goto_13
    iget-object v4, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object v5, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    if-ge v1, v4, :cond_37

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmpovl/engine/SimScheduler$Task;

    iget-wide v4, v4, Lmpovl/engine/SimScheduler$Task;->at:J

    iget-object v6, p0, Lmpovl/engine/SimScheduler;->tasks:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmpovl/engine/SimScheduler$Task;

    iget-wide v6, v6, Lmpovl/engine/SimScheduler$Task;->at:J

    cmp-long v4, v4, v6

    if-gez v4, :cond_34

    move v3, v1

    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_37
    invoke-interface {v5, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/SimScheduler$Task;

    iget-wide v3, p0, Lmpovl/engine/SimScheduler;->now:J

    iget-wide v5, v1, Lmpovl/engine/SimScheduler$Task;->at:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lmpovl/engine/SimScheduler;->now:J

    iget-object v1, v1, Lmpovl/engine/SimScheduler$Task;->runnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    move v1, v2

    goto :goto_2

    :cond_4e
    return-void
.end method
