.class Lmpovl/engine/ContentController$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->buildRoot()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;I)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$1;->this$0:Lmpovl/engine/ContentController;

    iput p2, p0, Lmpovl/engine/ContentController$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lmpovl/engine/ContentController$1;->this$0:Lmpovl/engine/ContentController;

    iget v0, p0, Lmpovl/engine/ContentController$1;->val$index:I

    # invokes: Lmpovl/engine/ContentController;->selectPage(I)V
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$000(Lmpovl/engine/ContentController;I)V

    return-void
.end method
