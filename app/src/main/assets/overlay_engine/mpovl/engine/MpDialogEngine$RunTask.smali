.class final Lmpovl/engine/MpDialogEngine$RunTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/MpDialogEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RunTask"
.end annotation


# instance fields
.field private final button:Ljava/lang/String;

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
.method constructor <init>(Lmpovl/engine/WorkflowRunner;Ljava/util/Map;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/WorkflowRunner;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/MpDialogEngine$RunTask;->runner:Lmpovl/engine/WorkflowRunner;

    iput-object p2, p0, Lmpovl/engine/MpDialogEngine$RunTask;->workflow:Ljava/util/Map;

    iput-object p3, p0, Lmpovl/engine/MpDialogEngine$RunTask;->button:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lmpovl/engine/MpDialogEngine$RunTask;->runner:Lmpovl/engine/WorkflowRunner;

    iget-object v1, p0, Lmpovl/engine/MpDialogEngine$RunTask;->workflow:Ljava/util/Map;

    iget-object v2, p0, Lmpovl/engine/MpDialogEngine$RunTask;->button:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lmpovl/engine/WorkflowRunner;->run(Ljava/util/Map;Ljava/lang/String;)V

    return-void
.end method
