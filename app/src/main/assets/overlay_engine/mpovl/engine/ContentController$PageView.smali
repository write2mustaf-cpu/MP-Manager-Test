.class final Lmpovl/engine/ContentController$PageView;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PageView"
.end annotation


# instance fields
.field final cfg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final index:I

.field invalid:Z

.field final tab:Landroid/widget/Button;

.field final title:Ljava/lang/String;

.field final view:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/util/Map;Landroid/view/View;Landroid/widget/Button;ILjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/view/View;",
            "Landroid/widget/Button;",
            "I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/ContentController$PageView;->cfg:Ljava/util/Map;

    iput-object p2, p0, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    iput-object p3, p0, Lmpovl/engine/ContentController$PageView;->tab:Landroid/widget/Button;

    iput p4, p0, Lmpovl/engine/ContentController$PageView;->index:I

    iput-object p5, p0, Lmpovl/engine/ContentController$PageView;->title:Ljava/lang/String;

    return-void
.end method
