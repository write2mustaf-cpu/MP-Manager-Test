.class Lmpovl/engine/ContentController$11;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->createInput(Lmpovl/engine/ContentController$Field;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$field:Lmpovl/engine/ContentController$Field;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$11;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$11;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object p2, p0, Lmpovl/engine/ContentController$11;->val$field:Lmpovl/engine/ContentController$Field;

    iget-boolean p2, p2, Lmpovl/engine/ContentController$Field;->updating:Z

    if-eqz p2, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lmpovl/engine/ContentController$11;->val$field:Lmpovl/engine/ContentController$Field;

    if-nez p1, :cond_11

    const-string p1, ""

    :cond_11
    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lmpovl/engine/ContentController$11;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
