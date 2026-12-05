.class public final Lmpovl/engine/ContentExpr;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmpovl/engine/ContentExpr$Parser;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    invoke-static {p0, p1}, Lmpovl/engine/ContentExpr;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 2

    invoke-static {p0, p1}, Lmpovl/engine/ContentExpr;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Ljava/lang/Object;)Ljava/lang/Double;
    .registers 1

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/util/List;)Ljava/lang/Object;
    .registers 2

    invoke-static {p0, p1}, Lmpovl/engine/ContentExpr;->call(Ljava/lang/String;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static arg(ILjava/util/List;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_b

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_d

    :cond_b
    const-string p0, ""

    :goto_d
    return-object p0
.end method

.method private static call(Ljava/lang/String;Ljava/util/List;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const-string v0, "if"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_2d

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v3, :cond_22

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_22

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2c

    :cond_22
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v2, :cond_2c

    invoke-static {v2, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v1

    :cond_2c
    :goto_2c
    return-object v1

    :cond_2d
    const-string v0, "coalesce"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_39
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    return-object p1

    :cond_4a
    goto :goto_39

    :cond_4b
    return-object v1

    :cond_4c
    const-string v0, "len"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    int-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_66
    const-string v0, "lower"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7b
    const-string v0, "upper"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_90

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_90
    const-string v0, "trim"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a5

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a5
    const-string v0, "int"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v5, 0x0

    if-eqz v0, :cond_be

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    double-to-long p0, p0

    long-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_be
    const-string v0, "float"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_d3
    const-string v0, "str"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e4
    const-string v0, "bool"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f9

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_f9
    const-string v0, "abs"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_112

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_112
    const-string v0, "min"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_139

    nop

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    :goto_121
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_134

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v0, v1}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    goto :goto_121

    :cond_134
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_139
    const-string v0, "max"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_160

    nop

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    :goto_148
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_15b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v0, v1}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    goto :goto_148

    :cond_15b
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_160
    const-string v0, "round"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17a

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_17a
    const-string v0, "floor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_193

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_193
    const-string v0, "ceil"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ac

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_1ac
    const-string v0, "contains"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1cd

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_1cd
    const-string v0, "startsWith"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ee

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_1ee
    const-string v0, "endsWith"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20f

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_20f
    const-string v0, "replace"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_234

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_234
    const-string v0, "substr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_280

    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v2, :cond_25d

    invoke-static {v2, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v5, v6}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v1

    double-to-int p1, v1

    goto :goto_262

    :cond_25d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v0

    :goto_262
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_280
    const-string v0, "matches"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a7

    :try_start_288
    invoke-static {v4, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p1}, Lmpovl/engine/ContentExpr;->arg(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_2a0
    .catch Ljava/lang/Exception; {:try_start_288 .. :try_end_2a0} :catch_2a1

    return-object p0

    :catch_2a1
    move-exception p0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2a7
    const-string v0, "concat"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2cf

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2b8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2ca

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2b8

    :cond_2ca
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2cf
    return-object v1
.end method

.method private static compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v1

    if-eqz v0, :cond_19

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0

    :cond_19
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    invoke-static {p0}, Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1d

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    cmpl-double p0, p0, v0

    if-nez p0, :cond_1b

    goto :goto_1c

    :cond_1b
    move v2, v3

    :goto_1c
    return v2

    :cond_1d
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_33

    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_26

    goto :goto_33

    :cond_26
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_33
    :goto_33
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p1}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result p1

    if-ne p0, p1, :cond_3e

    goto :goto_3f

    :cond_3e
    move v2, v3

    :goto_3f
    return v2
.end method

.method public static eval(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const-string v0, ""

    if-eqz p0, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_2d

    :cond_f
    :try_start_f
    new-instance v1, Lmpovl/engine/ContentExpr$Parser;

    invoke-direct {v1, p0, p1}, Lmpovl/engine/ContentExpr$Parser;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {v1}, Lmpovl/engine/ContentExpr$Parser;->parseTernary()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    # getter for: Lmpovl/engine/ContentExpr$Parser;->pos:I
    invoke-static {v1}, Lmpovl/engine/ContentExpr$Parser;->access$000(Lmpovl/engine/ContentExpr$Parser;)I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_2b

    if-eq v1, p0, :cond_26

    return-object v0

    :cond_26
    if-nez p1, :cond_29

    goto :goto_2a

    :cond_29
    move-object v0, p1

    :goto_2a
    return-object v0

    :catchall_2b
    move-exception p0

    return-object v0

    :cond_2d
    :goto_2d
    return-object v0
.end method

.method public static number(Ljava/lang/Object;D)D
    .registers 4

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    return-wide p0

    :cond_b
    :try_start_b
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_17} :catch_18

    return-wide p0

    :catch_18
    move-exception p0

    return-wide p1
.end method

.method private static numeric(Ljava/lang/Object;)Ljava/lang/Double;
    .registers 3

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_f
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    return-object v1

    :cond_1f
    :try_start_1f
    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_23} :catch_24

    return-object p0

    :catch_24
    move-exception p0

    return-object v1
.end method

.method public static text(Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    instance-of v0, p0, Ljava/lang/Double;

    if-eqz v0, :cond_24

    move-object v0, p0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v2

    cmpl-double v2, v0, v2

    if-nez v2, :cond_24

    invoke-static {v0, v1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v2

    if-nez v2, :cond_24

    double-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_36

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_33

    const-string p0, "true"

    goto :goto_35

    :cond_33
    const-string p0, "false"

    :goto_35
    return-object p0

    :cond_36
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static truth(Ljava/lang/Object;)Z
    .registers 8

    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_b
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_20

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmpl-double p0, v3, v5

    if-eqz p0, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v2

    :goto_1f
    return v1

    :cond_20
    invoke-static {p0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_47

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "false"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_47

    const-string v0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_47

    goto :goto_48

    :cond_47
    move v1, v2

    :goto_48
    return v1
.end method
