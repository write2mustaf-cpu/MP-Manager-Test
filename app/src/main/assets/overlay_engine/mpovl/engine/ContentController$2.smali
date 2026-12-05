.class Lmpovl/engine/ContentController$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->addSection(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$chevron:Landroid/widget/TextView;

.field final synthetic val$content:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    iput-object p1, p0, Lmpovl/engine/ContentController$2;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$2;->val$content:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lmpovl/engine/ContentController$2;->val$chevron:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lmpovl/engine/ContentController$2;->val$content:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    move p1, v0

    :goto_c
    iget-object v1, p0, Lmpovl/engine/ContentController$2;->val$content:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const/16 v0, 0x8

    :goto_13
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lmpovl/engine/ContentController$2;->val$chevron:Landroid/widget/TextView;

    if-eqz p1, :cond_1d

    const-string p1, "\u25be"

    goto :goto_1f

    :cond_1d
    const-string p1, "\u25b8"

    :goto_1f
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
