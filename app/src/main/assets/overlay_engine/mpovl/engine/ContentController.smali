.class public final Lmpovl/engine/ContentController;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmpovl/engine/ContentController$Field;,
        Lmpovl/engine/ContentController$PageView;,
        Lmpovl/engine/ContentController$Element;,
        Lmpovl/engine/ContentController$SummaryView;,
        Lmpovl/engine/ContentController$ProgressView;,
        Lmpovl/engine/ContentController$ResultView;,
        Lmpovl/engine/ContentController$ButtonView;,
        Lmpovl/engine/ContentController$SimpleWatcher;,
        Lmpovl/engine/ContentController$MaskWatcher;
    }
.end annotation


# static fields
.field private static final CONTROLLERS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lmpovl/engine/ContentController;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_DEPTH:I = 0xe

.field private static final MAX_ELEMENTS:I = 0x1f4

.field public static final ROOT_TAG:Ljava/lang/String; = "mp.content.root"


# instance fields
.field private activePage:I

.field private final buttons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$ButtonView;",
            ">;"
        }
    .end annotation
.end field

.field private final components:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private final config:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private elementCount:I

.field private final elements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$Element;",
            ">;"
        }
    .end annotation
.end field

.field private final fields:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lmpovl/engine/ContentController$Field;",
            ">;"
        }
    .end annotation
.end field

.field private generatedIds:I

.field private nextPage:Landroid/widget/Button;

.field private pageNav:Landroid/widget/LinearLayout;

.field private pageStatus:Landroid/widget/TextView;

.field private final pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$PageView;",
            ">;"
        }
    .end annotation
.end field

.field private prevPage:Landroid/widget/Button;

.field private final progresses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$ProgressView;",
            ">;"
        }
    .end annotation
.end field

.field private refreshing:Z

.field private final results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$ResultView;",
            ">;"
        }
    .end annotation
.end field

.field private root:Landroid/view/View;

.field private runner:Lmpovl/engine/WorkflowRunner;

.field private final summaries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmpovl/engine/ContentController$SummaryView;",
            ">;"
        }
    .end annotation
.end field

.field private final values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lmpovl/engine/ContentController;->CONTROLLERS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->elements:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->results:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->progresses:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->buttons:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->summaries:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lmpovl/engine/ContentController;->components:Ljava/util/Map;

    iput-object p1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    if-nez p2, :cond_4b

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_4b
    iput-object p2, p0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    iget-object p1, p0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    const-string p2, "vars"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_60

    iget-object p2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_60
    iget-object p1, p0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    const-string p2, "components"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_98

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_76
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_98

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_97

    iget-object v1, p0, Lmpovl/engine/ContentController;->components:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_97
    goto :goto_76

    :cond_98
    return-void
.end method

.method static synthetic access$000(Lmpovl/engine/ContentController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->selectPage(I)V

    return-void
.end method

.method static synthetic access$100(Lmpovl/engine/ContentController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->movePage(I)V

    return-void
.end method

.method static synthetic access$1000(Lmpovl/engine/ContentController;)Z
    .registers 1

    iget-boolean p0, p0, Lmpovl/engine/ContentController;->refreshing:Z

    return p0
.end method

.method static synthetic access$1100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lmpovl/engine/ContentController;->applyMask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    invoke-static {p0}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ljava/lang/String;I)I
    .registers 2

    invoke-static {p0, p1}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lmpovl/engine/ContentController;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lmpovl/engine/ContentController;)Lmpovl/engine/WorkflowRunner;
    .registers 1

    iget-object p0, p0, Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;

    return-object p0
.end method

