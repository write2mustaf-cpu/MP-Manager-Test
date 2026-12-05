.class final Lmpovl/engine/ContentController$Field;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Field"
.end annotation


# instance fields
.field final cfg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field check:Landroid/widget/CheckBox;

.field clearButton:Landroid/widget/Button;

.field copyButton:Landroid/widget/Button;

.field counter:Landroid/widget/TextView;

.field edit:Landroid/widget/EditText;

.field error:Landroid/widget/TextView;

.field final id:Ljava/lang/String;

.field input:Landroid/view/View;

.field multiBox:Landroid/widget/LinearLayout;

.field multiSearchButton:Landroid/widget/Button;

.field radio:Landroid/widget/RadioGroup;

.field rangeValue:Landroid/widget/TextView;

.field readonly:Landroid/widget/TextView;

.field resetButton:Landroid/widget/Button;

.field searchButton:Landroid/widget/Button;

.field seek:Landroid/widget/SeekBar;

.field spinner:Landroid/widget/Spinner;

.field swatch:Landroid/view/View;

.field final synthetic this$0:Lmpovl/engine/ContentController;

.field touched:Z

.field final type:Ljava/lang/String;

.field updating:Z

.field value:Ljava/lang/String;

.field wrap:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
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
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, ""

    iput-object p1, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iput-object p2, p0, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iput-object p3, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    iput-object p4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method checkedCsv()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_7

    const-string v0, ""

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_d
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3d

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/CheckBox;

    if-eqz v3, :cond_3a

    move-object v3, v2

    check-cast v3, Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_33

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_33
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_3d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method initialValue()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "value"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "default"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_12
    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method setValue(Ljava/lang/Object;)V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    return-void
.end method

