.class public final Lmpovl/engine/HandlerScheduler;
.super Ljava/lang/Object;

# interfaces
.implements Lmpovl/engine/WorkflowScheduler;


# instance fields
.field private final handler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lmpovl/engine/HandlerScheduler;->handler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public now()J
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public postDelayed(Ljava/lang/Runnable;J)V
    .registers 7

    iget-object v0, p0, Lmpovl/engine/HandlerScheduler;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
