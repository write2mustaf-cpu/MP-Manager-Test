.class Lmpovl/engine/ContentController$13;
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

    iput-object p1, p0, Lmpovl/engine/ContentController$13;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$13;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lmpovl/engine/ContentController$13;->this$0:Lmpovl/engine/ContentController;

    iget-object v0, p0, Lmpovl/engine/ContentController$13;->val$field:Lmpovl/engine/ContentController$Field;

    # invokes: Lmpovl/engine/ContentController;->showMultiSearch(Lmpovl/engine/ContentController$Field;)V
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$600(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    return-void
.end method