.method static synthetic access$300(Lmpovl/engine/ContentController;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->showSearch(Lmpovl/engine/ContentController$Field;)V

    return-void
.end method

.method static synthetic access$600(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->showMultiSearch(Lmpovl/engine/ContentController$Field;)V

    return-void
.end method

.method static synthetic access$700(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->setAllMulti(Lmpovl/engine/ContentController$Field;Z)V

    return-void
.end method

.method static synthetic access$800(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->showDate(Lmpovl/engine/ContentController$Field;)V

    return-void
.end method

.method static synthetic access$900(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V
    .registers 2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->showTime(Lmpovl/engine/ContentController$Field;)V

    return-void
.end method

.method private addButton(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    const-string v2, "label"

    const-string v3, "Button"

    invoke-static {p2, v2, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "text"

    invoke-static {p2, v3, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/16 v2, 0x2c

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->styleButton(Landroid/widget/Button;Ljava/util/Map;)V

    const-string v2, "workflow"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "button"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lmpovl/engine/ContentController;->generatedIds:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lmpovl/engine/ContentController;->generatedIds:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-static {p2, v4, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "resetAll"

    invoke-static {p2, v4, v1}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    new-instance v4, Lmpovl/engine/ContentController$6;

    invoke-direct {v4, p0, v1, v2, v3}, Lmpovl/engine/ContentController$6;-><init>(Lmpovl/engine/ContentController;ZLjava/util/Map;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lmpovl/engine/ContentController;->buttons:Ljava/util/List;

    new-instance v1, Lmpovl/engine/ContentController$ButtonView;

    invoke-direct {v1, p2, v0}, Lmpovl/engine/ContentController$ButtonView;-><init>(Ljava/util/Map;Landroid/widget/Button;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private addCounter(Lmpovl/engine/ContentController$Field;)V
    .registers 5

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "counter"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x888889

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->counter:Landroid/widget/TextView;

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1}, Lmpovl/engine/ContentController$Field;->updateCounter()V

    return-void
.end method

.method private addElement(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I)",
            "Landroid/view/View;"
        }
    .end annotation

    const-string v0, "type"

    const-string v1, "text"

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "component"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "elements"

    const-string v4, ""

    const/4 v5, 0x1

    if-eqz v2, :cond_57

    const-string v0, "ref"

    invoke-static {p2, v0, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lmpovl/engine/ContentController;->components:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_40

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Missing component: "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, p2}, Lmpovl/engine/ContentController;->textView(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2

    :cond_40
    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    add-int/2addr p3, v5

    invoke-direct {p0, v0, p1, p3}, Lmpovl/engine/ContentController;->buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    return-object v0

    :cond_57
    const-string v2, "field"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "select"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "switch"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "range"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "stepper"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "radio"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "multiselect"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "date"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "time"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c6

    const-string v2, "color"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c6

    const-string v6, "file"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c6

    const-string v6, "masked"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c6

    const-string v6, "readonly"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c1

    goto/16 :goto_1c6

    :cond_c1
    const-string v6, "image"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ce

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addImage(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_ce
    const-string v6, "card"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_100

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V

    const-string v1, "title"

    invoke-static {p2, v1, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_f0

    invoke-direct {p0, v1, p2}, Lmpovl/engine/ContentController;->sectionTitle(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_f0
    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    add-int/2addr p3, v5

    invoke-direct {p0, v0, p2, p3}, Lmpovl/engine/ContentController;->buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0

    :cond_100
    const-string v3, "section"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10d

    invoke-direct {p0, p1, p2, p3}, Lmpovl/engine/ContentController;->addSection(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_10d
    const-string v3, "tabs"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11a

    invoke-direct {p0, p1, p2, p3}, Lmpovl/engine/ContentController;->addTabs(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_11a
    const-string p3, "table"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_127

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addTable(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_127
    const-string p3, "summary"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_134

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addSummary(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_134
    const-string p3, "progress"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_141

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addProgress(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_141
    const-string p3, "result"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_14e

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addResult(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_14e
    const-string p3, "button"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_15b

    invoke-direct {p0, p1, p2}, Lmpovl/engine/ContentController;->addButton(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_15b
    const-string p3, "spacer"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v3, -0x1

    if-eqz p3, :cond_185

    new-instance p3, Landroid/view/View;

    iget-object v0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v0, "height"

    const-wide/16 v1, 0xc

    invoke-static {p2, v0, v1, v2}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    long-to-int p2, v0

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p2

    invoke-direct {v0, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p3

    :cond_185
    const-string p3, "divider"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1b4

    new-instance p3, Landroid/view/View;

    iget-object v0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v0, "#22000000"

    invoke-static {p2, v2, v0}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/high16 v0, 0x22000000

    invoke-static {p2, v0}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p3, p2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-direct {p2, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p3

    :cond_1b4
    const-string p3, "label"

    invoke-static {p2, p3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, v1, p3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, p2}, Lmpovl/engine/ContentController;->textView(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2

    :cond_1c6
    :goto_1c6
    invoke-direct {p0, p1, p2, v0}, Lmpovl/engine/ContentController;->addField(Landroid/widget/LinearLayout;Ljava/util/Map;Ljava/lang/String;)Lmpovl/engine/ContentController$Field;

    move-result-object p1

    iget-object p1, p1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    return-object p1
.end method

.method private addField(Landroid/widget/LinearLayout;Ljava/util/Map;Ljava/lang/String;)Lmpovl/engine/ContentController$Field;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lmpovl/engine/ContentController$Field;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "field"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lmpovl/engine/ContentController;->generatedIds:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentController;->generatedIds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    invoke-static {p2, v1, v0}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1f
    iget-object v1, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lmpovl/engine/ContentController;->generatedIds:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentController;->generatedIds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_45
    new-instance v1, Lmpovl/engine/ContentController$Field;

    invoke-direct {v1, p0, v0, p3, p2}, Lmpovl/engine/ContentController$Field;-><init>(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object p3

    iput-object p3, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    iget-object p3, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p3, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string p3, "label"

    const-string v2, ""

    invoke-static {p2, p3, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_88

    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextSize(F)V

    const p3, -0xaaaaab

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p3, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_88
    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->createInput(Lmpovl/engine/ContentController$Field;)Landroid/view/View;

    move-result-object p3

    iput-object p3, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    iget-object p3, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    if-eqz p3, :cond_95

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->addFieldInput(Lmpovl/engine/ContentController$Field;)V

    :cond_95
    const-string p3, "description"

    invoke-static {p2, p3, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v2, "helper"

    invoke-static {p2, v2, p3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    const/high16 v2, 0x41300000    # 11.0f

    if-lez p3, :cond_c1

    new-instance p3, Landroid/widget/TextView;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p3, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x888889

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_c1
    new-instance p2, Landroid/widget/TextView;

    iget-object p3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, v1, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    const p3, -0x4cd9e2

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    iget-object p3, v1, Lmpovl/engine/ContentController$Field;->error:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p2, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Lmpovl/engine/ContentController$Field;->initialValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v4}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    return-object v1
.end method

.method private addFieldInput(Lmpovl/engine/ContentController$Field;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v3, "prefix"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "suffix"

    invoke-static {v3, v5, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v5, "clearable"

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_29

    iget-object v4, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    instance-of v4, v4, Landroid/widget/EditText;

    if-eqz v4, :cond_29

    const/4 v4, 0x1

    goto :goto_2a

    :cond_29
    move v4, v6

    :goto_2a
    iget-object v5, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v7, "resetable"

    invoke-static {v5, v7, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v5

    iget-object v7, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v8, "copyable"

    invoke-static {v7, v8, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, -0x1

    const/4 v10, -0x2

    if-nez v8, :cond_5e

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_5e

    if-nez v4, :cond_5e

    if-nez v5, :cond_5e

    if-nez v7, :cond_5e

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct/range {p0 .. p1}, Lmpovl/engine/ContentController;->addCounter(Lmpovl/engine/ContentController$Field;)V

    return-void

    :cond_5e
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v8, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x6

    const v13, -0x99999a

    const/high16 v14, 0x41500000    # 13.0f

    if-lez v11, :cond_93

    new-instance v11, Landroid/widget/TextView;

    iget-object v15, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v11, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {v0, v12}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    invoke-virtual {v11, v6, v6, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_93
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v11, v6, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41900000    # 18.0f

    const/16 v11, 0x8

    if-eqz v4, :cond_df

    new-instance v4, Landroid/widget/Button;

    iget-object v15, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v15}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v15, "\u00d7"

    invoke-virtual {v4, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v15

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v9

    invoke-virtual {v4, v15, v6, v9, v6}, Landroid/widget/Button;->setPadding(IIII)V

    const-string v9, "Clear"

    const-string v15, "\u0645\u0633\u062d"

    invoke-direct {v0, v9, v15}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v9, Lmpovl/engine/ContentController$7;

    invoke-direct {v9, v0, v1}, Lmpovl/engine/ContentController$7;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v4, v1, Lmpovl/engine/ContentController$Field;->clearButton:Landroid/widget/Button;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_df
    if-eqz v5, :cond_11b

    new-instance v4, Landroid/widget/Button;

    iget-object v5, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "\u21ba"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v5

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v9

    invoke-virtual {v4, v5, v6, v9, v6}, Landroid/widget/Button;->setPadding(IIII)V

    const-string v5, "Reset"

    const-string v9, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0639\u064a\u064a\u0646"

    invoke-direct {v0, v5, v9}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Lmpovl/engine/ContentController$8;

    invoke-direct {v5, v0, v1}, Lmpovl/engine/ContentController$8;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v4, v1, Lmpovl/engine/ContentController$Field;->resetButton:Landroid/widget/Button;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11b
    if-eqz v7, :cond_157

    new-instance v4, Landroid/widget/Button;

    iget-object v5, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v5, "\u29c9"

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v5

    invoke-virtual {v4, v2, v6, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    const-string v2, "Copy"

    const-string v5, "\u0646\u0633\u062e"

    invoke-direct {v0, v2, v5}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v2, Lmpovl/engine/ContentController$9;

    invoke-direct {v2, v0, v1}, Lmpovl/engine/ContentController$9;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v4, v1, Lmpovl/engine/ContentController$Field;->copyButton:Landroid/widget/Button;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_157
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_177

    new-instance v2, Landroid/widget/TextView;

    iget-object v4, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {v0, v12}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_177
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct/range {p0 .. p1}, Lmpovl/engine/ContentController;->addCounter(Lmpovl/engine/ContentController$Field;)V

    return-void
.end method

.method private addImage(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const-string v1, "image"

    const-string v2, ""

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "src"

    invoke-static {p2, v2, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_79

    nop

    :try_start_20
    const-string v2, "content://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_52

    const-string v2, "file://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_52

    const-string v2, "android.resource://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_52

    :cond_39
    const-string v2, "base64,"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_47

    add-int/lit8 v2, v2, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_47
    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    array-length v3, v1

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_72

    :cond_52
    :goto_52
    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_60
    .catchall {:try_start_20 .. :try_end_60} :catchall_78

    if-eqz v1, :cond_70

    :try_start_62
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_66
    .catchall {:try_start_62 .. :try_end_66} :catchall_6b

    :try_start_66
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    move-object v1, v2

    goto :goto_71

    :catchall_6b
    move-exception v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw v2

    :cond_70
    const/4 v1, 0x0

    :goto_71
    nop

    :goto_72
    if-eqz v1, :cond_77

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_77
    .catchall {:try_start_66 .. :try_end_77} :catchall_78

    :cond_77
    goto :goto_79

    :catchall_78
    move-exception v1

    :cond_79
    :goto_79
    const-string v1, "scale"

    const-string v2, "fit"

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fill"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    goto :goto_99

    :cond_8c
    const-string v2, "center"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_99

    :cond_97
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_99
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const-string v1, "height"

    const-wide/16 v2, 0x0

    invoke-static {p2, v1, v2, v3}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    long-to-int p2, v1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    if-lez p2, :cond_ae

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p2

    goto :goto_af

    :cond_ae
    const/4 p2, -0x2

    :goto_af
    const/4 v2, -0x1

    invoke-direct {v1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private addProgress(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v3, "label"

    const-string v4, ""

    invoke-static {p2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v5, -0xaaaaab

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const v3, 0x800005

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v3, "showValue"

    const/4 v5, 0x1

    invoke-static {p2, v3, v5}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4f

    move v3, v2

    goto :goto_51

    :cond_4f
    const/16 v3, 0x8

    :goto_51
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v3, v2, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/ProgressBar;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    const/4 v4, 0x0

    const v5, 0x1010078

    invoke-direct {v1, v3, v4, v5}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v3, "max"

    const-wide/16 v4, 0x64

    invoke-static {p2, v3, v4, v5}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    const-string v4, "indeterminate"

    invoke-static {p2, v4, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lmpovl/engine/ContentController;->progresses:Ljava/util/List;

    new-instance v2, Lmpovl/engine/ContentController$ProgressView;

    invoke-direct {v2, p2, v1, v3, v6}, Lmpovl/engine/ContentController$ProgressView;-><init>(Ljava/util/Map;Landroid/widget/ProgressBar;ILandroid/widget/TextView;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private addResult(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "label"

    const-string v2, ""

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2a

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x99999a

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2a
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0xddddde

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lmpovl/engine/ContentController;->results:Ljava/util/List;

    new-instance v2, Lmpovl/engine/ContentController$ResultView;

    invoke-direct {v2, p2, v1}, Lmpovl/engine/ContentController$ResultView;-><init>(Ljava/util/Map;Landroid/widget/TextView;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private addSection(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I)",
            "Landroid/view/View;"
        }
    .end annotation

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x2c

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const-string v3, "title"

    const-string v4, ""

    invoke-static {p2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p2}, Lmpovl/engine/ContentController;->sectionTitle(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "expanded"

    const/4 v5, 0x1

    invoke-static {p2, v4, v5}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4a

    const-string v6, "\u25be"

    goto :goto_4c

    :cond_4a
    const-string v6, "\u25b8"

    :goto_4c
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v7

    const/4 v8, 0x4

    invoke-direct {p0, v8}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v8

    invoke-virtual {v3, v7, v2, v8, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    const/4 v8, 0x6

    invoke-direct {p0, v8}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v8

    invoke-virtual {v7, v2, v8, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p2, v4, v5}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_78

    goto :goto_79

    :cond_78
    move v2, v6

    :goto_79
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v2, Lmpovl/engine/ContentController$4;

    invoke-direct {v2, p0, v7, v3}, Lmpovl/engine/ContentController$4;-><init>(Lmpovl/engine/ContentController;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "elements"

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    add-int/2addr p3, v5

    invoke-direct {p0, v7, p2, p3}, Lmpovl/engine/ContentController;->buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private addSummary(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V

    const-string v1, "title"

    const-string v2, ""

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c

    invoke-direct {p0, v1, p2}, Lmpovl/engine/ContentController;->sectionTitle(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1c
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0xcccccd

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lmpovl/engine/ContentController;->summaries:Ljava/util/List;

    new-instance v2, Lmpovl/engine/ContentController$SummaryView;

    invoke-direct {v2, p2, v1}, Lmpovl/engine/ContentController$SummaryView;-><init>(Ljava/util/Map;Landroid/widget/TextView;)V

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private addTable(Landroid/widget/LinearLayout;Ljava/util/Map;)Landroid/view/View;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    new-instance v0, Landroid/widget/TableLayout;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TableLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TableLayout;->setStretchAllColumns(Z)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, p2, v1}, Lmpovl/engine/ContentController;->populateTable(Landroid/widget/TableLayout;Ljava/util/Map;Ljava/util/List;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private addTabs(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I)",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct {v0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lmpovl/engine/ContentController;->applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V

    const-string v3, "tabs"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_1c

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_1c
    new-instance v4, Landroid/widget/HorizontalScrollView;

    iget-object v5, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v4, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const-string v9, "active"

    const-wide/16 v10, 0x0

    invoke-static {v1, v9, v10, v11}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v1, v9

    if-gez v1, :cond_57

    move v1, v5

    :cond_57
    move v9, v5

    :goto_58
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    const/high16 v11, 0x3f800000    # 1.0f

    if-ge v9, v10, :cond_e2

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v10

    if-nez v10, :cond_6b

    goto :goto_de

    :cond_6b
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v12

    new-instance v13, Landroid/widget/Button;

    iget-object v14, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v13, v14}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Tab "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    add-int/lit8 v15, v12, 0x1

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "title"

    invoke-static {v10, v15, v14}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v13, v5}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v14, 0x26

    invoke-direct {v0, v14}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance v14, Lmpovl/engine/ContentController$5;

    invoke-direct {v14, v0, v7, v12, v8}, Lmpovl/engine/ContentController$5;-><init>(Lmpovl/engine/ContentController;Ljava/util/List;ILjava/util/List;)V

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v14

    const-string v15, "elements"

    invoke-interface {v10, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    add-int/lit8 v15, p3, 0x1

    invoke-direct {v0, v14, v10, v15}, Lmpovl/engine/ContentController;->buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    if-ne v12, v1, :cond_ca

    move v10, v5

    goto :goto_cc

    :cond_ca
    const/16 v10, 0x8

    :goto_cc
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-ne v12, v1, :cond_d2

    goto :goto_d5

    :cond_d2
    const v11, 0x3f1eb852    # 0.62f

    :goto_d5
    invoke-virtual {v13, v11}, Landroid/widget/Button;->setAlpha(F)V

    invoke-virtual {v4, v14}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_de
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_58

    :cond_e2
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_100

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    if-lt v1, v3, :cond_100

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    invoke-virtual {v1, v11}, Landroid/widget/Button;->setAlpha(F)V

    :cond_100
    move-object/from16 v1, p1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private applyBox(Landroid/widget/LinearLayout;Ljava/util/Map;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "background"

    const-string v1, ""

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "radius"

    const-wide/16 v2, 0x0

    invoke-static {p2, v1, v2, v3}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v1, v4

    const-string v4, "strokeWidth"

    invoke-static {p2, v4, v2, v3}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_28

    cmpg-float v3, v1, v4

    if-gtz v3, :cond_28

    cmpg-float v3, v2, v4

    if-gtz v3, :cond_28

    return-void

    :cond_28
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, 0xffffff

    invoke-static {v0, v5}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    cmpl-float v0, v1, v4

    if-lez v0, :cond_43

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :cond_43
    cmpl-float v0, v2, v4

    if-lez v0, :cond_5c

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(F)I

    move-result v0

    const-string v1, "stroke"

    const-string v2, "#22000000"

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x22000000

    invoke-static {v1, v2}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v3, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_5c
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v0, "padding"

    const-wide/16 v1, 0x8

    invoke-static {p2, v0, v1, v2}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    long-to-int p2, v0

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v0

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private static applyMask(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5d

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    nop

    const/4 v1, 0x0

    move v2, v1

    :goto_11
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_58

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_58

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x23

    const/16 v5, 0x39

    const/16 v6, 0x41

    if-eq v3, v4, :cond_32

    if-eq v3, v6, :cond_32

    if-ne v3, v5, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_55

    :cond_32
    :goto_32
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_55

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v3, v5, :cond_47

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-nez v7, :cond_47

    goto :goto_4f

    :cond_47
    if-ne v3, v6, :cond_51

    invoke-static {v2}, Ljava/lang/Character;->isLetter(C)Z

    move-result v7

    if-nez v7, :cond_51

    :goto_4f
    move v2, v4

    goto :goto_32

    :cond_51
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v4

    :cond_55
    :goto_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5d
    :goto_5d
    return-object p0
.end method

.method public static build(Landroid/content/Context;Ljava/util/Map;)Lmpovl/engine/ContentController;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Lmpovl/engine/ContentController;"
        }
    .end annotation

    new-instance v0, Lmpovl/engine/ContentController;

    invoke-direct {v0, p0, p1}, Lmpovl/engine/ContentController;-><init>(Landroid/content/Context;Ljava/util/Map;)V

    invoke-direct {v0}, Lmpovl/engine/ContentController;->buildRoot()Landroid/view/View;

    move-result-object p0

    iput-object p0, v0, Lmpovl/engine/ContentController;->root:Landroid/view/View;

    iget-object p0, v0, Lmpovl/engine/ContentController;->root:Landroid/view/View;

    const-string p1, "mp.content.root"

    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    sget-object p0, Lmpovl/engine/ContentController;->CONTROLLERS:Ljava/util/WeakHashMap;

    iget-object p1, v0, Lmpovl/engine/ContentController;->root:Landroid/view/View;

    invoke-virtual {p0, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    if-eqz p2, :cond_39

    const/16 v0, 0xe

    if-le p3, v0, :cond_7

    goto :goto_39

    :cond_7
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lmpovl/engine/ContentController;->elementCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lmpovl/engine/ContentController;->elementCount:I

    const/16 v2, 0x1f4

    if-lt v1, v2, :cond_20

    goto :goto_38

    :cond_20
    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_b

    :cond_27
    invoke-direct {p0, p1, v0, p3}, Lmpovl/engine/ContentController;->addElement(Landroid/widget/LinearLayout;Ljava/util/Map;I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_37

    new-instance v2, Lmpovl/engine/ContentController$Element;

    invoke-direct {v2, v0, v1}, Lmpovl/engine/ContentController$Element;-><init>(Ljava/util/Map;Landroid/view/View;)V

    iget-object v0, p0, Lmpovl/engine/ContentController;->elements:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_37
    goto :goto_b

    :cond_38
    :goto_38
    return-void

    :cond_39
    :goto_39
    return-void
.end method

.method private buildPage(Ljava/util/Map;I)Landroid/view/View;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I)",
            "Landroid/view/View;"
        }
    .end annotation

    new-instance p2, Landroid/widget/ScrollView;

    iget-object v0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {p0, v4}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v0

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v0, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "elements"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v2, v0, v1}, Lmpovl/engine/ContentController;->buildElements(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_78

    new-instance v0, Landroid/widget/TextView;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "empty"

    const-string v4, ""

    invoke-static {p1, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x888889

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p1

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, p1, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_78
    return-object p2
.end method

.method private buildPageNav()Landroid/view/View;
    .registers 8

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x6

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    iget-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    const-string v3, "Back"

    const-string v4, "\u0627\u0644\u0633\u0627\u0628\u0642"

    const-string v5, "back"

    invoke-direct {p0, v5, v3, v4}, Lmpovl/engine/ContentController;->navLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    const/16 v3, 0x28

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    new-instance v4, Lmpovl/engine/ContentController$2;

    invoke-direct {v4, p0}, Lmpovl/engine/ContentController$2;-><init>(Lmpovl/engine/ContentController;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/Button;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    iget-object v2, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    const-string v4, "Next"

    const-string v5, "\u0627\u0644\u062a\u0627\u0644\u064a"

    const-string v6, "next"

    invoke-direct {p0, v6, v4, v5}, Lmpovl/engine/ContentController;->navLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setMinHeight(I)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    new-instance v3, Lmpovl/engine/ContentController$3;

    invoke-direct {v3, p0}, Lmpovl/engine/ContentController$3;-><init>(Lmpovl/engine/ContentController;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    iget-object v2, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    const v3, -0x99999a

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v0, p0, Lmpovl/engine/ContentController;->pageNav:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method private buildRoot()Landroid/view/View;
    .registers 18

    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    const-string v4, "pages"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, ""

    const-string v5, "title"

    if-eqz v3, :cond_25

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_41

    :cond_25
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v6, v0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    const-string v7, "elements"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v6

    :cond_41
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    if-eqz v7, :cond_5d

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5d
    goto :goto_4a

    :cond_5e
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_72

    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1

    :cond_72
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, -0x1

    const/4 v7, -0x2

    const/4 v8, 0x0

    if-ne v3, v2, :cond_8e

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-direct {v0, v2, v8}, Lmpovl/engine/ContentController;->buildPage(Ljava/util/Map;I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    :cond_8e
    new-instance v2, Landroid/widget/HorizontalScrollView;

    iget-object v3, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v9, 0x4

    invoke-direct {v0, v9}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v9

    invoke-virtual {v3, v8, v8, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v14, v8

    :goto_ca
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-ge v14, v9, :cond_137

    nop

    invoke-interface {v6, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ljava/util/Map;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Page "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    add-int/lit8 v10, v14, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v11, v5, v9}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-instance v13, Landroid/widget/Button;

    iget-object v9, v0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v13, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v15}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v13, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v13, v9}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v9, 0x28

    invoke-direct {v0, v9}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v9

    invoke-virtual {v13, v9}, Landroid/widget/Button;->setMinHeight(I)V

    new-instance v9, Lmpovl/engine/ContentController$1;

    invoke-direct {v9, v0, v14}, Lmpovl/engine/ContentController$1;-><init>(Lmpovl/engine/ContentController;I)V

    invoke-virtual {v13, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {v0, v11, v14}, Lmpovl/engine/ContentController;->buildPage(Ljava/util/Map;I)Landroid/view/View;

    move-result-object v12

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v9, v0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    move/from16 v16, v10

    new-instance v10, Lmpovl/engine/ContentController$PageView;

    invoke-direct/range {v10 .. v15}, Lmpovl/engine/ContentController$PageView;-><init>(Ljava/util/Map;Landroid/view/View;Landroid/widget/Button;ILjava/lang/String;)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v14, v16

    goto :goto_ca

    :cond_137
    invoke-direct {v0}, Lmpovl/engine/ContentController;->buildPageNav()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v8}, Lmpovl/engine/ContentController;->selectPage(I)V

    return-object v1
.end method

.method private collectValues()V
    .registers 5

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    iget-object v2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v1, v1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_20
    return-void
.end method

.method private static color(Ljava/lang/String;I)I
    .registers 10

    const-string v0, "#"

    if-eqz p0, :cond_c3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_c3

    :cond_10
    :try_start_10
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    return p1

    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_1f} :catch_c1

    const-string v2, "#FF"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-ne v1, v5, :cond_59

    :try_start_27
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_bc

    :cond_59
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v7, 0x5

    if-ne v1, v7, :cond_9e

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_bb

    :cond_9e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_bb

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_bc

    :cond_bb
    :goto_bb
    nop

    :goto_bc
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_c0} :catch_c1

    return p0

    :catch_c1
    move-exception p0

    return p1

    :cond_c3
    :goto_c3
    return p1
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private createInput(Lmpovl/engine/ContentController$Field;)Landroid/view/View;
    .registers 15

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->type:Ljava/lang/String;

    const-string v2, "input"

    invoke-static {v0, v2, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "select"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const v5, 0x800013

    const-string v6, "searchable"

    const/4 v7, 0x0

    if-nez v4, :cond_384

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto/16 :goto_384

    :cond_20
    const-string v3, "radio"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_34d

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    goto/16 :goto_34d

    :cond_30
    const-string v3, "multiselect"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29f

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto/16 :goto_29f

    :cond_40
    const-string v3, "switch"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28d

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    goto/16 :goto_28d

    :cond_50
    const-string v3, "range"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-wide/16 v5, 0x1

    const/high16 v8, 0x3f800000    # 1.0f

    const/16 v9, 0x10

    const/4 v10, -0x2

    if-nez v4, :cond_23b

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_67

    goto/16 :goto_23b

    :cond_67
    const-string v3, "stepper"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    goto/16 :goto_1d2

    :cond_77
    const-string v3, "date"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v11, 0x1

    if-nez v4, :cond_1ba

    const-string v4, "time"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1ba

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1ba

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_96

    goto/16 :goto_1ba

    :cond_96
    const-string v3, "color"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_165

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a6

    goto/16 :goto_165

    :cond_a6
    const-string v3, "readonly"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_150

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    goto/16 :goto_150

    :cond_b6
    new-instance v3, Landroid/widget/EditText;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    const-string v4, "placeholder"

    const-string v8, ""

    invoke-static {v0, v4, v8}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "hint"

    invoke-static {v0, v9, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const-string v4, "size"

    const-wide/high16 v9, 0x402c000000000000L    # 14.0

    invoke-static {v0, v4, v9, v10}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v9

    double-to-float v4, v9

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextSize(F)V

    const-string v4, "multiline"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e6

    const-wide/16 v5, 0x3

    :cond_e6
    const-string v9, "lines"

    invoke-static {v0, v9, v5, v6}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_108

    const v4, 0x20001

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v4, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setMinLines(I)V

    const v4, 0x800033

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_112

    :cond_108
    invoke-virtual {v3, v11}, Landroid/widget/EditText;->setSingleLine(Z)V

    invoke-static {v2}, Lmpovl/engine/ContentController;->inputType(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setInputType(I)V

    :goto_112
    const-string v4, "masked"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12a

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_121

    goto :goto_12a

    :cond_121
    new-instance v1, Lmpovl/engine/ContentController$SimpleWatcher;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentController$SimpleWatcher;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    goto :goto_138

    :cond_12a
    :goto_12a
    new-instance v1, Lmpovl/engine/ContentController$MaskWatcher;

    const-string v2, "mask"

    invoke-static {v0, v2, v8}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v3, v2, p1}, Lmpovl/engine/ContentController$MaskWatcher;-><init>(Lmpovl/engine/ContentController;Landroid/widget/EditText;Ljava/lang/String;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :goto_138
    const-string p1, "maxLength"

    const-wide/16 v1, 0x0

    invoke-static {v0, p1, v1, v2}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    long-to-int p1, v0

    if-lez p1, :cond_14f

    new-array v0, v11, [Landroid/text/InputFilter;

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v1, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v1, v0, v7

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    :cond_14f
    return-object v3

    :cond_150
    :goto_150
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0xcccccd

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->readonly:Landroid/widget/TextView;

    return-object v0

    :cond_165
    :goto_165
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v2, "#RRGGBB"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iput-object v1, p1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    new-instance v2, Landroid/view/View;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x20

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setMinimumWidth(I)V

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setMinimumHeight(I)V

    iput-object v2, p1, Lmpovl/engine/ContentController$Field;->swatch:Landroid/view/View;

    new-instance v4, Lmpovl/engine/ContentController$SimpleWatcher;

    invoke-direct {v4, p0, p1}, Lmpovl/engine/ContentController$SimpleWatcher;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    :cond_1ba
    :goto_1ba
    new-instance v0, Landroid/widget/EditText;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setFocusable(Z)V

    invoke-virtual {v0, v11}, Landroid/widget/EditText;->setClickable(Z)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    new-instance v3, Lmpovl/engine/ContentController$21;

    invoke-direct {v3, p0, v1, v2, p1}, Lmpovl/engine/ContentController$21;-><init>(Lmpovl/engine/ContentController;Ljava/lang/String;Ljava/lang/String;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0

    :cond_1d2
    :goto_1d2
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/Button;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v3, "\u2212"

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/widget/Button;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v4, "+"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/widget/EditText;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x3002

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setGravity(I)V

    iput-object v4, p1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    new-instance v5, Lmpovl/engine/ContentController$19;

    invoke-direct {v5, p0, v0, p1}, Lmpovl/engine/ContentController$19;-><init>(Lmpovl/engine/ContentController;Ljava/util/Map;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lmpovl/engine/ContentController$20;

    invoke-direct {v5, p0, v0, p1}, Lmpovl/engine/ContentController$20;-><init>(Lmpovl/engine/ContentController;Ljava/util/Map;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lmpovl/engine/ContentController$SimpleWatcher;

    invoke-direct {v0, p0, p1}, Lmpovl/engine/ContentController$SimpleWatcher;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    :cond_23b
    :goto_23b
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/SeekBar;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v2, p1, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    new-instance v3, Landroid/widget/TextView;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    iput-object v3, p1, Lmpovl/engine/ContentController$Field;->rangeValue:Landroid/widget/TextView;

    const-string v4, "max"

    const-wide/16 v11, 0x64

    invoke-static {v0, v4, v11, v12}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v11

    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setMax(I)V

    new-instance v4, Lmpovl/engine/ContentController$18;

    invoke-direct {v4, p0, v0, v3, p1}, Lmpovl/engine/ContentController$18;-><init>(Lmpovl/engine/ContentController;Ljava/util/Map;Landroid/widget/TextView;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1

    :cond_28d
    :goto_28d
    new-instance v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->check:Landroid/widget/CheckBox;

    new-instance v1, Lmpovl/engine/ContentController$17;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentController$17;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0

    :cond_29f
    :goto_29f
    invoke-static {v0, v6, v7}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2bd

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setGravity(I)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    new-instance v1, Lmpovl/engine/ContentController$13;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentController$13;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0

    :cond_2bd
    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "selectAll"

    invoke-static {v0, v2, v7}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_316

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/Button;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    const-string v4, "Select all"

    const-string v5, "\u062a\u062d\u062f\u064a\u062f \u0627\u0644\u0643\u0644"

    invoke-direct {p0, v4, v5}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Lmpovl/engine/ContentController$14;

    invoke-direct {v4, p0, p1}, Lmpovl/engine/ContentController$14;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/Button;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    const-string v5, "Clear all"

    const-string v6, "\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    invoke-direct {p0, v5, v6}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lmpovl/engine/ContentController$15;

    invoke-direct {v5, p0, p1}, Lmpovl/engine/ContentController$15;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_316
    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    iput-object v2, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->options(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_327
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Landroid/widget/CheckBox;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    new-instance v3, Lmpovl/engine/ContentController$16;

    invoke-direct {v3, p0, p1}, Lmpovl/engine/ContentController$16;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v4, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_327

    :cond_34c
    return-object v1

    :cond_34d
    :goto_34d
    new-instance v1, Landroid/widget/RadioGroup;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    iput-object v1, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->options(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Landroid/widget/RadioButton;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v2}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    goto :goto_35e

    :cond_37b
    new-instance v0, Lmpovl/engine/ContentController$12;

    invoke-direct {v0, p0, p1}, Lmpovl/engine/ContentController$12;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v1, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    return-object v1

    :cond_384
    :goto_384
    invoke-static {v0, v6, v7}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3a2

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setGravity(I)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    new-instance v1, Lmpovl/engine/ContentController$10;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentController$10;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0

    :cond_3a2
    new-instance v0, Landroid/widget/Spinner;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const v4, 0x1090008

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-virtual {v0}, Landroid/widget/Spinner;->getAdapter()Landroid/widget/SpinnerAdapter;

    move-result-object v1

    check-cast v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090009

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    new-instance v1, Lmpovl/engine/ContentController$11;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentController$11;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-object v0
.end method

.method private static dateMillis(Ljava/lang/String;)J
    .registers 12

    const-wide/16 v1, -0x1

    :try_start_2
    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_d

    return-wide v1

    :cond_d
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    const/4 v0, 0x0

    aget-object v3, p0, v0

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    const/4 v3, 0x1

    aget-object v6, p0, v3

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v6, v3

    const/4 v3, 0x2

    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v10}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 p0, 0xe

    invoke-virtual {v4, p0, v0}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v4}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_36} :catch_37

    return-wide v0

    :catch_37
    move-exception v0

    return-wide v1
.end method

.method private dp(F)I
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private dp(I)I
    .registers 3

    int-to-float p1, p1

    iget-object v0, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private eval(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-static {p1, v0}, Lmpovl/engine/ContentExpr;->eval(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public static forView(Landroid/view/View;)Lmpovl/engine/ContentController;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    sget-object v1, Lmpovl/engine/ContentController;->CONTROLLERS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController;

    if-eqz v1, :cond_f

    return-object v1

    :cond_f
    const-string v1, "mp.content.root"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_18

    goto :goto_21

    :cond_18
    sget-object v0, Lmpovl/engine/ContentController;->CONTROLLERS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Lmpovl/engine/ContentController;

    :goto_21
    return-object v0
.end method

.method private static inputType(Ljava/lang/String;)I
    .registers 2

    const-string v0, "number"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 p0, 0x1002

    return p0

    :cond_b
    const-string v0, "decimal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 p0, 0x3002

    return p0

    :cond_16
    const-string v0, "password"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/16 p0, 0x81

    return p0

    :cond_21
    const-string v0, "email"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/16 p0, 0x21

    return p0

    :cond_2c
    const-string v0, "url"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/16 p0, 0x11

    return p0

    :cond_37
    const-string v0, "phone"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    const/4 p0, 0x3

    return p0

    :cond_41
    const-string v0, "search"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_4b

    return v0

    :cond_4b
    return v0
.end method

.method private isArabic()Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_1a

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    goto :goto_1c

    :cond_1a
    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    :goto_1c
    if-eqz v1, :cond_2b

    const-string v2, "ar"

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_2c

    if-eqz v1, :cond_2b

    const/4 v0, 0x1

    :cond_2b
    return v0

    :catchall_2c
    move-exception v1

    return v0
.end method

.method private static isDescendant(Landroid/view/View;Landroid/view/View;)Z
    .registers 3

    nop

    :goto_1
    if-eqz p0, :cond_14

    if-ne p0, p1, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_12

    check-cast p0, Landroid/view/View;

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    goto :goto_1

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private static joinOptions(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_20

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-direct {p0}, Lmpovl/engine/ContentController;->isArabic()Z

    move-result v0

    if-eqz v0, :cond_7

    move-object p1, p2

    :cond_7
    return-object p1
.end method

.method private movePage(I)V
    .registers 5

    invoke-direct {p0}, Lmpovl/engine/ContentController;->visiblePages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    :cond_b
    iget v1, p0, Lmpovl/engine/ContentController;->activePage:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-gez v1, :cond_18

    const/4 v1, 0x0

    :cond_18
    if-lez p1, :cond_23

    iget v2, p0, Lmpovl/engine/ContentController;->activePage:I

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->validatePage(I)Z

    move-result v2

    if-nez v2, :cond_23

    return-void

    :cond_23
    add-int/2addr v1, p1

    if-ltz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lt v1, p1, :cond_2d

    goto :goto_3b

    :cond_2d
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->selectPage(I)V

    return-void

    :cond_3b
    :goto_3b
    return-void
.end method

.method private navLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lmpovl/engine/ContentController;->config:Ljava/util/Map;

    const-string v1, "nav"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const-string v1, ""

    invoke-static {v0, p1, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_19

    return-object p1

    :cond_19
    invoke-direct {p0}, Lmpovl/engine/ContentController;->isArabic()Z

    move-result p1

    if-eqz p1, :cond_20

    move-object p2, p3

    :cond_20
    return-object p2
.end method

.method private options(Ljava/util/Map;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "options"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/util/List;

    if-eqz v2, :cond_19

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Lmpovl/engine/ContentController;->strings(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_26

    :cond_19
    if-eqz v1, :cond_26

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_26
    :goto_26
    const-string v1, "optionsExpr"

    const-string v2, ""

    invoke-static {p1, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_40

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_40
    return-object v0
.end method

.method private populateTable(Landroid/widget/TableLayout;Ljava/util/Map;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TableLayout;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Landroid/widget/TableLayout;->removeAllViews()V

    const-string v0, "headers"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_27

    const-string v2, ""

    invoke-static {p2, v0, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_27

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_27
    const/high16 v0, 0x41400000    # 12.0f

    const/4 v2, 0x4

    if-eqz v1, :cond_77

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_77

    new-instance v3, Landroid/widget/TableRow;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Landroid/widget/TextView;

    iget-object v6, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v7

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v8

    invoke-virtual {v5, v4, v6, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v5}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    goto :goto_3d

    :cond_74
    invoke-virtual {p1, v3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    :cond_77
    if-nez p3, :cond_83

    const-string p3, "rows"

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    :cond_83
    if-eqz p3, :cond_ea

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_89
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_ea

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_a9

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    invoke-interface {v1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_a9
    new-instance p3, Landroid/widget/TableRow;

    iget-object v3, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {p3, v3}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Landroid/widget/TextView;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v7

    invoke-virtual {v4, v3, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p3, v4}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    goto :goto_b4

    :cond_e6
    invoke-virtual {p1, p3}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    goto :goto_89

    :cond_ea
    return-void
.end method

.method private resolvedOptions(Lmpovl/engine/ContentController$Field;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->options(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v2, "optionsFrom"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3c

    iget-object v2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v4, "optionMap"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/MpJson;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3c

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3c

    invoke-static {v1}, Lmpovl/engine/ContentController;->strings(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :cond_3c
    iget-object p1, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "optionsExpr"

    invoke-static {p1, v1, v3}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_56

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_56
    return-object v0
.end method

.method private static sameOptions(Landroid/view/ViewGroup;Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_36

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_e

    goto :goto_36

    :cond_e
    move v1, v0

    :goto_f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_34

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_33

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    goto :goto_33

    :cond_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_33
    :goto_33
    return v0

    :cond_34
    const/4 p0, 0x1

    return p0

    :cond_36
    :goto_36
    return v0
.end method

.method private scrollToField(Landroid/view/View;Landroid/view/View;)V
    .registers 7

    instance-of v0, p1, Landroid/widget/ScrollView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    nop

    const/4 v0, 0x0

    move-object v1, p2

    move v2, v0

    :goto_9
    if-eqz v1, :cond_1f

    if-eq v1, p1, :cond_1f

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_1d

    check-cast v1, Landroid/view/View;

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    goto :goto_9

    :cond_1f
    check-cast p1, Landroid/widget/ScrollView;

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    invoke-virtual {p2}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method private sectionTitle(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const-string p1, "titleColor"

    const-string v1, "#222222"

    invoke-static {p2, p1, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const p2, -0xddddde

    invoke-static {p1, p2}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private selectPage(I)V
    .registers 9

    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    if-ltz p1, :cond_14

    iget-object v1, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_15

    :cond_14
    move p1, v0

    :cond_15
    iput p1, p0, Lmpovl/engine/ContentController;->activePage:I

    move v1, v0

    :goto_18
    iget-object v2, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_51

    iget-object v2, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmpovl/engine/ContentController$PageView;

    const/4 v3, 0x1

    if-ne v1, p1, :cond_2d

    move v4, v3

    goto :goto_2e

    :cond_2d
    move v4, v0

    :goto_2e
    iget-object v5, v2, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    if-eqz v4, :cond_34

    move v6, v0

    goto :goto_36

    :cond_34
    const/16 v6, 0x8

    :goto_36
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v2, Lmpovl/engine/ContentController$PageView;->tab:Landroid/widget/Button;

    invoke-virtual {v5, v3}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v3, v2, Lmpovl/engine/ContentController$PageView;->tab:Landroid/widget/Button;

    if-eqz v4, :cond_45

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_48

    :cond_45
    const v4, 0x3f1eb852    # 0.62f

    :goto_48
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setAlpha(F)V

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->updatePageTab(Lmpovl/engine/ContentController$PageView;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_51
    invoke-direct {p0}, Lmpovl/engine/ContentController;->updatePageNav()V

    return-void
.end method

.method private setAllMulti(Lmpovl/engine/ContentController$Field;Z)V
    .registers 7

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    const/4 v0, 0x0

    move v1, v0

    :goto_a
    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_24

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/CheckBox;

    if-eqz v3, :cond_21

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_24
    iput-boolean v0, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    invoke-virtual {p1}, Lmpovl/engine/ContentController$Field;->checkedCsv()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    invoke-virtual {p0}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method

.method private static setEnabledRecursive(Landroid/view/View;Z)V
    .registers 4

    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1a

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lmpovl/engine/ContentController;->setEnabledRecursive(Landroid/view/View;Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1a
    return-void
.end method

.method private showDate(Lmpovl/engine/ContentController$Field;)V
    .registers 12

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    nop

    const/16 v1, 0x7d0

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_b
    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v4, v0

    const/4 v5, 0x3

    if-ne v4, v5, :cond_2a

    aget-object v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v4, v0, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v3

    const/4 v4, 0x2

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_29} :catch_2e

    move v3, v0

    :cond_2a
    move v7, v1

    move v8, v2

    move v9, v3

    goto :goto_32

    :catch_2e
    move-exception v0

    move v7, v1

    move v8, v2

    move v9, v3

    :goto_32
    new-instance v4, Landroid/app/DatePickerDialog;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    new-instance v6, Lmpovl/engine/ContentController$22;

    invoke-direct {v6, p0, p1}, Lmpovl/engine/ContentController$22;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-direct/range {v4 .. v9}, Landroid/app/DatePickerDialog;-><init>(Landroid/content/Context;Landroid/app/DatePickerDialog$OnDateSetListener;III)V

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v1, "minDate"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentController;->dateMillis(Ljava/lang/String;)J

    move-result-wide v0

    iget-object p1, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v3, "maxDate"

    invoke-static {p1, v3, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentController;->dateMillis(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long p1, v0, v5

    if-lez p1, :cond_65

    invoke-virtual {v4}, Landroid/app/DatePickerDialog;->getDatePicker()Landroid/widget/DatePicker;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Landroid/widget/DatePicker;->setMinDate(J)V

    :cond_65
    cmp-long p1, v2, v5

    if-lez p1, :cond_70

    invoke-virtual {v4}, Landroid/app/DatePickerDialog;->getDatePicker()Landroid/widget/DatePicker;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/widget/DatePicker;->setMaxDate(J)V

    :cond_70
    invoke-virtual {v4}, Landroid/app/DatePickerDialog;->show()V

    return-void
.end method

.method private showMultiSearch(Lmpovl/engine/ContentController$Field;)V
    .registers 14

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->resolvedOptions(Lmpovl/engine/ContentController$Field;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    :cond_b
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v8, 0x0

    move v3, v8

    :goto_1b
    if-ge v3, v2, :cond_2f

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2c

    invoke-interface {v7, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_2f
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v3, "label"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_49

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_49
    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v9

    new-instance v10, Landroid/widget/EditText;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v10, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v2, "Search"

    const-string v3, "\u0628\u062d\u062b"

    invoke-direct {p0, v2, v3}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v11, Landroid/widget/ListView;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v11, v2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    new-instance v2, Lmpovl/engine/ContentController$24;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const v5, 0x1090003

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lmpovl/engine/ContentController$24;-><init>(Lmpovl/engine/ContentController;Landroid/content/Context;ILjava/util/List;Ljava/util/Set;)V

    invoke-virtual {v11, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v3, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v4, "selectAll"

    invoke-static {v3, v4, v8}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_d4

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/Button;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    const-string v5, "Select all"

    const-string v6, "\u062a\u062d\u062f\u064a\u062f \u0627\u0644\u0643\u0644"

    invoke-direct {p0, v5, v6}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lmpovl/engine/ContentController$25;

    invoke-direct {v5, p0, v7, v0, v2}, Lmpovl/engine/ContentController$25;-><init>(Lmpovl/engine/ContentController;Ljava/util/Set;Ljava/util/List;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/Button;

    iget-object v6, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    const-string v6, "Clear all"

    const-string v8, "\u0645\u0633\u062d \u0627\u0644\u0643\u0644"

    invoke-direct {p0, v6, v8}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v6, Lmpovl/engine/ContentController$26;

    invoke-direct {v6, p0, v7, v2}, Lmpovl/engine/ContentController$26;-><init>(Lmpovl/engine/ContentController;Ljava/util/Set;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_d4
    new-instance v3, Lmpovl/engine/ContentController$27;

    invoke-direct {v3, p0, v2}, Lmpovl/engine/ContentController$27;-><init>(Lmpovl/engine/ContentController;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v3, Lmpovl/engine/ContentController$28;

    invoke-direct {v3, p0, v2, v7}, Lmpovl/engine/ContentController$28;-><init>(Lmpovl/engine/ContentController;Landroid/widget/ArrayAdapter;Ljava/util/Set;)V

    invoke-virtual {v11, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x118

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v2, "OK"

    const-string v3, "\u0645\u0648\u0627\u0641\u0642"

    invoke-direct {p0, v2, v3}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lmpovl/engine/ContentController$29;

    invoke-direct {v3, p0, v0, v7, p1}, Lmpovl/engine/ContentController$29;-><init>(Lmpovl/engine/ContentController;Ljava/util/List;Ljava/util/Set;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "Cancel"

    const-string v0, "\u0625\u0644\u063a\u0627\u0621"

    invoke-direct {p0, p1, v0}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showSearch(Lmpovl/engine/ContentController$Field;)V
    .registers 10

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->resolvedOptions(Lmpovl/engine/ContentController$Field;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    :cond_b
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v3, "label"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_25

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_25
    invoke-direct {p0}, Lmpovl/engine/ContentController;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/EditText;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    const-string v4, "Search"

    const-string v5, "\u0628\u062d\u062b"

    invoke-direct {p0, v4, v5}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v4, Landroid/widget/ListView;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/ArrayAdapter;

    iget-object v6, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const v0, 0x1090003

    invoke-direct {v5, v6, v0, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v4, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    new-instance v0, Lmpovl/engine/ContentController$30;

    invoke-direct {v0, p0, v5}, Lmpovl/engine/ContentController$30;-><init>(Lmpovl/engine/ContentController;Landroid/widget/ArrayAdapter;)V

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v0, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x118

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->dp(I)I

    move-result v3

    invoke-direct {v0, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v0, "Cancel"

    const-string v2, "\u0625\u0644\u063a\u0627\u0621"

    invoke-direct {p0, v0, v2}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lmpovl/engine/ContentController$31;

    invoke-direct {v1, p0, v5, p1, v0}, Lmpovl/engine/ContentController$31;-><init>(Lmpovl/engine/ContentController;Landroid/widget/ArrayAdapter;Lmpovl/engine/ContentController$Field;Landroid/app/AlertDialog;)V

    invoke-virtual {v4, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showTime(Lmpovl/engine/ContentController$Field;)V
    .registers 11

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    nop

    const/4 v1, 0x0

    :try_start_8
    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x2

    if-lt v2, v3, :cond_23

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_18} :catch_27

    const/4 v3, 0x1

    :try_start_19
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1f} :catch_21

    move v1, v2

    goto :goto_24

    :catch_21
    move-exception v0

    goto :goto_29

    :cond_23
    move v0, v1

    :goto_24
    move v7, v0

    move v6, v1

    goto :goto_2b

    :catch_27
    move-exception v0

    move v2, v1

    :goto_29
    move v7, v1

    move v6, v2

    :goto_2b
    new-instance v3, Landroid/app/TimePickerDialog;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    new-instance v5, Lmpovl/engine/ContentController$23;

    invoke-direct {v5, p0, p1}, Lmpovl/engine/ContentController$23;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;Landroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    invoke-virtual {v3}, Landroid/app/TimePickerDialog;->show()V

    return-void
.end method

.method private static splitOptions(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "[|,\\n]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_24

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_21

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_24
    return-object v0
.end method

.method private static splitRows(Ljava/lang/String;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_4d

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_4d

    :cond_12
    const-string v1, "\\r?\\n|;"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_4c

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2a

    goto :goto_49

    :cond_2a
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-string v6, ","

    const/4 v7, -0x1

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    move v7, v2

    :goto_38
    if-ge v7, v6, :cond_46

    aget-object v8, v4, v7

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_38

    :cond_46
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_49
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_4c
    return-object v0

    :cond_4d
    :goto_4d
    return-object v0
.end method

.method private static strings(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1b
    return-object v0
.end method

.method private styleButton(Landroid/widget/Button;Ljava/util/Map;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/Button;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "background"

    const-string v1, ""

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "radius"

    const-wide/16 v3, 0x0

    invoke-static {p2, v2, v3, v4}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v2, v5

    const-string v5, "strokeWidth"

    invoke-static {p2, v5, v3, v4}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v5, v5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    if-gtz v6, :cond_27

    cmpl-float v6, v2, v7

    if-gtz v6, :cond_27

    cmpl-float v6, v5, v7

    if-lez v6, :cond_5e

    :cond_27
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v8, -0xde690d

    invoke-static {v0, v8}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    cmpl-float v0, v2, v7

    if-lez v0, :cond_42

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v6, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    :cond_42
    cmpl-float v0, v5, v7

    if-lez v0, :cond_5b

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->dp(F)I

    move-result v0

    const-string v2, "stroke"

    const-string v5, "#22000000"

    invoke-static {p2, v2, v5}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x22000000

    invoke-static {v2, v5}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v6, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_5b
    invoke-virtual {p1, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_5e
    const-string v0, "textColor"

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_72

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    :cond_72
    const-string v0, "textSize"

    invoke-static {p2, v0, v3, v4}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    cmpl-float v1, v0, v7

    if-lez v1, :cond_80

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    :cond_80
    const-string v0, "bold"

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_8e

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_8e
    return-void
.end method

.method private styleText(Landroid/widget/TextView;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, "size"

    const-wide/16 v1, 0x0

    invoke-static {p2, v0, v1, v2}, Lmpovl/engine/MpJson;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_11
    const-string v0, "color"

    const-string v1, ""

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_29

    const v2, -0xddddde

    invoke-static {v0, v2}, Lmpovl/engine/ContentController;->color(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_29
    nop

    const-string v0, "bold"

    const/4 v2, 0x0

    invoke-static {p2, v0, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x1

    goto :goto_36

    :cond_35
    move v0, v2

    :goto_36
    const-string v3, "italic"

    invoke-static {p2, v3, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_40

    or-int/lit8 v0, v0, 0x2

    :cond_40
    if-eqz v0, :cond_49

    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p1, v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_49
    const-string v0, "align"

    invoke-static {p2, v0, v1}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "center"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_7b

    :cond_5d
    const-string v0, "end"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    const-string v0, "right"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6e

    goto :goto_75

    :cond_6e
    const p2, 0x800003

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_7b

    :cond_75
    :goto_75
    const p2, 0x800005

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    :goto_7b
    return-void
.end method

.method private textView(Ljava/lang/String;Ljava/util/Map;)Landroid/widget/TextView;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "html"

    const/4 v2, 0x0

    invoke-static {p2, v1, v2}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1b

    :cond_18
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1b
    invoke-direct {p0, v0, p2}, Lmpovl/engine/ContentController;->styleText(Landroid/widget/TextView;Ljava/util/Map;)V

    const-string p1, "padding"

    const-wide/16 v3, 0x2

    invoke-static {p2, p1, v3, v4}, Lmpovl/engine/MpJson;->num(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide p1

    long-to-int p1, p1

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->dp(I)I

    move-result p1

    invoke-virtual {v0, v2, p2, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private updateButtons()V
    .registers 6

    iget-object v0, p0, Lmpovl/engine/ContentController;->buttons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$ButtonView;

    iget-object v2, v1, Lmpovl/engine/ContentController$ButtonView;->cfg:Ljava/util/Map;

    const-string v3, "textExpr"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2f

    iget-object v1, v1, Lmpovl/engine/ContentController$ButtonView;->view:Landroid/widget/Button;

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_2f
    goto :goto_6

    :cond_30
    return-void
.end method

.method private updateComputed()V
    .registers 6

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v3, "compute"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_27

    goto :goto_a

    :cond_27
    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iget-object v2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v1, v1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_39
    return-void
.end method

.method private updateDynamic()V
    .registers 7

    iget-object v0, p0, Lmpovl/engine/ContentController;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Element;

    iget-object v2, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    const-string v3, "type"

    const-string v4, "text"

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, ""

    if-eqz v3, :cond_5c

    iget-object v3, v1, Lmpovl/engine/ContentController$Element;->view:Landroid/view/View;

    instance-of v3, v3, Landroid/widget/TextView;

    if-eqz v3, :cond_5c

    iget-object v2, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    const-string v3, "textExpr"

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_39

    goto :goto_6

    :cond_39
    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lmpovl/engine/ContentController$Element;->view:Landroid/view/View;

    check-cast v3, Landroid/widget/TextView;

    iget-object v1, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    const-string v4, "html"

    const/4 v5, 0x0

    invoke-static {v1, v4, v5}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8f

    :cond_58
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8f

    :cond_5c
    const-string v3, "table"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8f

    iget-object v2, v1, Lmpovl/engine/ContentController$Element;->view:Landroid/view/View;

    instance-of v2, v2, Landroid/widget/TableLayout;

    if-eqz v2, :cond_8f

    iget-object v2, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    const-string v3, "rowsExpr"

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_79

    goto :goto_6

    :cond_79
    iget-object v3, v1, Lmpovl/engine/ContentController$Element;->view:Landroid/view/View;

    check-cast v3, Landroid/widget/TableLayout;

    iget-object v1, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentController;->splitRows(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, v3, v1, v2}, Lmpovl/engine/ContentController;->populateTable(Landroid/widget/TableLayout;Ljava/util/Map;Ljava/util/List;)V

    goto :goto_90

    :cond_8f
    :goto_8f
    nop

    :goto_90
    goto/16 :goto_6

    :cond_92
    return-void
.end method

.method private updateEnabled()V
    .registers 9

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, ""

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_bd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    iget-object v5, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v6, "enableIf"

    invoke-static {v5, v6, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_35

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    goto :goto_35

    :cond_33
    move v5, v4

    goto :goto_36

    :cond_35
    :goto_35
    move v5, v3

    :goto_36
    iget-object v6, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v7, "readOnly"

    invoke-static {v6, v7, v4}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_51

    iget-object v6, v1, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v7, "compute"

    invoke-static {v6, v7, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4f

    goto :goto_51

    :cond_4f
    move v2, v4

    goto :goto_52

    :cond_51
    :goto_51
    move v2, v3

    :goto_52
    if-eqz v5, :cond_57

    if-nez v2, :cond_57

    goto :goto_58

    :cond_57
    move v3, v4

    :goto_58
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    if-eqz v2, :cond_61

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->input:Landroid/view/View;

    invoke-static {v2, v3}, Lmpovl/engine/ContentController;->setEnabledRecursive(Landroid/view/View;Z)V

    :cond_61
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    if-eqz v2, :cond_6a

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->edit:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    :cond_6a
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    if-eqz v2, :cond_73

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setEnabled(Z)V

    :cond_73
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    if-eqz v2, :cond_7c

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_7c
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    if-eqz v2, :cond_85

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_85
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->clearButton:Landroid/widget/Button;

    if-eqz v2, :cond_8e

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->clearButton:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_8e
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->resetButton:Landroid/widget/Button;

    if-eqz v2, :cond_97

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->resetButton:Landroid/widget/Button;

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_97
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->check:Landroid/widget/CheckBox;

    if-eqz v2, :cond_a0

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->check:Landroid/widget/CheckBox;

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    :cond_a0
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    if-eqz v2, :cond_a9

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-static {v2, v3}, Lmpovl/engine/ContentController;->setEnabledRecursive(Landroid/view/View;Z)V

    :cond_a9
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_b2

    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-static {v2, v3}, Lmpovl/engine/ContentController;->setEnabledRecursive(Landroid/view/View;Z)V

    :cond_b2
    iget-object v2, v1, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    if-eqz v2, :cond_bb

    iget-object v1, v1, Lmpovl/engine/ContentController$Field;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v1, v3}, Landroid/widget/SeekBar;->setEnabled(Z)V

    :cond_bb
    goto/16 :goto_a

    :cond_bd
    iget-object v0, p0, Lmpovl/engine/ContentController;->buttons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$ButtonView;

    iget-object v5, v1, Lmpovl/engine/ContentController$ButtonView;->cfg:Ljava/util/Map;

    const-string v6, "enabledIf"

    invoke-static {v5, v6, v2}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v1, v1, Lmpovl/engine/ContentController$ButtonView;->view:Landroid/widget/Button;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_ec

    invoke-direct {p0, v5}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ea

    goto :goto_ec

    :cond_ea
    move v5, v4

    goto :goto_ed

    :cond_ec
    :goto_ec
    move v5, v3

    :goto_ed
    invoke-virtual {v1, v5}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_c3

    :cond_f1
    return-void
.end method

.method private updateMulti(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-static {v0, p2}, Lmpovl/engine/ContentController;->sameOptions(Landroid/view/ViewGroup;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-static {v0}, Lmpovl/engine/ContentController;->splitOptions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Landroid/widget/CheckBox;

    iget-object v4, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v2, Lmpovl/engine/ContentController$32;

    invoke-direct {v2, p0, p1}, Lmpovl/engine/ContentController$32;-><init>(Lmpovl/engine/ContentController;Lmpovl/engine/ContentController$Field;)V

    invoke-virtual {v3, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1b

    :cond_49
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_52
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_67
    goto :goto_52

    :cond_68
    invoke-static {v1}, Lmpovl/engine/ContentController;->joinOptions(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    return-void
.end method

.method private updateMultiSearch(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_29

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_26

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_29
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_32
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_49

    const/16 v2, 0x2c

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_49
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_32

    :cond_4d
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p1, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_6f

    const-string p1, "Select..."

    const-string v0, "\u0627\u062e\u062a\u0631..."

    invoke-direct {p0, p1, v0}, Lmpovl/engine/ContentController;->localized(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_71

    :cond_6f
    iget-object p1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    :goto_71
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateOptions()V
    .registers 5

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->resolvedOptions(Lmpovl/engine/ContentController$Field;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v3, ""

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_25
    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    if-eqz v3, :cond_2c

    invoke-direct {p0, v1, v2}, Lmpovl/engine/ContentController;->updateSpinner(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V

    :cond_2c
    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    if-eqz v3, :cond_33

    invoke-direct {p0, v1, v2}, Lmpovl/engine/ContentController;->updateSearch(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V

    :cond_33
    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->multiSearchButton:Landroid/widget/Button;

    if-eqz v3, :cond_3a

    invoke-direct {p0, v1, v2}, Lmpovl/engine/ContentController;->updateMultiSearch(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V

    :cond_3a
    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    if-eqz v3, :cond_41

    invoke-direct {p0, v1, v2}, Lmpovl/engine/ContentController;->updateRadio(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V

    :cond_41
    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->multiBox:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_48

    invoke-direct {p0, v1, v2}, Lmpovl/engine/ContentController;->updateMulti(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V

    :cond_48
    goto :goto_a

    :cond_49
    return-void
.end method

.method private updatePageNav()V
    .registers 7

    iget-object v0, p0, Lmpovl/engine/ContentController;->pageNav:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-direct {p0}, Lmpovl/engine/ContentController;->visiblePages()Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lmpovl/engine/ContentController;->activePage:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x0

    if-gez v1, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lmpovl/engine/ContentController;->activePage:I

    nop

    iget v0, p0, Lmpovl/engine/ContentController;->activePage:I

    invoke-direct {p0, v0}, Lmpovl/engine/ContentController;->selectPage(I)V

    return-void

    :cond_2f
    iget-object v3, p0, Lmpovl/engine/ContentController;->pageNav:Landroid/widget/LinearLayout;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_3a

    move v4, v2

    goto :goto_3c

    :cond_3a
    const/16 v4, 0x8

    :goto_3c
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v3, p0, Lmpovl/engine/ContentController;->prevPage:Landroid/widget/Button;

    if-lez v1, :cond_45

    move v4, v5

    goto :goto_46

    :cond_45
    move v4, v2

    :goto_46
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v3, p0, Lmpovl/engine/ContentController;->nextPage:Landroid/widget/Button;

    if-ltz v1, :cond_55

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v5

    if-ge v1, v4, :cond_55

    move v2, v5

    :cond_55
    invoke-virtual {v3, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const-string v2, "Page"

    const-string v3, "\u0635\u0641\u062d\u0629"

    const-string v4, "page"

    invoke-direct {p0, v4, v2, v3}, Lmpovl/engine/ContentController;->navLabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lmpovl/engine/ContentController;->pageStatus:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/2addr v1, v5

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updatePageTab(Lmpovl/engine/ContentController$PageView;)V
    .registers 5

    iget-object v0, p1, Lmpovl/engine/ContentController$PageView;->tab:Landroid/widget/Button;

    iget-boolean v1, p1, Lmpovl/engine/ContentController$PageView;->invalid:Z

    if-eqz v1, :cond_1c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u2022 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Lmpovl/engine/ContentController$PageView;->title:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1e

    :cond_1c
    iget-object p1, p1, Lmpovl/engine/ContentController$PageView;->title:Ljava/lang/String;

    :goto_1e
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updatePages()V
    .registers 9

    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_a

    return-void

    :cond_a
    nop

    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    :goto_e
    iget-object v3, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_57

    iget-object v3, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmpovl/engine/ContentController$PageView;

    iget-object v4, v3, Lmpovl/engine/ContentController$PageView;->cfg:Ljava/util/Map;

    const-string v5, "visibleIf"

    const-string v6, ""

    invoke-static {v4, v5, v6}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_3b

    invoke-direct {p0, v4}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    goto :goto_3b

    :cond_39
    move v4, v0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 v4, 0x1

    :goto_3c
    iget-object v5, v3, Lmpovl/engine/ContentController$PageView;->tab:Landroid/widget/Button;

    const/16 v6, 0x8

    if-eqz v4, :cond_44

    move v7, v0

    goto :goto_45

    :cond_44
    move v7, v6

    :goto_45
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setVisibility(I)V

    if-eqz v4, :cond_4d

    if-gez v1, :cond_4d

    move v1, v2

    :cond_4d
    if-nez v4, :cond_54

    iget-object v3, v3, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_57
    if-ltz v1, :cond_6d

    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmpovl/engine/ContentController$PageView;

    iget-object v0, v0, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6d

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->selectPage(I)V

    goto :goto_70

    :cond_6d
    invoke-direct {p0}, Lmpovl/engine/ContentController;->updatePageNav()V

    :goto_70
    return-void
.end method

.method private updateProgress()V
    .registers 10

    iget-object v0, p0, Lmpovl/engine/ContentController;->progresses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$ProgressView;

    iget-object v2, v1, Lmpovl/engine/ContentController$ProgressView;->cfg:Ljava/util/Map;

    const-string v3, "expr"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_23

    goto :goto_6

    :cond_23
    iget v3, v1, Lmpovl/engine/ContentController$ProgressView;->max:I

    int-to-double v3, v3

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-wide/16 v5, 0x0

    invoke-static {v2, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v7

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    double-to-int v2, v2

    iget-object v3, v1, Lmpovl/engine/ContentController$ProgressView;->bar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v3, v1, Lmpovl/engine/ContentController$ProgressView;->value:Landroid/widget/TextView;

    if-eqz v3, :cond_8c

    iget-object v3, v1, Lmpovl/engine/ContentController$ProgressView;->cfg:Ljava/util/Map;

    const-string v4, "showValue"

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v3

    iget-object v4, v1, Lmpovl/engine/ContentController$ProgressView;->value:Landroid/widget/TextView;

    if-eqz v3, :cond_51

    const/4 v5, 0x0

    goto :goto_53

    :cond_51
    const/16 v5, 0x8

    :goto_53
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v3, :cond_8c

    iget v3, v1, Lmpovl/engine/ContentController$ProgressView;->max:I

    const/16 v4, 0x64

    if-ne v3, v4, :cond_6e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    goto :goto_83

    :cond_6e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lmpovl/engine/ContentController$ProgressView;->max:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    :goto_83
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lmpovl/engine/ContentController$ProgressView;->value:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8c
    goto/16 :goto_6

    :cond_8e
    return-void
.end method

.method private updateRadio(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-static {v0, p2}, Lmpovl/engine/ContentController;->sameOptions(Landroid/view/ViewGroup;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->removeAllViews()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Landroid/widget/RadioButton;

    iget-object v5, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v3}, Landroid/widget/RadioButton;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/RadioButton;->setChecked(Z)V

    iget-object v3, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {v3, v4}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    goto :goto_17

    :cond_3d
    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_66

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object v0, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v3, p1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-interface {v0, v3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {p2}, Landroid/widget/RadioGroup;->getChildCount()I

    move-result p2

    if-lez p2, :cond_66

    iget-object p2, p1, Lmpovl/engine/ContentController$Field;->radio:Landroid/widget/RadioGroup;

    invoke-virtual {p2, v2}, Landroid/widget/RadioGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RadioButton;

    invoke-virtual {p2, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_66
    iput-boolean v2, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    return-void
.end method

.method private updateResults()V
    .registers 9

    iget-object v0, p0, Lmpovl/engine/ContentController;->results:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$ResultView;

    iget-object v2, v1, Lmpovl/engine/ContentController$ResultView;->cfg:Ljava/util/Map;

    const-string v3, "expr"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_23

    goto :goto_6

    :cond_23
    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v1, Lmpovl/engine/ContentController$ResultView;->cfg:Ljava/util/Map;

    const-string v6, "format"

    invoke-static {v5, v6, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "fixed2"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide/16 v6, 0x0

    if-eqz v5, :cond_52

    invoke-static {v2, v6, v7}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "%.2f"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7c

    :cond_52
    const-string v5, "percent"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2, v6, v7}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_7c
    :goto_7c
    iget-object v1, v1, Lmpovl/engine/ContentController$ResultView;->view:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    :cond_82
    return-void
.end method

.method private updateSearch(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    iget-object p2, p1, Lmpovl/engine/ContentController$Field;->searchButton:Landroid/widget/Button;

    iget-object p1, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateSpinner(Lmpovl/engine/ContentController$Field;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmpovl/engine/ContentController$Field;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    iget-object v3, p1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v3}, Landroid/widget/Spinner;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_1f

    iget-object v3, p1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v3, v2}, Landroid/widget/Spinner;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1f
    invoke-interface {v0, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    return-void

    :cond_26
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Lmpovl/engine/ContentController;->context:Landroid/content/Context;

    const v3, 0x1090008

    invoke-direct {v0, v2, v3, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v2, 0x1090009

    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    const/4 v2, 0x1

    iput-boolean v2, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_47

    move v0, v1

    :cond_47
    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->spinner:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setSelection(I)V

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    iget-object p2, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    iget-object v0, p1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    iget-object v2, p1, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-interface {p2, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v1, p1, Lmpovl/engine/ContentController$Field;->updating:Z

    return-void
.end method

.method private updateSummary()V
    .registers 15

    iget-object v0, p0, Lmpovl/engine/ContentController;->summaries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_125

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$SummaryView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v4, "exclude"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lmpovl/engine/MpJson;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v5, "includeEmpty"

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v4

    iget-object v5, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v6, "onlyVisible"

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v5

    iget-object v6, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v8, "hideLabels"

    invoke-static {v6, v8, v7}, Lmpovl/engine/MpJson;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result v6

    iget-object v7, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v8, "emptyText"

    const-string v9, ""

    invoke-static {v7, v8, v9}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v10, "separator"

    const-string v11, "\n"

    invoke-static {v8, v10, v11}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v10, v1, Lmpovl/engine/ContentController$SummaryView;->cfg:Ljava/util/Map;

    const-string v11, "format"

    invoke-static {v10, v11, v9}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    iget-object v11, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    if-lez v10, :cond_9f

    nop

    invoke-interface {v11}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_98

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmpovl/engine/ContentController$Field;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "{"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v3, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v9, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    goto :goto_6a

    :cond_98
    iget-object v1, v1, Lmpovl/engine/ContentController$SummaryView;->view:Landroid/widget/TextView;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_6

    :cond_9f
    invoke-interface {v11}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_a7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_11a

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lmpovl/engine/ContentController$Field;

    if-eqz v3, :cond_be

    iget-object v11, v10, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-interface {v3, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_be

    goto :goto_a7

    :cond_be
    if-nez v4, :cond_cd

    iget-object v11, v10, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_cd

    goto :goto_a7

    :cond_cd
    if-eqz v5, :cond_d8

    iget-object v11, v10, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-static {v11}, Lmpovl/engine/ContentController;->visibleInHierarchy(Landroid/view/View;)Z

    move-result v11

    if-nez v11, :cond_d8

    goto :goto_a7

    :cond_d8
    iget-object v11, v10, Lmpovl/engine/ContentController$Field;->cfg:Ljava/util/Map;

    const-string v12, "label"

    iget-object v13, v10, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-static {v11, v12, v13}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_ea

    iget-object v11, v10, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    :cond_ea
    iget-object v10, v10, Lmpovl/engine/ContentController$Field;->value:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_fd

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_fd

    move-object v10, v7

    :cond_fd
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    if-lez v12, :cond_106

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_106
    if-eqz v6, :cond_10c

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_119

    :cond_10c
    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ": "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_119
    goto :goto_a7

    :cond_11a
    iget-object v1, v1, Lmpovl/engine/ContentController$SummaryView;->view:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_6

    :cond_125
    return-void
.end method

.method private updateVisibility()V
    .registers 6

    iget-object v0, p0, Lmpovl/engine/ContentController;->elements:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Element;

    iget-object v2, v1, Lmpovl/engine/ContentController$Element;->cfg:Ljava/util/Map;

    const-string v3, "visibleIf"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lmpovl/engine/ContentController$Element;->view:Landroid/view/View;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_32

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    goto :goto_32

    :cond_2f
    const/16 v2, 0x8

    goto :goto_33

    :cond_32
    :goto_32
    const/4 v2, 0x0

    :goto_33
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_37
    return-void
.end method

.method private validatePage(I)Z
    .registers 9

    const/4 v0, 0x1

    if-ltz p1, :cond_63

    iget-object v1, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_c

    goto :goto_63

    :cond_c
    iget-object v1, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lmpovl/engine/ContentController$PageView;

    iget-object v1, p1, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    nop

    nop

    iget-object v2, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    :cond_24
    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_54

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmpovl/engine/ContentController$Field;

    iget-object v6, v5, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-static {v6, v1}, Lmpovl/engine/ContentController;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_24

    iget-object v6, v5, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-static {v6}, Lmpovl/engine/ContentController;->visibleInHierarchy(Landroid/view/View;)Z

    move-result v6

    if-nez v6, :cond_41

    goto :goto_24

    :cond_41
    invoke-virtual {v5}, Lmpovl/engine/ContentController$Field;->validate()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_4b

    invoke-virtual {v5, v3}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    goto :goto_53

    :cond_4b
    invoke-virtual {v5, v6}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    if-nez v4, :cond_52

    iget-object v4, v5, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    :cond_52
    const/4 v0, 0x0

    :goto_53
    goto :goto_24

    :cond_54
    xor-int/lit8 v2, v0, 0x1

    iput-boolean v2, p1, Lmpovl/engine/ContentController$PageView;->invalid:Z

    invoke-direct {p0, p1}, Lmpovl/engine/ContentController;->updatePageTab(Lmpovl/engine/ContentController$PageView;)V

    if-nez v0, :cond_62

    if-eqz v4, :cond_62

    invoke-direct {p0, v1, v4}, Lmpovl/engine/ContentController;->scrollToField(Landroid/view/View;Landroid/view/View;)V

    :cond_62
    return v0

    :cond_63
    :goto_63
    return v0
.end method

.method private static visibleInHierarchy(Landroid/view/View;)Z
    .registers 2

    nop

    :goto_1
    if-eqz p0, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_16

    check-cast p0, Landroid/view/View;

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    goto :goto_1

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private visiblePages()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3a

    iget-object v2, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmpovl/engine/ContentController$PageView;

    iget-object v2, v2, Lmpovl/engine/ContentController$PageView;->cfg:Ljava/util/Map;

    const-string v3, "visibleIf"

    const-string v4, ""

    invoke-static {v2, v3, v4}, Lmpovl/engine/MpJson;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_30

    invoke-direct {p0, v2}, Lmpovl/engine/ContentController;->eval(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    :cond_30
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_37
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_3a
    return-object v0
.end method


# virtual methods
.method public attach(Lmpovl/engine/WorkflowRunner;)V
    .registers 6

    iput-object p1, p0, Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;

    if-eqz p1, :cond_41

    iget-object v0, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-virtual {p1}, Lmpovl/engine/WorkflowRunner;->getVars()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    invoke-virtual {p1}, Lmpovl/engine/WorkflowRunner;->getVars()Ljava/util/Map;

    move-result-object v2

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-boolean v2, v1, Lmpovl/engine/ContentController$Field;->touched:Z

    if-nez v2, :cond_40

    invoke-virtual {p1}, Lmpovl/engine/WorkflowRunner;->getVars()Ljava/util/Map;

    move-result-object v2

    iget-object v3, v1, Lmpovl/engine/ContentController$Field;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;)V

    :cond_40
    goto :goto_17

    :cond_41
    invoke-virtual {p0}, Lmpovl/engine/ContentController;->refresh()V

    invoke-virtual {p0}, Lmpovl/engine/ContentController;->syncVars()V

    return-void
.end method

.method public getView()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lmpovl/engine/ContentController;->root:Landroid/view/View;

    return-object v0
.end method

.method public refresh()V
    .registers 3

    iget-boolean v0, p0, Lmpovl/engine/ContentController;->refreshing:Z

    if-nez v0, :cond_3a

    iget-object v0, p0, Lmpovl/engine/ContentController;->root:Landroid/view/View;

    if-nez v0, :cond_9

    goto :goto_3a

    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lmpovl/engine/ContentController;->refreshing:Z

    const/4 v0, 0x0

    :try_start_d
    invoke-direct {p0}, Lmpovl/engine/ContentController;->collectValues()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateOptions()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateComputed()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateOptions()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateResults()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateDynamic()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateProgress()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateVisibility()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateEnabled()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updatePages()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateSummary()V

    invoke-direct {p0}, Lmpovl/engine/ContentController;->updateButtons()V

    invoke-virtual {p0}, Lmpovl/engine/ContentController;->syncVars()V
    :try_end_34
    .catchall {:try_start_d .. :try_end_34} :catchall_35

    goto :goto_36

    :catchall_35
    move-exception v1

    :goto_36
    iput-boolean v0, p0, Lmpovl/engine/ContentController;->refreshing:Z

    nop

    return-void

    :cond_3a
    :goto_3a
    return-void
.end method

.method public resetAllFields()V
    .registers 5

    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$Field;

    invoke-virtual {v1}, Lmpovl/engine/ContentController$Field;->initialValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Lmpovl/engine/ContentController$Field;->setValue(Ljava/lang/Object;Z)V

    iput-boolean v2, v1, Lmpovl/engine/ContentController$Field;->touched:Z

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    goto :goto_a

    :cond_25
    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$PageView;

    iput-boolean v2, v1, Lmpovl/engine/ContentController$PageView;->invalid:Z

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->updatePageTab(Lmpovl/engine/ContentController$PageView;)V

    goto :goto_2b

    :cond_3d
    invoke-virtual {p0}, Lmpovl/engine/ContentController;->refresh()V

    return-void
.end method

.method public snapshot()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    iget-object v1, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public syncVars()V
    .registers 3

    iget-object v0, p0, Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lmpovl/engine/ContentController;->runner:Lmpovl/engine/WorkflowRunner;

    invoke-virtual {v0}, Lmpovl/engine/WorkflowRunner;->getVars()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lmpovl/engine/ContentController;->values:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public validate()Z
    .registers 10

    invoke-virtual {p0}, Lmpovl/engine/ContentController;->refresh()V

    nop

    nop

    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$PageView;

    iput-boolean v2, v1, Lmpovl/engine/ContentController$PageView;->invalid:Z

    goto :goto_b

    :cond_1b
    iget-object v0, p0, Lmpovl/engine/ContentController;->fields:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v3, -0x1

    move v4, v1

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_73

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmpovl/engine/ContentController$Field;

    iget-object v6, v5, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    invoke-static {v6}, Lmpovl/engine/ContentController;->visibleInHierarchy(Landroid/view/View;)Z

    move-result v6

    if-nez v6, :cond_3d

    goto :goto_28

    :cond_3d
    invoke-virtual {v5}, Lmpovl/engine/ContentController$Field;->validate()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_48

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    goto :goto_72

    :cond_48
    invoke-virtual {v5, v6}, Lmpovl/engine/ContentController$Field;->showError(Ljava/lang/String;)V

    nop

    iget-object v4, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_52
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmpovl/engine/ContentController$PageView;

    iget-object v7, v5, Lmpovl/engine/ContentController$Field;->wrap:Landroid/widget/LinearLayout;

    iget-object v8, v6, Lmpovl/engine/ContentController$PageView;->view:Landroid/view/View;

    invoke-static {v7, v8}, Lmpovl/engine/ContentController;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v7

    if-eqz v7, :cond_70

    iput-boolean v1, v6, Lmpovl/engine/ContentController$PageView;->invalid:Z

    if-gez v3, :cond_71

    iget v3, v6, Lmpovl/engine/ContentController$PageView;->index:I

    move v4, v2

    goto :goto_72

    :cond_70
    goto :goto_52

    :cond_71
    move v4, v2

    :goto_72
    goto :goto_28

    :cond_73
    iget-object v0, p0, Lmpovl/engine/ContentController;->pages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_79
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmpovl/engine/ContentController$PageView;

    invoke-direct {p0, v1}, Lmpovl/engine/ContentController;->updatePageTab(Lmpovl/engine/ContentController$PageView;)V

    goto :goto_79

    :cond_89
    if-nez v4, :cond_93

    if-ltz v3, :cond_93

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->selectPage(I)V

    invoke-direct {p0, v3}, Lmpovl/engine/ContentController;->validatePage(I)Z

    :cond_93
    return v4
.end method
