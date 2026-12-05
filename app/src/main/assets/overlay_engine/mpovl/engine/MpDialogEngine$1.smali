.class Lmpovl/engine/MpDialogEngine$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/MpDialogEngine;->bind(Landroid/app/AlertDialog;Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/lang/String;ILjava/util/Map;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lmpovl/engine/ContentController;

.field final synthetic val$target:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Landroid/app/AlertDialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/MpDialogEngine$1;->val$controller:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/MpDialogEngine$1;->val$target:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$1;->val$controller:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->validate()Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    :cond_9
    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$1;->val$controller:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->syncVars()V

    iget-object p1, p0, Lmpovl/engine/MpDialogEngine$1;->val$target:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
