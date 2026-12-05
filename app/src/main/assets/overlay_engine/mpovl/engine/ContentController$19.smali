.class Lmpovl/engine/ContentController$19;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->showSearch(Lmpovl/engine/ContentController$Field;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lmpovl/engine/ContentController;

.field final synthetic val$adapter:Landroid/widget/ArrayAdapter;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$field:Lmpovl/engine/ContentController$Field;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Landroid/widget/ArrayAdapter;Lmpovl/engine/ContentController$Field;Landroid/app/AlertDialog;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$19;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$19;->val$adapter:Landroid/widget/ArrayAdapter;

    iput-object p3, p0, Lmpovl/engine/ContentController$19;->val$field:Lmpovl/engine/ContentController$Field;

    iput-object p4, p0, Lmpovl/engine/ContentController$19;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object p1, p0, Lmpovl/engine/ContentController$19;->val$adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_f

    iget-object p2, p0, Lmpovl/engine/ContentController$19;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {p2, p1}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;)V

    :cond_f
    iget-object p1, p0, Lmpovl/engine/ContentController$19;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    iget-object p1, p0, Lmpovl/engine/ContentController$19;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
