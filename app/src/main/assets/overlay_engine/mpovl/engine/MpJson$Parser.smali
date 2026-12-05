.class final Lmpovl/engine/MpJson$Parser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmpovl/engine/MpJson;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Parser"
.end annotation


# instance fields
.field private i:I

.field private final s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lmpovl/engine/MpJson$Parser;)I
    .registers 1

    iget p0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return p0
.end method

.method private array()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v1, 0x5d

    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_1d

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return-object v0

    :cond_1d
    :goto_1d
    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->value()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v2, 0x2c

    invoke-direct {p0, v2}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_36

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_1d

    :cond_36
    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v1

    if-eqz v1, :cond_43

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return-object v0

    :cond_43
    const-string v0, "Expected \',\' or \']\'"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method private err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 4

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " at "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private literal(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_14

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return-object p2

    :cond_14
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Expected "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p1

    throw p1
.end method

.method private number()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    const/16 v1, 0x2d

    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_10

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v2, v3

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    :cond_10
    :goto_10
    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v4, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_2e

    iget-object v2, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v4, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v2, v3

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_10

    :cond_2e
    nop

    const/16 v2, 0x2e

    invoke-direct {p0, v2}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_5d

    nop

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v2, v3

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    :goto_3d
    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v4, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_5b

    iget-object v2, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v4, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isDigit(C)Z

    move-result v2

    if-eqz v2, :cond_5b

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v2, v3

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_3d

    :cond_5b
    move v2, v3

    goto :goto_5e

    :cond_5d
    const/4 v2, 0x0

    :goto_5e
    const/16 v4, 0x65

    invoke-direct {p0, v4}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v4

    if-nez v4, :cond_71

    const/16 v4, 0x45

    invoke-direct {p0, v4}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v4

    if-eqz v4, :cond_6f

    goto :goto_71

    :cond_6f
    move v3, v2

    goto :goto_a8

    :cond_71
    :goto_71
    nop

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v2, v3

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    const/16 v2, 0x2b

    invoke-direct {p0, v2}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-nez v2, :cond_85

    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v1

    if-eqz v1, :cond_8a

    :cond_85
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v1, v3

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    :cond_8a
    :goto_8a
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v2, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_a8

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_a8

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/2addr v1, v3

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_8a

    :cond_a8
    :goto_a8
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    if-eq v0, v1, :cond_c8

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_bb

    :try_start_b6
    invoke-static {v0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    :cond_bb
    invoke-static {v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0
    :try_end_bf
    .catch Ljava/lang/NumberFormatException; {:try_start_b6 .. :try_end_bf} :catch_c0

    return-object v0

    :catch_c0
    move-exception v0

    const-string v0, "Bad number"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_c8
    const-string v0, "Expected value"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method private object()Ljava/util/Map;
    .registers 5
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

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v1, 0x7d

    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_1d

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return-object v0

    :cond_1d
    :goto_1d
    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v2, 0x22

    invoke-direct {p0, v2}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_71

    invoke-direct {p0}, Lmpovl/engine/MpJson$Parser;->string()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v3, 0x3a

    invoke-direct {p0, v3}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v3

    if-eqz v3, :cond_6a

    iget v3, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->value()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    const/16 v2, 0x2c

    invoke-direct {p0, v2}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v2

    if-eqz v2, :cond_56

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_1d

    :cond_56
    invoke-direct {p0, v1}, Lmpovl/engine/MpJson$Parser;->peek(C)Z

    move-result v1

    if-eqz v1, :cond_63

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    return-object v0

    :cond_63
    const-string v0, "Expected \',\' or \'}\'"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_6a
    const-string v0, "Expected \':\'"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_71
    const-string v0, "Expected key"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method private peek(C)Z
    .registers 4

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_16

    iget-object v0, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method private string()Ljava/lang/String;
    .registers 8

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_b
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v2, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_b5

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x22

    if-ne v1, v2, :cond_2a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2a
    const/16 v3, 0x5c

    if-eq v1, v3, :cond_32

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_32
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v4, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "Bad escape"

    if-ge v1, v4, :cond_b0

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v4, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    sparse-switch v1, :sswitch_data_bc

    invoke-direct {p0, v5}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :sswitch_52
    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_7b

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v2, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget v3, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v3, v3, 0x4

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x10

    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_ae

    :cond_7b
    const-string v0, "Bad unicode escape"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :sswitch_82
    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_88
    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_8e
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_94
    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_9a
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_a0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_a4
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ae

    :sswitch_aa
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    nop

    :goto_ae
    goto/16 :goto_b

    :cond_b0
    invoke-direct {p0, v5}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :cond_b5
    const-string v0, "Unterminated string"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0

    :sswitch_data_bc
    .sparse-switch
        0x22 -> :sswitch_aa
        0x2f -> :sswitch_a4
        0x5c -> :sswitch_a0
        0x62 -> :sswitch_9a
        0x66 -> :sswitch_94
        0x6e -> :sswitch_8e
        0x72 -> :sswitch_88
        0x74 -> :sswitch_82
        0x75 -> :sswitch_52
    .end sparse-switch
.end method


# virtual methods
.method value()Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lmpovl/engine/MpJson$Parser;->ws()V

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_5b

    iget-object v0, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_1e

    invoke-direct {p0}, Lmpovl/engine/MpJson$Parser;->object()Ljava/util/Map;

    move-result-object v0

    return-object v0

    :cond_1e
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_27

    invoke-direct {p0}, Lmpovl/engine/MpJson$Parser;->array()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_27
    const/16 v1, 0x22

    if-ne v0, v1, :cond_30

    invoke-direct {p0}, Lmpovl/engine/MpJson$Parser;->string()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_30
    const/16 v1, 0x74

    if-ne v0, v1, :cond_3d

    const-string v0, "true"

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {p0, v0, v1}, Lmpovl/engine/MpJson$Parser;->literal(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_3d
    const/16 v1, 0x66

    if-ne v0, v1, :cond_4a

    const-string v0, "false"

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p0, v0, v1}, Lmpovl/engine/MpJson$Parser;->literal(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_4a
    const/16 v1, 0x6e

    if-ne v0, v1, :cond_56

    const-string v0, "null"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lmpovl/engine/MpJson$Parser;->literal(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_56
    invoke-direct {p0}, Lmpovl/engine/MpJson$Parser;->number()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_5b
    const-string v0, "Unexpected end"

    invoke-direct {p0, v0}, Lmpovl/engine/MpJson$Parser;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method ws()V
    .registers 3

    nop

    :goto_1
    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    iget-object v1, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_20

    iget-object v0, p0, Lmpovl/engine/MpJson$Parser;->s:Ljava/lang/String;

    iget v1, p0, Lmpovl/engine/MpJson$Parser;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_20

    iget v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lmpovl/engine/MpJson$Parser;->i:I

    goto :goto_1

    :cond_20
    return-void
.end method
