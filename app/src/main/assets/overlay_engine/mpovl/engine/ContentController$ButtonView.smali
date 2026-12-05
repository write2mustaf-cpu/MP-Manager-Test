.class final Lmpovl/engine/ContentController$ButtonView;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ButtonView"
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

.field final view:Landroid/widget/Button;


# direct methods
.method constructor <init>(Ljava/util/Map;Landroid/widget/Button;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/widget/Button;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/ContentController$ButtonView;->cfg:Ljava/util/Map;

    iput-object p2, p0, Lmpovl/engine/ContentController$ButtonView;->view:Landroid/widget/Button;

    return-void
.end method
