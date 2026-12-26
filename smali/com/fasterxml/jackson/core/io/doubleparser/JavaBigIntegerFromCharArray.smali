###### Class com.fasterxml.jackson.core.io.doubleparser.JavaBigIntegerFromCharArray (com.fasterxml.jackson.core.io.doubleparser.JavaBigIntegerFromCharArray)
.class Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;
.super Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigIntegerParser;
.source "JavaBigIntegerFromCharArray.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigIntegerParser;-><init>()V

    return-void
.end method

.method private parseDecDigits([CIIZ)Ljava/math/BigInteger;
    .registers 13

    sub-int v0, p3, p2

    .line 54
    invoke-static {v0}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->hasManyDigits(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->parseManyDecDigits([CIIZ)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    :cond_d
    and-int/lit8 v0, v0, 0x7

    add-int/2addr v0, p2

    .line 58
    invoke-static {p1, p2, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseUpTo7Digits([CII)I

    move-result p2

    int-to-long v1, p2

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz p2, :cond_1f

    move p2, v3

    goto :goto_20

    :cond_1f
    move p2, v4

    :goto_20
    if-ge v0, p3, :cond_35

    .line 61
    invoke-static {p1, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseEightDigits([CI)I

    move-result v5

    if-ltz v5, :cond_2a

    move v6, v3

    goto :goto_2b

    :cond_2a
    move v6, v4

    :goto_2b
    and-int/2addr p2, v6

    const-wide/32 v6, 0x5f5e100

    mul-long/2addr v1, v6

    int-to-long v5, v5

    add-long/2addr v1, v5

    add-int/lit8 v0, v0, 0x8

    goto :goto_20

    :cond_35
    if-eqz p2, :cond_3f

    if-eqz p4, :cond_3a

    neg-long v1, v1

    .line 68
    :cond_3a
    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    .line 66
    :cond_3f
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string p2, "illegal syntax"

    invoke-direct {p1, p2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private parseHexDigits([CIIZ)Ljava/math/BigInteger;
    .registers 16

    .line 72
    invoke-direct {p0, p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->skipZeroes([CII)I

    move-result p2

    sub-int v0, p3, p2

    if-gtz v0, :cond_b

    .line 75
    sget-object p1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p1

    .line 77
    :cond_b
    invoke-static {v0}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->checkHexBigIntegerBounds(I)V

    add-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    shr-int/2addr v1, v2

    add-int/2addr v1, v2

    .line 78
    new-array v1, v1, [B

    and-int/2addr v0, v2

    const/4 v3, 0x0

    if-eqz v0, :cond_2e

    add-int/lit8 v0, p2, 0x1

    .line 83
    aget-char p2, p1, p2

    .line 84
    invoke-static {p2}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->lookupHex(C)I

    move-result p2

    int-to-byte v4, p2

    .line 85
    aput-byte v4, v1, v2

    if-gez p2, :cond_28

    move p2, v2

    goto :goto_29

    :cond_28
    move p2, v3

    :goto_29
    const/4 v4, 0x2

    move v10, v0

    move v0, p2

    move p2, v10

    goto :goto_30

    :cond_2e
    move v4, v2

    move v0, v3

    :goto_30
    sub-int v5, p3, p2

    and-int/lit8 v5, v5, 0x7

    add-int/2addr v5, p2

    :goto_35
    if-ge p2, v5, :cond_5a

    .line 90
    aget-char v6, p1, p2

    add-int/lit8 v7, p2, 0x1

    .line 91
    aget-char v7, p1, v7

    .line 92
    invoke-static {v6}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->lookupHex(C)I

    move-result v6

    .line 93
    invoke-static {v7}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->lookupHex(C)I

    move-result v7

    add-int/lit8 v8, v4, 0x1

    shl-int/lit8 v9, v6, 0x4

    or-int/2addr v9, v7

    int-to-byte v9, v9

    .line 94
    aput-byte v9, v1, v4

    if-ltz v6, :cond_54

    if-gez v7, :cond_52

    goto :goto_54

    :cond_52
    move v4, v3

    goto :goto_55

    :cond_54
    :goto_54
    move v4, v2

    :goto_55
    or-int/2addr v0, v4

    add-int/lit8 p2, p2, 0x2

    move v4, v8

    goto :goto_35

    :cond_5a
    :goto_5a
    if-ge p2, p3, :cond_73

    .line 98
    invoke-static {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseEightHexDigits([CI)J

    move-result-wide v5

    long-to-int v7, v5

    .line 99
    invoke-static {v1, v4, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->writeIntBE([BII)V

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-gez v5, :cond_6c

    move v5, v2

    goto :goto_6d

    :cond_6c
    move v5, v3

    :goto_6d
    or-int/2addr v0, v5

    add-int/lit8 p2, p2, 0x8

    add-int/lit8 v4, v4, 0x4

    goto :goto_5a

    :cond_73
    if-nez v0, :cond_81

    .line 105
    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, v1}, Ljava/math/BigInteger;-><init>([B)V

    if-eqz p4, :cond_80

    .line 106
    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    :cond_80
    return-object p1

    .line 103
    :cond_81
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string p2, "illegal syntax"

    invoke-direct {p1, p2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private parseManyDecDigits([CIIZ)Ljava/math/BigInteger;
    .registers 7

    .line 110
    invoke-direct {p0, p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->skipZeroes([CII)I

    move-result p2

    sub-int v0, p3, p2

    .line 112
    invoke-static {v0}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->checkDecBigIntegerBounds(I)V

    .line 113
    invoke-static {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->fillPowersOf10Floor16(II)Ljava/util/NavigableMap;

    move-result-object v0

    const/16 v1, 0x190

    .line 114
    invoke-static {p1, p2, p3, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharArray;->parseDigitsRecursive([CIILjava/util/Map;I)Ljava/math/BigInteger;

    move-result-object p1

    if-eqz p4, :cond_19

    .line 115
    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    :cond_19
    return-object p1
.end method

.method private skipZeroes([CII)I
    .registers 6

    :goto_0
    add-int/lit8 v0, p3, -0x8

    if-ge p2, v0, :cond_d

    .line 119
    invoke-static {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightZeroes([CI)Z

    move-result v0

    if-eqz v0, :cond_d

    add-int/lit8 p2, p2, 0x8

    goto :goto_0

    :cond_d
    :goto_d
    if-ge p2, p3, :cond_18

    .line 122
    aget-char v0, p1, p2

    const/16 v1, 0x30

    if-ne v0, v1, :cond_18

    add-int/lit8 p2, p2, 0x1

    goto :goto_d

    :cond_18
    return p2
.end method


# virtual methods
.method public parseBigIntegerString([CIII)Ljava/math/BigInteger;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 23
    :try_start_0
    array-length v0, p1

    invoke-static {v0, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractNumberParser;->checkBounds(III)I

    move-result v0

    .line 28
    aget-char v1, p1, p2

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_d

    const/4 v2, 0x1

    goto :goto_e

    :cond_d
    const/4 v2, 0x0

    :goto_e
    if-nez v2, :cond_17

    const/16 v3, 0x2b

    if-ne v1, v3, :cond_15

    goto :goto_17

    :cond_15
    move v1, p2

    goto :goto_1f

    :cond_17
    :goto_17
    add-int/lit8 v1, p2, 0x1

    .line 31
    invoke-static {p1, v1, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->charAt([CII)C

    move-result v3

    if-eqz v3, :cond_3c

    :goto_1f
    const/16 v3, 0xa

    if-eq p4, v3, :cond_37

    const/16 v3, 0x10

    if-eq p4, v3, :cond_32

    .line 43
    new-instance v0, Ljava/math/BigInteger;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-direct {v0, v1, p4}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    return-object v0

    .line 41
    :cond_32
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->parseHexDigits([CIIZ)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    .line 39
    :cond_37
    invoke-direct {p0, p1, v1, v0, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigIntegerFromCharArray;->parseDecDigits([CIIZ)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    .line 33
    :cond_3c
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string p2, "illegal syntax"

    invoke-direct {p1, p2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_44
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_44} :catch_44

    :catch_44
    move-exception p1

    .line 46
    new-instance p2, Ljava/lang/NumberFormatException;

    const-string p3, "value exceeds limits"

    invoke-direct {p2, p3}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    .line 47
    invoke-virtual {p2, p1}, Ljava/lang/NumberFormatException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 48
    throw p2
.end method
