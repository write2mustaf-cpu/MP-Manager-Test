.class Lmpovl/engine/ContentController$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->buildPageNav()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$2;->this$0:Lmpovl/engine/ContentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lmpovl/engine/ContentController$2;->this$0:Lmpovl/engine/ContentController;

    const/4 v0, -0x1

    # invokes: Lmpovl/engine/ContentController;->movePage(I)V
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$100(Lmpovl/engine/ContentController;I)V

    return-void
.end method
