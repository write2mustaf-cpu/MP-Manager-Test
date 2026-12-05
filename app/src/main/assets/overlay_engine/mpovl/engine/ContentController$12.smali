.class Lmpovl/engine/ContentController$12;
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

.field final synthetic val$input:Ljava/lang/String;

.field final synthetic val$type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;Lmpovl/engine/ContentController$Field;)V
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

    iput-object p2, p0, Lmpovl/engine/ContentController$12;->val$type:Ljava/lang/String;

    iput-object p3, p0, Lmpovl/engine/ContentController$12;->val$input:Ljava/lang/String;

    iput-object p4, p0, Lmpovl/engine/ContentController$12;->val$field:Lmpovl/engine/ContentController$Field;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$type:Ljava/lang/String;

    const-string v0, "date"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    iget-object p1, p0, Lmpovl/engine/ContentController$12;->val$input:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    goto :goto_1b

    :cond_13
    iget-object p1, p0, Lmpovl/engine/ContentController$12;->this$0:Lmpovl/engine/ContentController;

    iget-object v0, p0, Lmpovl/engine/ContentController$12;->val$field:Lmpovl/engine/ContentController$Field;

    # invokes: Lmpovl/engine/ContentController;->showTime(Lmpovl/engine/ContentController$Field;)V
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$300(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    goto :goto_22

    :cond_1b
    :goto_1b
    iget-object p1, p0, Lmpovl/engine/ContentController$12;->this$0:Lmpovl/engine/ContentController;

    iget-object v0, p0, Lmpovl/engine/ContentController$12;->val$field:Lmpovl/engine/ContentController$Field;

    # invokes: Lmpovl/engine/ContentController;->showDate(Lmpovl/engine/ContentController$Field;)V
    invoke-static {p1, v0}, Lmpovl/engine/ContentController;->access$200(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    :goto_22
    return-void
.end method