.method setValue(Ljava/lang/Object;Z)V
    .registers 12

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const/4 v0, 0x1

    if-eqz p2, :cond_b

    iput-boolean v0, p0, Lmpovl/engine/ContentController$Field;->touched:Z

    :cond_b
    iput-boolean v0, p0, Lmpovl/engine/ContentController$Field;->updating:Z

    const/4 p2, 0x0

    :try_start_e
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_27
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->check:Landroid/widget/CheckBox;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->check:Landroid/widget/CheckBox;

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_34
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_3d
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    if-eqz v0, :cond_58

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_54

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v2, "Select..."

    const-string v3, "\u0627\u062e\u062a\u0631..."

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2, v3}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_55

    :cond_54
    move-object v1, p1

    :goto_55
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_58
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    if-eqz v0, :cond_7e

    move v0, p2

    :goto_5d
    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_7e

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7b

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_7e

    :cond_7b
    add-int/lit8 v0, v0, 0x1

    goto :goto_5d

    :cond_7e
    :goto_7e
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    if-eqz v0, :cond_a6

    move v0, p2

    :goto_83
    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_a6

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/RadioButton;

    if-eqz v2, :cond_a3

    move-object v2, v1

    check-cast v2, Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_a3
    add-int/lit8 v0, v0, 0x1

    goto :goto_83

    :cond_a6
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d2

    # invokes: Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$1200(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move v1, p2

    :goto_af
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_d2

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/CheckBox;

    if-eqz v3, :cond_cf

    move-object v3, v2

    check-cast v3, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_cf
    add-int/lit8 v1, v1, 0x1

    goto :goto_af

    :cond_d2
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_103

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "min"

    const-wide/16 v2, 0x0

    invoke-static {v0, v1, v2, v3}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "step"

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5, v6, v7}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v4

    const-wide v6, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    iget-object v6, p0, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    invoke-static {p1, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v7

    sub-double/2addr v7, v0

    div-double/2addr v7, v4

    invoke-static {v2, v3, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {v6, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_103
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->rangeValue:Landroid/widget/TextView;

    if-eqz v0, :cond_10c

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->rangeValue:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_10c
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->readonly:Landroid/widget/TextView;

    if-eqz v0, :cond_115

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->readonly:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_115
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->swatch:Landroid/view/View;

    if-eqz v0, :cond_123

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->swatch:Landroid/view/View;

    const/4 v1, -0x1

    # invokes: Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I
    invoke-static {p1, v1}, Lmpovl/engine/ContentController;->access$1300(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_123
    invoke-virtual {p0}, Lmpovl/engine/ContentController$Field;->updateCounter()V
    :try_end_126
    .catchall {:try_start_e .. :try_end_126} :catchall_12a

    iput-boolean p2, p0, Lmpovl/engine/ContentController$Field;->updating:Z

    nop

    return-void

    :catchall_12a
    move-exception p1

    iput-boolean p2, p0, Lmpovl/engine/ContentController$Field;->updating:Z

    throw p1
.end method

.method showError(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    nop

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    if-nez p1, :cond_10

    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_19

    :cond_10
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_19
    return-void
.end method

.method updateCounter()V
    .registers 6

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->counter:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    if-nez v0, :cond_b

    const/4 v0, 0x0

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_11
    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v2, "maxLength"

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    long-to-int v1, v1

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->counter:Landroid/widget/TextView;

    if-lez v1, :cond_38

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3c

    :cond_38
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_3c
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method validate()Ljava/lang/String;
    .registers 14

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "readOnly"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    const-string v3, ""

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v4, "compute"

    invoke-static {v0, v4, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1d

    return-object v1

    :cond_1d
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    if-nez v0, :cond_23

    move-object v0, v3

    goto :goto_29

    :cond_23
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_29
    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "required"

    invoke-static {v4, v5, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "requiredIf"

    invoke-static {v4, v5, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_4c

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    # invokes: Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v5, v4}, Lmpovl/engine/ContentController;->access$1400(Lmpovl/engine/ContentController;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    const/4 v2, 0x1

    :cond_4c
    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "error"

    invoke-static {v4, v5, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v2, :cond_6d

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Required"

    const-string v2, "\u0645\u0637\u0644\u0648\u0628"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_6c
    return-object v4

    :cond_6d
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_74

    return-object v1

    :cond_74
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "input"

    iget-object v6, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    invoke-static {v2, v5, v6}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "number"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    const-string v5, "decimal"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "range"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v7, "stepper"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ae

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d1

    :cond_ae
    :try_start_ae
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    iget-object v7, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v8, "min"

    const-wide/high16 v9, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    invoke-static {v7, v8, v9, v10}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v7

    iget-object v9, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v10, "max"

    const-wide/high16 v11, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    invoke-static {v9, v10, v11, v12}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v9
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_c6} :catch_331

    cmpg-double v7, v5, v7

    if-ltz v7, :cond_31f

    cmpl-double v5, v5, v9

    if-lez v5, :cond_d0

    goto/16 :goto_31f

    :cond_d0
    nop

    :cond_d1
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "minLength"

    const-wide/16 v7, 0x0

    invoke-static {v5, v6, v7, v8}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v5, v5

    iget-object v6, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v9, "maxLength"

    invoke-static {v6, v9, v7, v8}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v6

    long-to-int v6, v6

    if-lez v5, :cond_100

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v7, v5, :cond_100

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_fe

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Too short"

    const-string v2, "\u0642\u0635\u064a\u0631 \u062c\u062f\u0627\u064b"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_ff

    :cond_fe
    nop

    :goto_ff
    return-object v4

    :cond_100
    if-lez v6, :cond_11b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v6, :cond_11b

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_119

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Too long"

    const-string v2, "\u0637\u0648\u064a\u0644 \u062c\u062f\u0627\u064b"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_11a

    :cond_119
    nop

    :goto_11a
    return-object v4

    :cond_11b
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "pattern"

    invoke-static {v5, v6, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_143

    :try_start_129
    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_141

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_13f

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v6, "Invalid format"

    const-string v7, "\u062a\u0646\u0633\u064a\u0642 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v5, v6, v7}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_13f
    .catch Ljava/lang/Exception; {:try_start_129 .. :try_end_13f} :catch_142

    :cond_13f
    nop

    return-object v4

    :cond_141
    goto :goto_143

    :catch_142
    move-exception v5

    :cond_143
    :goto_143
    const-string v5, "email"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16a

    sget-object v5, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_16a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_168

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Invalid email"

    const-string v2, "\u0628\u0631\u064a\u062f \u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_169

    :cond_168
    nop

    :goto_169
    return-object v4

    :cond_16a
    const-string v5, "url"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_191

    sget-object v5, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_191

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18f

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Invalid URL"

    const-string v2, "\u0631\u0627\u0628\u0637 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_190

    :cond_18f
    nop

    :goto_190
    return-object v4

    :cond_191
    const-string v5, "phone"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b8

    sget-object v5, Landroid/util/Patterns;->PHONE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_1b8

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b6

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Invalid phone"

    const-string v2, "\u0631\u0642\u0645 \u0647\u0627\u062a\u0641 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1b7

    :cond_1b6
    nop

    :goto_1b7
    return-object v4

    :cond_1b8
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "color"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1c8

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1e3

    :cond_1c8
    const-string v5, "#([0-9a-fA-F]{3}|[0-9a-fA-F]{4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1e3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e1

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Invalid color"

    const-string v2, "\u0644\u0648\u0646 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1e2

    :cond_1e1
    nop

    :goto_1e2
    return-object v4

    :cond_1e3
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "date"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f3

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_20e

    :cond_1f3
    const-string v5, "\\d{4}-\\d{2}-\\d{2}"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_20e

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20c

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Use YYYY-MM-DD"

    const-string v2, "\u0627\u0633\u062a\u062e\u062f\u0645 YYYY-MM-DD"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_20d

    :cond_20c
    nop

    :goto_20d
    return-object v4

    :cond_20e
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_21c

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26a

    :cond_21c
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "minDate"

    invoke-static {v5, v6, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v7, "maxDate"

    invoke-static {v6, v7, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_24b

    invoke-virtual {v0, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_24b

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_249

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Date is before minimum"

    const-string v2, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e \u0642\u0628\u0644 \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u062f\u0646\u0649"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_24a

    :cond_249
    nop

    :goto_24a
    return-object v4

    :cond_24b
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_26a

    invoke-virtual {v0, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_26a

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_268

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Date is after maximum"

    const-string v2, "\u0627\u0644\u062a\u0627\u0631\u064a\u062e \u0628\u0639\u062f \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_269

    :cond_268
    nop

    :goto_269
    return-object v4

    :cond_26a
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "time"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_27a

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_295

    :cond_27a
    const-string v5, "\\d{2}:\\d{2}"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_295

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_293

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Use HH:MM"

    const-string v2, "\u0627\u0633\u062a\u062e\u062f\u0645 HH:MM"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_294

    :cond_293
    nop

    :goto_294
    return-object v4

    :cond_295
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2a3

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f1

    :cond_2a3
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "minTime"

    invoke-static {v2, v5, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "maxTime"

    invoke-static {v5, v6, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2d2

    invoke-virtual {v0, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_2d2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d0

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Time is before minimum"

    const-string v2, "\u0627\u0644\u0648\u0642\u062a \u0642\u0628\u0644 \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u062f\u0646\u0649"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2d1

    :cond_2d0
    nop

    :goto_2d1
    return-object v4

    :cond_2d2
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2f1

    invoke-virtual {v0, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2f1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2ef

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Time is after maximum"

    const-string v2, "\u0627\u0644\u0648\u0642\u062a \u0628\u0639\u062f \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2f0

    :cond_2ef
    nop

    :goto_2f0
    return-object v4

    :cond_2f1
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v2, "validIf"

    invoke-static {v0, v2, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_31e

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    # invokes: Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v2, v0}, Lmpovl/engine/ContentController;->access$1400(Lmpovl/engine/ContentController;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31e

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31c

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Invalid value"

    const-string v2, "\u0642\u064a\u0645\u0629 \u063a\u064a\u0631 \u0635\u0627\u0644\u062d\u0629"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_31d

    :cond_31c
    nop

    :goto_31d
    return-object v4

    :cond_31e
    return-object v1

    :cond_31f
    :goto_31f
    :try_start_31f
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32f

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Out of range"

    const-string v2, "\u062e\u0627\u0631\u062c \u0627\u0644\u0646\u0637\u0627\u0642"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_32f
    .catch Ljava/lang/Exception; {:try_start_31f .. :try_end_32f} :catch_331

    :cond_32f
    nop

    return-object v4

    :catch_331
    move-exception v0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_343

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    const-string v1, "Enter a number"

    const-string v2, "\u0623\u062f\u062e\u0644 \u0631\u0642\u0645\u0627\u064b"

    # invokes: Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentController;->access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_344

    :cond_343
    nop

    :goto_344
    return-object v4
.end method
