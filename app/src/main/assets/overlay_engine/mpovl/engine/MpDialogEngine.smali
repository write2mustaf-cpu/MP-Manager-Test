.class public final Lmpovl/engine/MpDialogEngine;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmpovl/engine/MpDialogEngine$RunTask;,
        Lmpovl/engine/MpDialogEngine$DismissTask;,
        Lmpovl/engine/MpDialogEngine$ClickTask;,
        Lmpovl/engine/MpDialogEngine$LongClickTask;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyStyle(Landroid/content/Context;Landroid/app/AlertDialog;Ljava/util/Map;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/app/AlertDialog;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-nez p2, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x2

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_5b

    const-string v4, "dim"

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    invoke-static {p2, v4, v5, v6}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v4

    cmpl-double v6, v4, v2

    if-ltz v6, :cond_26

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/view/Window;->setDimAmount(F)V

    :cond_26
    const-string v4, "gravity"

    const-wide/16 v5, -0x1

    invoke-static {p2, v4, v5, v6}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int v4, v4

    if-ltz v4, :cond_34

    invoke-virtual {v0, v4}, Landroid/view/Window;->setGravity(I)V

    :cond_34
    const-string v4, "widthDp"

    const-wide/16 v5, 0x0

    invoke-static {p2, v4, v5, v6}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v7

    long-to-int v4, v7

    const-string v7, "heightDp"

    invoke-static {p2, v7, v5, v6}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v5, v5

    if-gtz v4, :cond_48

    if-lez v5, :cond_5b

    :cond_48
    if-lez v4, :cond_4f

    invoke-static {p0, v4}, Lmpovl/engine/MpDialogEngine;->dp(Landroid/content/Context;I)I

    move-result v4

    goto :goto_50

    :cond_4f
    move v4, v1

    :goto_50
    if-lez v5, :cond_57

    invoke-static {p0, v5}, Lmpovl/engine/MpDialogEngine;->dp(Landroid/content/Context;I)I

    move-result v5

    goto :goto_58

    :cond_57
    move v5, v1

    :goto_58
    invoke-virtual {v0, v4, v5}, Landroid/view/Window;->setLayout(II)V

    :cond_5b
    const v0, 0x1020016

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v4, "titleGravity"

    const-string v5, "titleBold"

    const-string v6, "titleSize"

    invoke-static {v0, p2, v6, v4, v5}, Lmpovl/engine/MpDialogEngine;->styleText(Landroid/widget/TextView;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x102000b

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v4, "msgGravity"

    const-string v5, "msgBold"

    const-string v6, "msgSize"

    invoke-static {v0, p2, v6, v4, v5}, Lmpovl/engine/MpDialogEngine;->styleText(Landroid/widget/TextView;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "btnSize"

    invoke-static {p2, v0, v2, v3}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float v0, v2

    const-string v2, "btnAllCaps"

    const/4 v3, 0x0

    invoke-static {p2, v2, v3}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    const/4 v4, -0x1

    invoke-virtual {p1, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    invoke-static {v4, v0, v2}, Lmpovl/engine/MpDialogEngine;->styleButton(Landroid/widget/Button;FZ)V

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    invoke-static {v1, v0, v2}, Lmpovl/engine/MpDialogEngine;->styleButton(Landroid/widget/Button;FZ)V

    const/4 v1, -0x3

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    invoke-static {v1, v0, v2}, Lmpovl/engine/MpDialogEngine;->styleButton(Landroid/widget/Button;FZ)V

    const-string v0, "icon"

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_da

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_da

    :try_start_b3
    const-string v0, "base64,"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_c1

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    :cond_c1
    invoke-static {p2, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p2

    array-length v0, p2

    invoke-static {p2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_d8

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v0, p0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setIcon(Landroid/graphics/drawable/Drawable;)V
    :try_end_d8
    .catchall {:try_start_b3 .. :try_end_d8} :catchall_d9

    :cond_d8
    goto :goto_da

    :catchall_d9
    move-exception p0

    :cond_da
    :goto_da
    return-void
.end method

.method public static attach(Landroid/content/Context;Landroid/app/AlertDialog;Ljava/lang/String;)V
    .registers 12

    const-string v0, "shown"

    if-eqz p1, :cond_d7

    if-eqz p2, :cond_d7

    :try_start_6
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_d7

    :cond_e
    invoke-static {p2}, Lmpovl/engine/MpJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    if-nez p2, :cond_19

    return-void

    :cond_19
    const-string v1, "style"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lmpovl/engine/MpDialogEngine;->applyStyle(Landroid/content/Context;Landroid/app/AlertDialog;Ljava/util/Map;)V

    new-instance v1, Lmpovl/engine/AndroidHost;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/AndroidHost;-><init>(Landroid/content/Context;Landroid/app/AlertDialog;)V

    new-instance p0, Lmpovl/engine/HandlerScheduler;

    invoke-direct {p0}, Lmpovl/engine/HandlerScheduler;-><init>()V

    new-instance v3, Lmpovl/engine/WorkflowRunner;

    const-string v2, "vars"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-direct {v3, v1, p0, v2}, Lmpovl/engine/WorkflowRunner;-><init>(Lmpovl/engine/WorkflowHost;Lmpovl/engine/WorkflowScheduler;Ljava/util/Map;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-nez v1, :cond_47

    const/4 v1, 0x0

    goto :goto_4f

    :cond_47
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    :goto_4f
    invoke-static {v1}, Lmpovl/engine/ContentController;->forView(Landroid/view/View;)Lmpovl/engine/ContentController;

    move-result-object v4

    if-eqz v4, :cond_58

    invoke-virtual {v4, v3}, Lmpovl/engine/ContentController;->attach(Lmpovl/engine/WorkflowRunner;)V

    :cond_58
    const-string v1, "buttons"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_99

    const-string v5, "positive"

    const-string v2, "positive"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    const/4 v6, -0x1

    const/4 v8, 0x1

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lmpovl/engine/MpDialogEngine;->bind(Landroid/app/AlertDialog;Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/lang/String;ILjava/util/Map;Z)V

    const-string v5, "negative"

    const-string p1, "negative"

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    const/4 v6, -0x2

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lmpovl/engine/MpDialogEngine;->bind(Landroid/app/AlertDialog;Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/lang/String;ILjava/util/Map;Z)V

    const-string v5, "neutral"

    const-string p1, "neutral"

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    const/4 v6, -0x3

    const/4 v8, 0x0

    invoke-static/range {v2 .. v8}, Lmpovl/engine/MpDialogEngine;->bind(Landroid/app/AlertDialog;Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/lang/String;ILjava/util/Map;Z)V

    goto :goto_9a

    :cond_99
    move-object v2, p1

    :goto_9a
    const-string p1, "events"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_d4

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    if-eqz p2, :cond_c0

    new-instance v1, Lmpovl/engine/MpDialogEngine$RunTask;

    invoke-direct {v1, v3, p2, v0}, Lmpovl/engine/MpDialogEngine$RunTask;-><init>(Lmpovl/engine/WorkflowRunner;Ljava/util/Map;Ljava/lang/String;)V

    const-string v0, "delay"

    const-wide/16 v5, 0x0

    invoke-static {p2, v0, v5, v6}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    invoke-virtual {p0, v1, v5, v6}, Lmpovl/engine/HandlerScheduler;->postDelayed(Ljava/lang/Runnable;J)V

    :cond_c0
    const-string p0, "dismissed"

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    if-eqz p0, :cond_d4

    new-instance p1, Lmpovl/engine/MpDialogEngine$DismissTask;

    invoke-direct {p1, v3, v4, p0}, Lmpovl/engine/MpDialogEngine$DismissTask;-><init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/util/Map;)V

    invoke-virtual {v2, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    :try_end_d4
    .catchall {:try_start_6 .. :try_end_d4} :catchall_d5

    :cond_d4
    goto :goto_d6

    :catchall_d5
    move-exception v0

    :goto_d6
    return-void

    :cond_d7
    :goto_d7
    return-void
.end method

.method private static bind(Landroid/app/AlertDialog;Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/lang/String;ILjava/util/Map;Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/AlertDialog;",
            "Lmpovl/engine/WorkflowRunner;",
            "Lmpovl/engine/ContentController;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    if-nez p5, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    if-nez v6, :cond_a

    return-void

    :cond_a
    const-string v1, "text"

    const/4 v2, 0x0

    invoke-static {p5, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_16

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_16
    const-string v1, "workflow"

    invoke-interface {p5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_2f

    new-instance v0, Lmpovl/engine/MpDialogEngine$ClickTask;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lmpovl/engine/MpDialogEngine$ClickTask;-><init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/util/Map;Ljava/lang/String;Z)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3d

    :cond_2f
    if-eqz p6, :cond_3d

    if-eqz p2, :cond_3d

    nop

    nop

    new-instance v1, Lmpovl/engine/MpDialogEngine$1;

    invoke-direct {v1, p2, p0}, Lmpovl/engine/MpDialogEngine$1;-><init>(Lmpovl/engine/ContentController;Landroid/app/AlertDialog;)V

    invoke-virtual {v6, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3d
    :goto_3d
    const-string v0, "longPress"

    invoke-interface {p5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_55

    new-instance v0, Lmpovl/engine/MpDialogEngine$LongClickTask;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p6

    invoke-direct/range {v0 .. v5}, Lmpovl/engine/MpDialogEngine$LongClickTask;-><init>(Lmpovl/engine/WorkflowRunner;Lmpovl/engine/ContentController;Ljava/util/Map;Ljava/lang/String;Z)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_55
    return-void
.end method

.method public static content(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .registers 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    if-eqz p1, :cond_2f

    :try_start_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_2f

    :cond_c
    invoke-static {p1}, Lmpovl/engine/MpJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_17

    return-object v0

    :cond_17
    const-string v1, "content"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-nez p1, :cond_24

    return-object v0

    :cond_24
    invoke-static {p0, p1}, Lmpovl/engine/ContentController;->build(Landroid/content/Context;Ljava/util/Map;)Lmpovl/engine/ContentController;

    move-result-object p0

    invoke-virtual {p0}, Lmpovl/engine/ContentController;->getView()Landroid/view/View;

    move-result-object p0
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_2d

    return-object p0

    :catchall_2d
    move-exception p0

    return-object v0

    :cond_2f
    :goto_2f
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static styleButton(Landroid/widget/Button;FZ)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_b

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextSize(F)V

    :cond_b
    invoke-virtual {p0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    return-void
.end method

.method private static styleText(Landroid/widget/TextView;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p0, :cond_3

    return-void

    :cond_3
    const-wide/16 v0, 0x0

    invoke-static {p1, p2, v0, v1}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float p2, v0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_12

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_12
    const-wide/16 v0, -0x1

    invoke-static {p1, p3, v0, v1}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide p2

    long-to-int p2, p2

    if-ltz p2, :cond_1e

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setGravity(I)V

    :cond_1e
    const/4 p2, 0x0

    invoke-static {p1, p4, p2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-virtual {p0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_2d
    return-void
.end method
