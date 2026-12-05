.class Lmpovl/engine/ContentController$12;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

.field final synthetic val$cfg:Ljava/util/Map;

.field final synthetic val$field:Lmpovl/engine/ContentController$Field;

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/util/Map;Landroid/widget/TextView;Lmpovl/engine/ContentController$Field;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$12;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$12;->val$cfg:Ljava/util/Map;

    iput-object p3, p0, Lmpovl/engine/ContentController$12;->val$value:Landroid/widget/TextView;

    iput-object p4, p0, Lmpovl/engine/ContentController$12;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 10

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$cfg:Ljava/util/Map;

    const-string v0, "min"

    const-wide/16 v1, 0x0

    invoke-static {p1, v0, v1, v2}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$cfg:Ljava/util/Map;

    const-string v2, "step"

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, v2, v3, v4}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v2

    int-to-double p1, p2

    const-wide v4, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    mul-double/2addr p1, v2

    add-double/2addr v0, p1

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$value:Landroid/widget/TextView;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_42

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    :cond_42
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method
