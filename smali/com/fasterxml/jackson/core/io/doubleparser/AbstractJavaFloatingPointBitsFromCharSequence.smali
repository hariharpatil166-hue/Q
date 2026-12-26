###### Class com.fasterxml.jackson.core.io.doubleparser.AbstractJavaFloatingPointBitsFromCharSequence (com.fasterxml.jackson.core.io.doubleparser.AbstractJavaFloatingPointBitsFromCharSequence)
.class abstract Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;
.super Lcom/fasterxml/jackson/core/io/doubleparser/AbstractFloatValueParser;
.source "AbstractJavaFloatingPointBitsFromCharSequence.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractFloatValueParser;-><init>()V

    return-void
.end method

.method private parseDecFloatLiteral(Ljava/lang/CharSequence;IIIZZ)J
    .registers 29

    move-object/from16 v1, p1

    move/from16 v3, p4

    const/4 v0, -0x1

    move/from16 v6, p2

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_b
    const-wide/16 v11, 0x30

    const-wide/16 v13, 0xa

    const/16 v15, 0x2e

    const/16 v16, 0x1

    if-ge v6, v3, :cond_31

    .line 79
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .line 80
    invoke-static {v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v17

    if-eqz v17, :cond_24

    mul-long/2addr v7, v13

    int-to-long v13, v9

    add-long/2addr v7, v13

    sub-long/2addr v7, v11

    goto :goto_2e

    :cond_24
    if-ne v9, v15, :cond_31

    if-ltz v0, :cond_29

    goto :goto_2b

    :cond_29
    const/16 v16, 0x0

    :goto_2b
    or-int v10, v10, v16

    move v0, v6

    :goto_2e
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    :cond_31
    if-gez v0, :cond_3a

    sub-int v0, v6, p2

    move v2, v0

    move v0, v6

    const/16 v18, 0x0

    goto :goto_44

    :cond_3a
    sub-int v17, v6, p2

    add-int/lit8 v17, v17, -0x1

    sub-int v18, v0, v6

    add-int/lit8 v18, v18, 0x1

    move/from16 v2, v17

    :goto_44
    or-int/lit8 v4, v9, 0x20

    const/16 v5, 0x65

    if-ne v4, v5, :cond_90

    add-int/lit8 v4, v6, 0x1

    .line 115
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    const/16 v9, 0x2d

    if-ne v5, v9, :cond_57

    move/from16 v19, v16

    goto :goto_59

    :cond_57
    const/16 v19, 0x0

    :goto_59
    if-nez v19, :cond_5f

    const/16 v9, 0x2b

    if-ne v5, v9, :cond_65

    :cond_5f
    add-int/lit8 v4, v6, 0x2

    .line 118
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    .line 120
    :cond_65
    invoke-static {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v9

    xor-int/lit8 v9, v9, 0x1

    or-int v20, v10, v9

    const/4 v9, 0x0

    :cond_6e
    const/16 v10, 0x400

    if-ge v9, v10, :cond_77

    mul-int/lit8 v9, v9, 0xa

    add-int/2addr v9, v5

    add-int/lit8 v9, v9, -0x30

    :cond_77
    add-int/lit8 v4, v4, 0x1

    .line 126
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    .line 127
    invoke-static {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v10

    if-nez v10, :cond_6e

    if-eqz v19, :cond_86

    neg-int v9, v9

    :cond_86
    add-int v18, v18, v9

    move/from16 v10, v20

    move/from16 v21, v9

    move v9, v5

    move/from16 v5, v21

    goto :goto_92

    :cond_90
    move v4, v6

    const/4 v5, 0x0

    :goto_92
    or-int/lit8 v9, v9, 0x22

    const/16 v11, 0x66

    if-ne v9, v11, :cond_9a

    add-int/lit8 v4, v4, 0x1

    .line 143
    :cond_9a
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->skipWhitespace(Ljava/lang/CharSequence;II)I

    move-result v4

    if-nez v10, :cond_f1

    if-lt v4, v3, :cond_f1

    if-nez p6, :cond_a6

    if-eqz v2, :cond_f1

    :cond_a6
    const/16 v4, 0x13

    if-le v2, v4, :cond_dd

    move/from16 v2, p2

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    :goto_af
    if-ge v2, v6, :cond_d0

    .line 157
    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    if-ne v9, v15, :cond_bc

    add-int/lit8 v4, v4, 0x1

    const-wide/16 v9, 0x30

    goto :goto_cd

    :cond_bc
    const-wide v10, 0xde0b6b3a7640000L

    .line 161
    invoke-static {v7, v8, v10, v11}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(JJ)I

    move-result v10

    if-gez v10, :cond_d0

    mul-long/2addr v7, v13

    int-to-long v9, v9

    add-long/2addr v7, v9

    const-wide/16 v9, 0x30

    sub-long/2addr v7, v9

    :goto_cd
    add-int/lit8 v2, v2, 0x1

    goto :goto_af

    :cond_d0
    if-ge v2, v6, :cond_d3

    goto :goto_d5

    :cond_d3
    const/16 v16, 0x0

    :goto_d5
    sub-int/2addr v0, v2

    add-int/2addr v0, v4

    add-int/2addr v0, v5

    move v9, v0

    move-wide v5, v7

    move/from16 v8, v16

    goto :goto_e0

    :cond_dd
    move-wide v5, v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_e0
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v7, v18

    .line 174
    invoke-virtual/range {v0 .. v9}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->valueOfFloatLiteral(Ljava/lang/CharSequence;IIZJIZI)J

    move-result-wide v0

    return-wide v0

    .line 146
    :cond_f1
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseHexFloatLiteral(Ljava/lang/CharSequence;IIIZ)J
    .registers 25

    move-object/from16 v1, p1

    move/from16 v3, p4

    const-wide/16 v4, 0x0

    const/4 v2, -0x1

    move/from16 v6, p2

    move-wide v7, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_c
    const/4 v11, 0x4

    const/4 v12, 0x1

    if-ge v6, v3, :cond_44

    .line 272
    invoke-interface {v1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .line 274
    invoke-static {v9}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->lookupHex(C)I

    move-result v13

    if-ltz v13, :cond_1e

    shl-long/2addr v7, v11

    int-to-long v13, v13

    or-long/2addr v7, v13

    goto :goto_42

    :cond_1e
    const/4 v14, -0x4

    if-ne v13, v14, :cond_44

    if-ltz v2, :cond_25

    move v2, v12

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    :goto_26
    or-int/2addr v10, v2

    move v2, v6

    :goto_28
    add-int/lit8 v11, v3, -0x8

    if-ge v2, v11, :cond_3d

    add-int/lit8 v11, v2, 0x1

    .line 281
    invoke-static {v1, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseEightHexDigits(Ljava/lang/CharSequence;I)J

    move-result-wide v13

    cmp-long v11, v13, v4

    if-ltz v11, :cond_3d

    const/16 v11, 0x20

    shl-long/2addr v7, v11

    add-long/2addr v7, v13

    add-int/lit8 v2, v2, 0x8

    goto :goto_28

    :cond_3d
    move/from16 v18, v6

    move v6, v2

    move/from16 v2, v18

    :goto_42
    add-int/2addr v6, v12

    goto :goto_c

    :cond_44
    const/16 v13, 0x400

    if-gez v2, :cond_4e

    sub-int v2, v6, p2

    move v14, v2

    move v2, v6

    const/4 v15, 0x0

    goto :goto_59

    :cond_4e
    sub-int v14, v6, p2

    sub-int/2addr v14, v12

    sub-int v15, v2, v6

    add-int/2addr v15, v12

    .line 299
    invoke-static {v15, v13}, Ljava/lang/Math;->min(II)I

    move-result v15

    mul-int/2addr v15, v11

    :goto_59
    or-int/lit8 v0, v9, 0x20

    const/16 v4, 0x70

    if-ne v0, v4, :cond_61

    move v0, v12

    goto :goto_62

    :cond_61
    const/4 v0, 0x0

    :goto_62
    if-eqz v0, :cond_a5

    add-int/lit8 v4, v6, 0x1

    .line 307
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    const/16 v9, 0x2d

    if-ne v5, v9, :cond_71

    move/from16 v16, v12

    goto :goto_73

    :cond_71
    const/16 v16, 0x0

    :goto_73
    if-nez v16, :cond_79

    const/16 v9, 0x2b

    if-ne v5, v9, :cond_7f

    :cond_79
    add-int/lit8 v4, v6, 0x2

    .line 310
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    .line 312
    :cond_7f
    invoke-static {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v9

    xor-int/2addr v9, v12

    or-int v17, v10, v9

    const/4 v9, 0x0

    :cond_87
    if-ge v9, v13, :cond_8e

    mul-int/lit8 v9, v9, 0xa

    add-int/2addr v9, v5

    add-int/lit8 v9, v9, -0x30

    :cond_8e
    add-int/2addr v4, v12

    .line 318
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v5

    .line 319
    invoke-static {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v10

    if-nez v10, :cond_87

    if-eqz v16, :cond_9c

    neg-int v9, v9

    :cond_9c
    add-int/2addr v15, v9

    move/from16 v10, v17

    move/from16 v18, v9

    move v9, v5

    move/from16 v5, v18

    goto :goto_a7

    :cond_a5
    move v4, v6

    const/4 v5, 0x0

    :goto_a7
    or-int/lit8 v9, v9, 0x22

    const/16 v13, 0x66

    if-ne v9, v13, :cond_af

    add-int/lit8 v4, v4, 0x1

    .line 335
    :cond_af
    invoke-static {v1, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->skipWhitespace(Ljava/lang/CharSequence;II)I

    move-result v4

    if-nez v10, :cond_107

    if-lt v4, v3, :cond_107

    if-eqz v14, :cond_107

    if-eqz v0, :cond_107

    const/16 v0, 0x10

    if-le v14, v0, :cond_ee

    move/from16 v0, p2

    const/4 v4, 0x0

    const-wide/16 v7, 0x0

    :goto_c4
    if-ge v0, v6, :cond_e4

    .line 349
    invoke-interface {v1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .line 351
    invoke-static {v9}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->lookupHex(C)I

    move-result v9

    if-ltz v9, :cond_df

    const-wide v13, 0xde0b6b3a7640000L

    .line 353
    invoke-static {v7, v8, v13, v14}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(JJ)I

    move-result v10

    if-gez v10, :cond_e4

    shl-long/2addr v7, v11

    int-to-long v9, v9

    or-long/2addr v7, v9

    goto :goto_e1

    :cond_df
    add-int/lit8 v4, v4, 0x1

    :goto_e1
    add-int/lit8 v0, v0, 0x1

    goto :goto_c4

    :cond_e4
    if-ge v0, v6, :cond_e7

    goto :goto_e8

    :cond_e7
    const/4 v12, 0x0

    :goto_e8
    move/from16 v18, v4

    move v4, v0

    move/from16 v0, v18

    goto :goto_f0

    :cond_ee
    const/4 v0, 0x0

    const/4 v12, 0x0

    :goto_f0
    sub-int/2addr v2, v4

    add-int/2addr v2, v0

    mul-int/2addr v2, v11

    add-int v9, v2, v5

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    move-wide v5, v7

    move v7, v15

    move v8, v12

    .line 367
    invoke-virtual/range {v0 .. v9}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->valueOfHexLiteral(Ljava/lang/CharSequence;IIZJIZI)J

    move-result-wide v0

    return-wide v0

    .line 339
    :cond_107
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseNaNOrInfinity(Ljava/lang/CharSequence;IIZ)J
    .registers 9

    .line 373
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x4e

    if-ne v0, v1, :cond_29

    add-int/lit8 p4, p2, 0x2

    if-ge p4, p3, :cond_89

    add-int/lit8 v0, p2, 0x1

    .line 376
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v2, 0x61

    if-ne v0, v2, :cond_89

    .line 377
    invoke-interface {p1, p4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p4

    if-ne p4, v1, :cond_89

    add-int/lit8 p2, p2, 0x3

    .line 379
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->skipWhitespace(Ljava/lang/CharSequence;II)I

    move-result p1

    if-ne p1, p3, :cond_89

    .line 381
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->nan()J

    move-result-wide p1

    return-wide p1

    :cond_29
    add-int/lit8 v0, p2, 0x7

    if-ge v0, p3, :cond_89

    .line 386
    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x49

    if-ne v1, v2, :cond_89

    add-int/lit8 v1, p2, 0x1

    .line 387
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x6e

    if-ne v1, v2, :cond_89

    add-int/lit8 v1, p2, 0x2

    .line 388
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x66

    if-ne v1, v3, :cond_89

    add-int/lit8 v1, p2, 0x3

    .line 389
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v3, 0x69

    if-ne v1, v3, :cond_89

    add-int/lit8 v1, p2, 0x4

    .line 390
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_89

    add-int/lit8 v1, p2, 0x5

    .line 391
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    if-ne v1, v3, :cond_89

    add-int/lit8 v1, p2, 0x6

    .line 392
    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x74

    if-ne v1, v2, :cond_89

    .line 393
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x79

    if-ne v0, v1, :cond_89

    add-int/lit8 p2, p2, 0x8

    .line 395
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->skipWhitespace(Ljava/lang/CharSequence;II)I

    move-result p1

    if-ne p1, p3, :cond_89

    if-eqz p4, :cond_84

    .line 397
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->negativeInfinity()J

    move-result-wide p1

    goto :goto_88

    :cond_84
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->positiveInfinity()J

    move-result-wide p1

    :goto_88
    return-wide p1

    .line 401
    :cond_89
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string p2, "illegal syntax"

    invoke-direct {p1, p2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static skipWhitespace(Ljava/lang/CharSequence;II)I
    .registers 5

    :goto_0
    if-ge p1, p2, :cond_d

    .line 28
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_d

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_d
    return p1
.end method


# virtual methods
.method abstract nan()J
.end method

.method abstract negativeInfinity()J
.end method

.method public final parseFloatingPointLiteral(Ljava/lang/CharSequence;II)J
    .registers 12

    .line 197
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {v0, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->checkBounds(III)I

    move-result v5

    .line 201
    invoke-static {p1, p2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->skipWhitespace(Ljava/lang/CharSequence;II)I

    move-result p3

    .line 202
    const-string v0, "illegal syntax"

    if-eq p3, v5, :cond_64

    .line 205
    invoke-interface {p1, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v2, :cond_1c

    move v6, v4

    goto :goto_1d

    :cond_1c
    move v6, v3

    :goto_1d
    if-nez v6, :cond_23

    const/16 v2, 0x2b

    if-ne v1, v2, :cond_2b

    :cond_23
    add-int/lit8 p3, p3, 0x1

    .line 211
    invoke-static {p1, p3, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v1

    if-eqz v1, :cond_5e

    :cond_2b
    const/16 v0, 0x49

    if-lt v1, v0, :cond_34

    .line 220
    invoke-direct {p0, p1, p3, v5, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->parseNaNOrInfinity(Ljava/lang/CharSequence;IIZ)J

    move-result-wide p1

    return-wide p1

    :cond_34
    const/16 v0, 0x30

    if-ne v1, v0, :cond_3a

    move v7, v4

    goto :goto_3b

    :cond_3a
    move v7, v3

    :goto_3b
    if-eqz v7, :cond_55

    add-int/lit8 v0, p3, 0x1

    .line 227
    invoke-static {p1, v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v1

    or-int/lit8 v1, v1, 0x20

    const/16 v2, 0x78

    if-ne v1, v2, :cond_53

    add-int/lit8 v3, p3, 0x2

    move-object v1, p0

    move-object v2, p1

    move v4, p2

    .line 229
    invoke-direct/range {v1 .. v6}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->parseHexFloatLiteral(Ljava/lang/CharSequence;IIIZ)J

    move-result-wide p1

    return-wide p1

    :cond_53
    move v3, v0

    goto :goto_56

    :cond_55
    move v3, p3

    :goto_56
    move-object v1, p0

    move-object v2, p1

    move v4, p2

    .line 233
    invoke-direct/range {v1 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractJavaFloatingPointBitsFromCharSequence;->parseDecFloatLiteral(Ljava/lang/CharSequence;IIIZZ)J

    move-result-wide p1

    return-wide p1

    .line 213
    :cond_5e
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 203
    :cond_64
    new-instance p1, Ljava/lang/NumberFormatException;

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method abstract positiveInfinity()J
.end method

.method abstract valueOfFloatLiteral(Ljava/lang/CharSequence;IIZJIZI)J
.end method

.method abstract valueOfHexLiteral(Ljava/lang/CharSequence;IIZJIZI)J
.end method
