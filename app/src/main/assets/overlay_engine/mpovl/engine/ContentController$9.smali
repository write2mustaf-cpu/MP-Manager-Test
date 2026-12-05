.class Lmpovl/engine/ContentController$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lmpovl/engine/ContentController;->addFieldInput(Lmpovl/engine/ContentController$Field;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$9;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$9;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lmpovl/engine/ContentController$9;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->context:Landroid/content/Context;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$300(Lmpovl/engine/ContentController;)Landroid/content/Context;

    move-result-object p1

    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-nez p1, :cond_11

    return-void

    :cond_11
    iget-object v0, p0, Lmpovl/engine/ContentController$9;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v0, v0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    iget-object v1, p0, Lmpovl/engine/ContentController$9;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v1, v1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    const-string v2, "label"

    invoke-static {v0, v2, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lmpovl/engine/ContentController$9;->val$field:Lmpovl/engine/ContentController$Field;

    iget-object v1, v1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    iget-object p1, p0, Lmpovl/engine/ContentController$9;->this$0:Lmpovl/engine/ContentController;

    # getter for: Lmpovl/engine/ContentController;->context:Landroid/content/Context;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$300(Lmpovl/engine/ContentController;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lmpovl/engine/ContentController$9;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Copied"

    const-string v2, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
