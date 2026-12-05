.class final Lmpovl/engine/ContentController$ProgressView;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ProgressView"
.end annotation


# instance fields
.field final bar:Landroid/widget/ProgressBar;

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

.field final max:I

.field final value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/util/Map;Landroid/widget/ProgressBar;ILandroid/widget/TextView;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/widget/ProgressBar;",
            "I",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/ContentController$ProgressView;->cfg:Ljava/util/Map;

    iput-object p2, p0, Lmpovl/engine/ContentController$ProgressView;->bar:Landroid/widget/ProgressBar;

    iput p3, p0, Lmpovl/engine/ContentController$ProgressView;->max:I

    iput-object p4, p0, Lmpovl/engine/ContentController$ProgressView;->value:Landroid/widget/TextView;

    return-void
.end method
