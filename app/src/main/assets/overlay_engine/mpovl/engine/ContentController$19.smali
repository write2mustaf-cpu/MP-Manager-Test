.class Lmpovl/engine/ContentController$19;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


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


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/util/Map;Lmpovl/engine/ContentController$Field;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$19;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$19;->val$cfg:Ljava/util/Map;

    iput-object p3, p0, Lmpovl/engine/ContentController$19;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    iget-object p1, p0, Lmpovl/engine/ContentController$19;->val$cfg:Ljava/util/Map;

    const-string v0, "step"

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-static {p1, v0, v1, v2}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    iget-object p1, p0, Lmpovl/engine/ContentController$19;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v2, p0, Lmpovl/engine/ContentController$19;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v2, v2, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const-wide/16 v3, 0x0

    invoke-static {v2, v3, v4}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v2

    sub-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, Lmpovl/engine/ContentController$19;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method
