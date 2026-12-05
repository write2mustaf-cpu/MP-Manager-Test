.class final Lmpovl/engine/ContentExpr$Parser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/ContentExpr;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Parser"
.end annotation


# instance fields
.field private pos:I

.field private final source:Ljava/lang/String;

.field private final vars:Ljava/util/Map;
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
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iput-object p2, p0, Lmpovl/engine/ContentExpr$Parser;->vars:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lmpovl/engine/ContentExpr$Parser;)I
    .registers 1

    iget p0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    return p0
.end method


# virtual methods
.method match(C)Z
    .registers 4

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1e

    iget-object v0, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_1e

    iget p1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    return v0

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method match(Ljava/lang/String;)Z
    .registers 6

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    iget-object v0, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p1, v3, v2}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    const/4 p1, 0x1

    return p1

    :cond_1d
    return v3
.end method

.method parseAdd()Ljava/lang/Object;
    .registers 6

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseMul()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v1, 0x2b

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseMul()Ljava/lang/Object;

    move-result-object v1

    # invokes: Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;
    invoke-static {v0}, Lmpovl/engine/ContentExpr;->access$300(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    # invokes: Lmpovl/engine/ContentExpr;->numeric(Ljava/lang/Object;)Ljava/lang/Double;
    invoke-static {v1}, Lmpovl/engine/ContentExpr;->access$300(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v3

    if-eqz v2, :cond_2d

    if-eqz v3, :cond_2d

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_46

    :cond_2d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v1}, Lmpovl/engine/ContentExpr;->text(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_46
    goto :goto_4

    :cond_47
    const/16 v1, 0x2d

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    if-eqz v1, :cond_63

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v3

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseMul()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    sub-double/2addr v3, v0

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    :cond_63
    return-object v0
.end method

.method parseAnd()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseEquality()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const-string v1, "&&"

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseEquality()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {v1}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_4
.end method

.method parseCompare()Ljava/lang/Object;
    .registers 8

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseAdd()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    nop

    const-string v1, "<="

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "<"

    const-string v4, ">="

    if-eqz v2, :cond_16

    move-object v2, v1

    goto :goto_30

    :cond_16
    invoke-virtual {p0, v4}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    move-object v2, v4

    goto :goto_30

    :cond_1e
    invoke-virtual {p0, v3}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    move-object v2, v3

    goto :goto_30

    :cond_26
    const-string v2, ">"

    invoke-virtual {p0, v2}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    :goto_30
    if-nez v2, :cond_33

    return-object v0

    :cond_33
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseAdd()Ljava/lang/Object;

    move-result-object v5

    # invokes: Lmpovl/engine/ContentExpr;->compare(Ljava/lang/Object;Ljava/lang/Object;)I
    invoke-static {v0, v5}, Lmpovl/engine/ContentExpr;->access$200(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_4c

    if-gtz v0, :cond_46

    goto :goto_47

    :cond_46
    move v5, v6

    :goto_47
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_72

    :cond_4c
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    if-ltz v0, :cond_55

    goto :goto_56

    :cond_55
    move v5, v6

    :goto_56
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_72

    :cond_5b
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6a

    if-gez v0, :cond_64

    goto :goto_65

    :cond_64
    move v5, v6

    :goto_65
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_72

    :cond_6a
    if-lez v0, :cond_6d

    goto :goto_6e

    :cond_6d
    move v5, v6

    :goto_6e
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_72
    goto :goto_4
.end method

.method parseEquality()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseCompare()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const-string v1, "=="

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "="

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    goto :goto_30

    :cond_18
    const-string v1, "!="

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseCompare()Ljava/lang/Object;

    move-result-object v1

    # invokes: Lmpovl/engine/ContentExpr;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v1}, Lmpovl/engine/ContentExpr;->access$100(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_4

    :cond_2f
    return-object v0

    :cond_30
    :goto_30
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseCompare()Ljava/lang/Object;

    move-result-object v1

    # invokes: Lmpovl/engine/ContentExpr;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z
    invoke-static {v0, v1}, Lmpovl/engine/ContentExpr;->access$100(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_4
.end method

.method parseMul()Ljava/lang/Object;
    .registers 7

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v1, 0x2a

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_23

    invoke-static {v0, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    :cond_23
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v4

    cmpl-double v1, v4, v2

    if-nez v1, :cond_38

    goto :goto_3e

    :cond_38
    invoke-static {v0, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    div-double v2, v0, v4

    :goto_3e
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    :cond_43
    const/16 v1, 0x25

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v4

    cmpl-double v1, v4, v2

    if-nez v1, :cond_58

    goto :goto_5e

    :cond_58
    invoke-static {v0, v2, v3}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    rem-double v2, v0, v4

    :goto_5e
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    :cond_63
    return-object v0
.end method

.method parseName()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    :goto_2
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v2, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2d

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-nez v2, :cond_26

    const/16 v2, 0x5f

    if-eq v1, v2, :cond_26

    const/16 v2, 0x24

    if-eq v1, v2, :cond_26

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_2d

    :cond_26
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    goto :goto_2

    :cond_2d
    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method parseNumber()Ljava/lang/Double;
    .registers 4

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    :goto_2
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v2, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_21

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_21

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    goto :goto_2

    :cond_21
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v2, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_5c

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_5c

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    :goto_3d
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v2, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_5c

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    goto :goto_3d

    :cond_5c
    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method parseOr()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseAnd()Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const-string v1, "||"

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    return-object v0

    :cond_10
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseAnd()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-static {v1}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 v0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v0, 0x1

    :goto_24
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_4
.end method

.method parsePrimary()Ljava/lang/Object;
    .registers 7

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_ec

    iget-object v0, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const-string v1, "expected )"

    const/16 v2, 0x28

    const/16 v3, 0x29

    if-ne v0, v2, :cond_37

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseTernary()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    invoke-virtual {p0, v3}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v2

    if-eqz v2, :cond_31

    return-object v0

    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_37
    const/16 v4, 0x27

    if-eq v0, v4, :cond_e7

    const/16 v4, 0x22

    if-ne v0, v4, :cond_41

    goto/16 :goto_e7

    :cond_41
    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_e2

    const/16 v4, 0x2e

    if-ne v0, v4, :cond_69

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v4, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_69

    iget-object v0, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v4, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-eqz v0, :cond_69

    goto/16 :goto_e2

    :cond_69
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const-string v5, ""

    if-eqz v4, :cond_7c

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    return-object v5

    :cond_7c
    const-string v4, "true"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_87

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :cond_87
    const-string v4, "false"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    :cond_92
    const-string v4, "null"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9b

    return-object v5

    :cond_9b
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    invoke-virtual {p0, v2}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v2

    if-eqz v2, :cond_d6

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    invoke-virtual {p0, v3}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v4

    if-nez v4, :cond_d1

    :cond_b2
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseTernary()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v4, 0x2c

    invoke-virtual {p0, v4}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v4

    if-nez v4, :cond_b2

    invoke-virtual {p0, v3}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v3

    if-eqz v3, :cond_cb

    goto :goto_d1

    :cond_cb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d1
    :goto_d1
    # invokes: Lmpovl/engine/ContentExpr;->call(Ljava/lang/String;Ljava/util/List;)Ljava/lang/Object;
    invoke-static {v0, v2}, Lmpovl/engine/ContentExpr;->access$400(Ljava/lang/String;Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_d6
    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->vars:Ljava/util/Map;

    if-nez v1, :cond_db

    goto :goto_e1

    :cond_db
    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->vars:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_e1
    return-object v5

    :cond_e2
    :goto_e2
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseNumber()Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_e7
    :goto_e7
    invoke-virtual {p0, v0}, Lmpovl/engine/ContentExpr$Parser;->parseString(C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_ec
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "expected value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method parseString(C)Ljava/lang/String;
    .registers 6

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_b
    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v2, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_64

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, p1, :cond_24

    goto :goto_64

    :cond_24
    const/16 v2, 0x5c

    if-ne v1, v2, :cond_60

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v3, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_60

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x6e

    if-ne v1, v2, :cond_48

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5f

    :cond_48
    const/16 v2, 0x74

    if-ne v1, v2, :cond_52

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5f

    :cond_52
    const/16 v2, 0x72

    if-ne v1, v2, :cond_5c

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5f

    :cond_5c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5f
    goto :goto_63

    :cond_60
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_63
    goto :goto_b

    :cond_64
    :goto_64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method parseTernary()Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseOr()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v1, 0x3f

    invoke-virtual {p0, v1}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseTernary()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v2, 0x3a

    invoke-virtual {p0, v2}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseTernary()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_2a

    :cond_29
    move-object v1, v2

    :goto_2a
    return-object v1

    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "expected :"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_33
    return-object v0
.end method

.method parseUnary()Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->skip()V

    const/16 v0, 0x21

    invoke-virtual {p0, v0}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmpovl/engine/ContentExpr;->truth(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_1a
    const/16 v0, 0x2d

    invoke-virtual {p0, v0}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v0

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_32

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_32
    const/16 v0, 0x2b

    invoke-virtual {p0, v0}, Lmpovl/engine/ContentExpr$Parser;->match(C)Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parseUnary()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, v1, v2}, Lmpovl/engine/ContentExpr;->number(Ljava/lang/Object;D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_47
    invoke-virtual {p0}, Lmpovl/engine/ContentExpr$Parser;->parsePrimary()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method skip()V
    .registers 3

    nop

    :goto_1
    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    iget-object v1, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_20

    iget-object v0, p0, Lmpovl/engine/ContentExpr$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_20

    iget v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/ContentExpr$Parser;->pos:I

    goto :goto_1

    :cond_20
    return-void
.end method
