.class final Lmpovl/engine/SimScheduler$Task;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/SimScheduler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Task"
.end annotation


# instance fields
.field final at:J

.field final runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(JLjava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmpovl/engine/SimScheduler$Task;->at:J

    iput-object p3, p0, Lmpovl/engine/SimScheduler$Task;->runnable:Ljava/lang/Runnable;

    return-void
.end method
