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

.field edit:Landroid/widget/EditText;

.field error:Landroid/widget/TextView;

.field final id:Ljava/lang/String;

.field input:Landroid/view/View;

.field multiBox:Landroid/widget/LinearLayout;

.field radio:Landroid/widget/RadioGroup;

.field rangeValue:Landroid/widget/TextView;

.field readonly:Landroid/widget/TextView;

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
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    if-eqz v0, :cond_5a

    move v0, p2

    :goto_39
    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_5a

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_5a

    :cond_57
    add-int/lit8 v0, v0, 0x1

    goto :goto_39

    :cond_5a
    :goto_5a
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    if-eqz v0, :cond_82

    move v0, p2

    :goto_5f
    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v1}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_82

    iget-object v1, p0, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/RadioButton;

    if-eqz v2, :cond_7f

    move-object v2, v1

    check-cast v2, Landroid/widget/RadioButton;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_7f
    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    :cond_82
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_ae

    # invokes: Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;
    invoke-static {p1}, Lmpovl/engine/ContentController;->access$600(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    move v1, p2

    :goto_8b
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_ae

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/CheckBox;

    if-eqz v3, :cond_ab

    move-object v3, v2

    check-cast v3, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_ab
    add-int/lit8 v1, v1, 0x1

    goto :goto_8b

    :cond_ae
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    if-eqz v0, :cond_df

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

    :cond_df
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->rangeValue:Landroid/widget/TextView;

    if-eqz v0, :cond_e8

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->rangeValue:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e8
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->readonly:Landroid/widget/TextView;

    if-eqz v0, :cond_f1

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->readonly:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_f1
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->swatch:Landroid/view/View;

    if-eqz v0, :cond_ff

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->swatch:Landroid/view/View;

    const/4 v1, -0x1

    # invokes: Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I
    invoke-static {p1, v1}, Lmpovl/engine/ContentController;->access$700(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_ff
    .catchall {:try_start_e .. :try_end_ff} :catchall_103

    :cond_ff
    iput-boolean p2, p0, Lmpovl/engine/ContentController$Field;->updating:Z

    nop

    return-void

    :catchall_103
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

.method validate()Ljava/lang/String;
    .registers 14

    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "readOnly"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    return-object v1

    :cond_d
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const-string v3, ""

    if-nez v0, :cond_15

    move-object v0, v3

    goto :goto_1b

    :cond_15
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_1b
    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "required"

    invoke-static {v4, v5, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    iget-object v4, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "error"

    invoke-static {v4, v5, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v2, :cond_3c

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string v4, "Required"

    :cond_3b
    return-object v4

    :cond_3c
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_43

    return-object v1

    :cond_43
    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "input"

    iget-object v6, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    invoke-static {v2, v5, v6}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "number"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    const-string v5, "decimal"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "range"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v7, "stepper"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7d

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a0

    :cond_7d
    :try_start_7d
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
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_95} :catch_1dc

    cmpg-double v7, v5, v7

    if-ltz v7, :cond_1d3

    cmpl-double v5, v5, v9

    if-lez v5, :cond_9f

    goto/16 :goto_1d3

    :cond_9f
    nop

    :cond_a0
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

    if-lez v5, :cond_c5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v7, v5, :cond_c5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c4

    const-string v4, "Too short"

    :cond_c4
    return-object v4

    :cond_c5
    if-lez v6, :cond_d6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v6, :cond_d6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d5

    const-string v4, "Too long"

    :cond_d5
    return-object v4

    :cond_d6
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "pattern"

    invoke-static {v5, v6, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_f5

    :try_start_e4
    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_f3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_f2

    const-string v4, "Invalid format"
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_e4 .. :try_end_f2} :catch_f4

    :cond_f2
    return-object v4

    :cond_f3
    goto :goto_f5

    :catch_f4
    move-exception v5

    :cond_f5
    :goto_f5
    const-string v5, "email"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_112

    sget-object v5, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_112

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_111

    const-string v4, "Invalid email"

    :cond_111
    return-object v4

    :cond_112
    const-string v5, "url"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12f

    sget-object v5, Landroid/util/Patterns;->WEB_URL:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_12f

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12e

    const-string v4, "Invalid URL"

    :cond_12e
    return-object v4

    :cond_12f
    const-string v5, "phone"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_14c

    sget-object v5, Landroid/util/Patterns;->PHONE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_14c

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14b

    const-string v4, "Invalid phone"

    :cond_14b
    return-object v4

    :cond_14c
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "color"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15c

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16d

    :cond_15c
    const-string v5, "#([0-9a-fA-F]{3}|[0-9a-fA-F]{4}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_16d

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16c

    const-string v4, "Invalid color"

    :cond_16c
    return-object v4

    :cond_16d
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "date"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17d

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_18e

    :cond_17d
    const-string v5, "\\d{4}-\\d{2}-\\d{2}"

    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_18e

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18d

    const-string v4, "Use YYYY-MM-DD"

    :cond_18d
    return-object v4

    :cond_18e
    iget-object v5, p0, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v6, "time"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19e

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1af

    :cond_19e
    const-string v2, "\\d{2}:\\d{2}"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1af

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1ae

    const-string v4, "Use HH:MM"

    :cond_1ae
    return-object v4

    :cond_1af
    iget-object v0, p0, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v2, "validIf"

    invoke-static {v0, v2, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1d2

    iget-object v2, p0, Lmpovl/engine/ContentController$Field;->this$0:Lmpovl/engine/ContentController;

    # invokes: Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v2, v0}, Lmpovl/engine/ContentController;->access$800(Lmpovl/engine/ContentController;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d1

    const-string v4, "Invalid value"

    :cond_1d1
    return-object v4

    :cond_1d2
    return-object v1

    :cond_1d3
    :goto_1d3
    :try_start_1d3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1db

    const-string v4, "Out of range"
    :try_end_1db
    .catch Ljava/lang/Exception; {:try_start_1d3 .. :try_end_1db} :catch_1dc

    :cond_1db
    return-object v4

    :catch_1dc
    move-exception v0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1e5

    const-string v4, "Enter a number"

    :cond_1e5
    return-object v4
.end method
