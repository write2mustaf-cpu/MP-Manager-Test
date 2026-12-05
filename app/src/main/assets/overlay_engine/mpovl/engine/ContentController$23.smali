.class Lmpovl/engine/ContentController$23;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$field:Lmpovl/engine/ContentController$Field;

.field final synthetic val$options:Ljava/util/List;

.field final synthetic val$selected:Ljava/util/Set;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/util/List;Ljava/util/Set;Lmpovl/engine/ContentController$Field;)V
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

    iput-object p1, p0, Lmpovl/engine/ContentController$23;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$23;->val$options:Ljava/util/List;

    iput-object p3, p0, Lmpovl/engine/ContentController$23;->val$selected:Ljava/util/Set;

    iput-object p4, p0, Lmpovl/engine/ContentController$23;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lmpovl/engine/ContentController$23;->val$options:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lmpovl/engine/ContentController$23;->val$selected:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    goto :goto_b

    :cond_20
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_2b

    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2b
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_2f
    iget-object p2, p0, Lmpovl/engine/ContentController$23;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lmpovl/engine/ContentController$23;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method
