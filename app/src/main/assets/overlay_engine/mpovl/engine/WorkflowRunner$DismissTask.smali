.class final Lmpovl/engine/WorkflowRunner$DismissTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/WorkflowRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DismissTask"
.end annotation


# instance fields
.field private final host:Lmpovl/engine/WorkflowHost;


# direct methods
.method constructor <init>(Lmpovl/engine/WorkflowHost;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/WorkflowRunner$DismissTask;->host:Lmpovl/engine/WorkflowHost;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lmpovl/engine/WorkflowRunner$DismissTask;->host:Lmpovl/engine/WorkflowHost;

    invoke-interface {v0}, Lmpovl/engine/WorkflowHost;->dismiss()V

    return-void
.end method
