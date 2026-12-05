.class Lmpovl/engine/ContentController$25;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->showMultiSearch(Lmpovl/engine/ContentController$Field;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$adapter:Landroid/widget/ArrayAdapter;

.field final synthetic val$options:Ljava/util/List;

.field final synthetic val$selected:Ljava/util/Set;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/util/Set;Ljava/util/List;Landroid/widget/ArrayAdapter;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$25;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$25;->val$selected:Ljava/util/Set;

    iput-object p3, p0, Lmpovl/engine/ContentController$25;->val$options:Ljava/util/List;

    iput-object p4, p0, Lmpovl/engine/ContentController$25;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lmpovl/engine/ContentController$25;->val$selected:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lmpovl/engine/ContentController$25;->val$selected:Ljava/util/Set;

    iget-object v0, p0, Lmpovl/engine/ContentController$25;->val$options:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Lmpovl/engine/ContentController$25;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method
