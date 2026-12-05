.class Lmpovl/engine/ContentController$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->addTabs(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$index:I

.field final synthetic val$tabs:Ljava/util/List;

.field final synthetic val$views:Ljava/util/List;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/util/List;ILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$3;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$3;->val$views:Ljava/util/List;

    iput p3, p0, Lmpovl/engine/ContentController$3;->val$index:I

    iput-object p4, p0, Lmpovl/engine/ContentController$3;->val$tabs:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const/4 p1, 0x0

    move v0, p1

    :goto_2
    iget-object v1, p0, Lmpovl/engine/ContentController$3;->val$views:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_35

    iget-object v1, p0, Lmpovl/engine/ContentController$3;->val$views:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget v2, p0, Lmpovl/engine/ContentController$3;->val$index:I

    if-ne v0, v2, :cond_18

    move v2, p1

    goto :goto_1a

    :cond_18
    const/16 v2, 0x8

    :goto_1a
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lmpovl/engine/ContentController$3;->val$tabs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iget v2, p0, Lmpovl/engine/ContentController$3;->val$index:I

    if-ne v0, v2, :cond_2c

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_2f

    :cond_2c
    const v2, 0x3f1eb852    # 0.62f

    :goto_2f
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAlpha(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_35
    return-void
.end method
