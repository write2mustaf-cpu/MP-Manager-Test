.class Lmpovl/engine/ContentController$20;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->showMultiSearch(Lmpovl/engine/ContentController$Field;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$selected:Ljava/util/Set;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Landroid/content/Context;ILjava/util/List;Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$20;->this$0:Lmpovl/engine/ContentController;

    iput-object p5, p0, Lmpovl/engine/ContentController$20;->val$selected:Ljava/util/Set;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 4

    instance-of p3, p2, Landroid/widget/CheckBox;

    if-eqz p3, :cond_7

    check-cast p2, Landroid/widget/CheckBox;

    goto :goto_12

    :cond_7
    new-instance p2, Landroid/widget/CheckBox;

    iget-object p3, p0, Lmpovl/engine/ContentController$20;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->context:Landroid/content/Context;
    invoke-static {p3}, Lmpovl/engine/ContentController;->access$700(Lmpovl/engine/ContentController;)Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    :goto_12
    invoke-virtual {p0, p1}, Lmpovl/engine/ContentController$20;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object p3, p0, Lmpovl/engine/ContentController$20;->val$selected:Ljava/util/Set;

    invoke-interface {p3, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setClickable(Z)V

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setFocusable(Z)V

    return-object p2
.end method
