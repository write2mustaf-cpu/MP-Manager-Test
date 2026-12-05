.class Lmpovl/engine/ContentController$10;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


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

    iput-object p1, p0, Lmpovl/engine/ContentController$10;->this$0:Lmpovl/engine/ContentController;

    iput-object p2, p0, Lmpovl/engine/ContentController$10;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .registers 4

    iget-object v0, p0, Lmpovl/engine/ContentController$10;->val$field:Lmpovl/engine/ContentController$Field;

    iget-boolean v0, v0, Lmpovl/engine/ContentController$Field;->updating:Z

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1, p2}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lmpovl/engine/ContentController$10;->val$field:Lmpovl/engine/ContentController$Field;

    if-nez p1, :cond_12

    const-string p1, ""

    goto :goto_16

    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    :goto_16
    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object p1, p0, Lmpovl/engine/ContentController$10;->this$0:Lmpovl/engine/ContentController;

    invoke-virtual {p1}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method
