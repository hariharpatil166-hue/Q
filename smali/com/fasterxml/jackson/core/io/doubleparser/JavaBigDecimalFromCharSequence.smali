###### Class com.fasterxml.jackson.core.io.doubleparser.JavaBigDecimalFromCharSequence (com.fasterxml.jackson.core.io.doubleparser.JavaBigDecimalFromCharSequence)
.class final Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;
.super Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigDecimalParser;
.source "JavaBigDecimalFromCharSequence.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigDecimalParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parseBigDecimalString(Ljava/lang/CharSequence;II)Ljava/math/BigDecimal;
    .registers 30

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 39
    :try_start_4
    invoke-interface/range {p1 .. p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    move/from16 v3, p3

    .line 40
    invoke-static {v2, v1, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->checkBounds(III)I

    move-result v5

    .line 41
    invoke-static/range {p3 .. p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->hasManyDigits(I)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 42
    invoke-virtual/range {p0 .. p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->parseBigDecimalStringWithManyDigits(Ljava/lang/CharSequence;II)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 50
    :cond_19
    invoke-static {v0, v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v2

    const/16 v3, 0x2d

    const/4 v6, 0x1

    if-ne v2, v3, :cond_24

    move v9, v6

    goto :goto_25

    :cond_24
    const/4 v9, 0x0

    :goto_25
    const/16 v7, 0x2b

    if-nez v9, :cond_2e

    if-ne v2, v7, :cond_2c

    goto :goto_2e

    :cond_2c
    :goto_2c
    move v10, v1

    goto :goto_37

    :cond_2e
    :goto_2e
    add-int/lit8 v1, v1, 0x1

    .line 58
    invoke-static {v0, v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v2

    if-eqz v2, :cond_122

    goto :goto_2c

    :goto_37
    const/4 v1, -0x1

    move v8, v10

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    :goto_3c
    const-wide/16 v16, 0x30

    const-wide/16 v18, 0xa

    if-ge v8, v5, :cond_7b

    .line 67
    invoke-interface {v0, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 68
    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v20

    if-eqz v20, :cond_53

    mul-long v13, v13, v18

    int-to-long v11, v2

    add-long/2addr v13, v11

    sub-long v13, v13, v16

    goto :goto_79

    :cond_53
    const/16 v11, 0x2e

    if-ne v2, v11, :cond_7b

    if-ltz v1, :cond_5b

    move v1, v6

    goto :goto_5c

    :cond_5b
    const/4 v1, 0x0

    :goto_5c
    or-int/2addr v15, v1

    move v1, v8

    :goto_5e
    add-int/lit8 v11, v5, -0x4

    if-ge v1, v11, :cond_74

    add-int/lit8 v11, v1, 0x1

    .line 75
    invoke-static {v0, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseFourDigits(Ljava/lang/CharSequence;I)I

    move-result v11

    if-gez v11, :cond_6b

    goto :goto_74

    :cond_6b
    const-wide/16 v16, 0x2710

    mul-long v13, v13, v16

    int-to-long v11, v11

    add-long/2addr v13, v11

    add-int/lit8 v1, v1, 0x4

    goto :goto_5e

    :cond_74
    :goto_74
    move/from16 v25, v8

    move v8, v1

    move/from16 v1, v25

    :goto_79
    add-int/2addr v8, v6

    goto :goto_3c

    :cond_7b
    if-gez v1, :cond_83

    sub-int v1, v8, v10

    move v11, v8

    const-wide/16 v6, 0x0

    goto :goto_8f

    :cond_83
    sub-int v11, v8, v10

    sub-int/2addr v11, v6

    sub-int v12, v1, v8

    add-int/2addr v12, v6

    int-to-long v6, v12

    move/from16 v25, v11

    move v11, v1

    move/from16 v1, v25

    :goto_8f
    or-int/lit8 v2, v2, 0x20

    const/16 v12, 0x65

    if-ne v2, v12, :cond_ea

    add-int/lit8 v2, v8, 0x1

    .line 104
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v12

    if-ne v12, v3, :cond_9f

    const/4 v3, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v3, 0x0

    :goto_a0
    if-nez v3, :cond_a6

    const/16 v4, 0x2b

    if-ne v12, v4, :cond_ac

    :cond_a6
    add-int/lit8 v2, v8, 0x2

    .line 107
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v12

    .line 109
    :cond_ac
    invoke-static {v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v4

    const/16 v20, 0x1

    xor-int/lit8 v4, v4, 0x1

    or-int/2addr v15, v4

    const-wide/16 v21, 0x0

    :goto_b7
    const-wide/32 v23, 0x7fffffff

    cmp-long v4, v21, v23

    if-gez v4, :cond_ca

    mul-long v21, v21, v18

    move/from16 p2, v10

    move/from16 p3, v11

    int-to-long v10, v12

    add-long v21, v21, v10

    sub-long v21, v21, v16

    goto :goto_ce

    :cond_ca
    move/from16 p2, v10

    move/from16 p3, v11

    :goto_ce
    move-wide/from16 v10, v21

    const/4 v4, 0x1

    add-int/2addr v2, v4

    .line 115
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v12

    .line 116
    invoke-static {v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v20

    if-nez v20, :cond_e3

    if-eqz v3, :cond_df

    neg-long v10, v10

    :cond_df
    add-long/2addr v6, v10

    move-wide v10, v6

    move v12, v8

    goto :goto_f2

    :cond_e3
    move-wide/from16 v21, v10

    move/from16 v10, p2

    move/from16 v11, p3

    goto :goto_b7

    :cond_ea
    move/from16 p2, v10

    move/from16 p3, v11

    const/4 v4, 0x1

    move v12, v5

    move-wide v10, v6

    move v2, v8

    :goto_f2
    if-nez v1, :cond_f5

    goto :goto_f6

    :cond_f5
    const/4 v4, 0x0

    :goto_f6
    or-int v3, v15, v4

    move v4, v2

    move v6, v1

    move-wide v7, v10

    .line 125
    invoke-static/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->checkParsedBigDecimalBounds(ZIIIJ)V

    const/16 v2, 0x13

    if-ge v1, v2, :cond_110

    .line 127
    new-instance v0, Ljava/math/BigDecimal;

    if-eqz v9, :cond_107

    neg-long v13, v13

    :cond_107
    invoke-direct {v0, v13, v14}, Ljava/math/BigDecimal;-><init>(J)V

    long-to-int v1, v10

    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->scaleByPowerOfTen(I)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    :cond_110
    add-int/lit8 v5, p3, 0x1

    long-to-int v8, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move v6, v12

    move v7, v9

    .line 129
    invoke-virtual/range {v1 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->valueOfBigDecimalString(Ljava/lang/CharSequence;IIIIZI)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 60
    :cond_122
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12a
    .catch Ljava/lang/ArithmeticException; {:try_start_4 .. :try_end_12a} :catch_12a

    :catch_12a
    move-exception v0

    .line 131
    new-instance v1, Ljava/lang/NumberFormatException;

    const-string v2, "value exceeds limits"

    invoke-direct {v1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v1, v0}, Ljava/lang/NumberFormatException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 133
    throw v1
.end method

.method parseBigDecimalStringWithManyDigits(Ljava/lang/CharSequence;II)Ljava/math/BigDecimal;
    .registers 26

    move-object/from16 v1, p1

    move/from16 v0, p2

    add-int v4, v0, p3

    .line 150
    invoke-static {v1, v0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v2

    const/4 v3, 0x1

    const/16 v6, 0x2d

    if-ne v2, v6, :cond_11

    move v8, v3

    goto :goto_12

    :cond_11
    const/4 v8, 0x0

    :goto_12
    const/16 v7, 0x2b

    if-nez v8, :cond_18

    if-ne v2, v7, :cond_20

    :cond_18
    add-int/lit8 v0, v0, 0x1

    .line 157
    invoke-static {v1, v0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v2

    if-eqz v2, :cond_129

    :cond_20
    move v9, v0

    :goto_21
    add-int/lit8 v10, v4, -0x8

    if-ge v9, v10, :cond_2e

    .line 167
    invoke-static {v1, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightZeroes(Ljava/lang/CharSequence;I)Z

    move-result v11

    if-eqz v11, :cond_2e

    add-int/lit8 v9, v9, 0x8

    goto :goto_21

    :cond_2e
    :goto_2e
    const/16 v11, 0x30

    if-ge v9, v4, :cond_3b

    .line 170
    invoke-interface {v1, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v12

    if-ne v12, v11, :cond_3b

    add-int/lit8 v9, v9, 0x1

    goto :goto_2e

    :cond_3b
    move v12, v9

    :goto_3c
    if-ge v12, v10, :cond_47

    .line 175
    invoke-static {v1, v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightDigits(Ljava/lang/CharSequence;I)Z

    move-result v13

    if-eqz v13, :cond_47

    add-int/lit8 v12, v12, 0x8

    goto :goto_3c

    :cond_47
    :goto_47
    if-ge v12, v4, :cond_56

    .line 178
    invoke-interface {v1, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_56

    add-int/lit8 v12, v12, 0x1

    goto :goto_47

    :cond_56
    const/16 v13, 0x2e

    if-ne v2, v13, :cond_91

    add-int/lit8 v13, v12, 0x1

    :goto_5c
    if-ge v13, v10, :cond_67

    .line 184
    invoke-static {v1, v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightZeroes(Ljava/lang/CharSequence;I)Z

    move-result v14

    if-eqz v14, :cond_67

    add-int/lit8 v13, v13, 0x8

    goto :goto_5c

    :cond_67
    :goto_67
    if-ge v13, v4, :cond_72

    .line 187
    invoke-interface {v1, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-ne v14, v11, :cond_72

    add-int/lit8 v13, v13, 0x1

    goto :goto_67

    :cond_72
    move v11, v13

    :goto_73
    if-ge v11, v10, :cond_7e

    .line 192
    invoke-static {v1, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightDigits(Ljava/lang/CharSequence;I)Z

    move-result v14

    if-eqz v14, :cond_7e

    add-int/lit8 v11, v11, 0x8

    goto :goto_73

    :cond_7e
    :goto_7e
    if-ge v11, v4, :cond_8d

    .line 195
    invoke-interface {v1, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v10

    if-eqz v10, :cond_8d

    add-int/lit8 v11, v11, 0x1

    goto :goto_7e

    :cond_8d
    move v10, v13

    move v13, v12

    move v12, v11

    goto :goto_93

    :cond_91
    const/4 v13, -0x1

    move v10, v13

    :goto_93
    if-gez v13, :cond_9d

    sub-int v10, v12, v9

    move v5, v10

    move v10, v12

    move v13, v10

    const-wide/16 v14, 0x0

    goto :goto_ab

    :cond_9d
    if-ne v9, v13, :cond_a2

    sub-int v11, v12, v10

    goto :goto_a5

    :cond_a2
    sub-int v11, v12, v9

    sub-int/2addr v11, v3

    :goto_a5
    sub-int v16, v13, v12

    add-int/lit8 v5, v16, 0x1

    int-to-long v14, v5

    move v5, v11

    :goto_ab
    or-int/lit8 v2, v2, 0x20

    const/16 v11, 0x65

    if-ne v2, v11, :cond_106

    add-int/lit8 v2, v12, 0x1

    .line 220
    invoke-static {v1, v2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v11

    if-ne v11, v6, :cond_bb

    move v6, v3

    goto :goto_bc

    :cond_bb
    const/4 v6, 0x0

    :goto_bc
    if-nez v6, :cond_c0

    if-ne v11, v7, :cond_c6

    :cond_c0
    add-int/lit8 v2, v12, 0x2

    .line 223
    invoke-static {v1, v2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v11

    .line 225
    :cond_c6
    invoke-static {v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v7

    xor-int/2addr v7, v3

    const-wide/16 v16, 0x0

    :goto_cd
    const-wide/32 v18, 0x7fffffff

    cmp-long v18, v16, v18

    if-gez v18, :cond_e5

    const-wide/16 v18, 0xa

    mul-long v16, v16, v18

    move/from16 v18, v4

    int-to-long v3, v11

    add-long v16, v16, v3

    const-wide/16 v3, 0x30

    sub-long v16, v16, v3

    move-wide/from16 v3, v16

    const/4 v11, 0x1

    goto :goto_ea

    :cond_e5
    move/from16 v18, v4

    move v11, v3

    move-wide/from16 v3, v16

    :goto_ea
    add-int/2addr v2, v11

    move/from16 v11, v18

    .line 231
    invoke-static {v1, v2, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->charAt(Ljava/lang/CharSequence;II)C

    move-result v16

    .line 232
    invoke-static/range {v16 .. v16}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v17

    if-nez v17, :cond_fd

    if-eqz v6, :cond_fa

    neg-long v3, v3

    :cond_fa
    add-long/2addr v14, v3

    move v3, v2

    goto :goto_10a

    :cond_fd
    move-wide/from16 v20, v3

    move v4, v11

    move/from16 v11, v16

    const/4 v3, 0x1

    move-wide/from16 v16, v20

    goto :goto_cd

    :cond_106
    move v11, v4

    move v3, v12

    const/4 v7, 0x0

    move v12, v11

    :goto_10a
    if-ne v0, v13, :cond_111

    if-ne v13, v12, :cond_111

    const/16 v19, 0x1

    goto :goto_113

    :cond_111
    const/16 v19, 0x0

    :goto_113
    or-int v2, v7, v19

    move v4, v11

    move-wide v6, v14

    .line 241
    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->checkParsedBigDecimalBounds(ZIIIJ)V

    long-to-int v7, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v9

    move v3, v13

    move v4, v10

    move v5, v12

    move v6, v8

    .line 243
    invoke-virtual/range {v0 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharSequence;->valueOfBigDecimalString(Ljava/lang/CharSequence;IIIIZI)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 159
    :cond_129
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method valueOfBigDecimalString(Ljava/lang/CharSequence;IIIIZI)Ljava/math/BigDecimal;
    .registers 13

    sub-int v0, p5, p3

    add-int/lit8 v0, v0, -0x1

    sub-int v1, p5, p4

    sub-int v2, p3, p2

    const/16 v3, 0x190

    const/4 v4, 0x0

    if-lez v2, :cond_20

    if-le v2, v3, :cond_1b

    .line 285
    invoke-static {}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->createPowersOfTenFloor16Map()Ljava/util/NavigableMap;

    move-result-object v4

    .line 286
    invoke-static {v4, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->fillPowersOfNFloor16Recursive(Ljava/util/NavigableMap;II)V

    .line 287
    invoke-static {p1, p2, p3, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharSequence;->parseDigitsRecursive(Ljava/lang/CharSequence;IILjava/util/Map;I)Ljava/math/BigInteger;

    move-result-object p2

    goto :goto_22

    .line 289
    :cond_1b
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharSequence;->parseDigitsIterative(Ljava/lang/CharSequence;II)Ljava/math/BigInteger;

    move-result-object p2

    goto :goto_22

    .line 292
    :cond_20
    sget-object p2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_22
    if-lez v0, :cond_4c

    if-le v1, v3, :cond_34

    if-nez v4, :cond_2c

    .line 301
    invoke-static {}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->createPowersOfTenFloor16Map()Ljava/util/NavigableMap;

    move-result-object v4

    .line 303
    :cond_2c
    invoke-static {v4, p4, p5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->fillPowersOfNFloor16Recursive(Ljava/util/NavigableMap;II)V

    .line 304
    invoke-static {p1, p4, p5, v4, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharSequence;->parseDigitsRecursive(Ljava/lang/CharSequence;IILjava/util/Map;I)Ljava/math/BigInteger;

    move-result-object p1

    goto :goto_38

    .line 306
    :cond_34
    invoke-static {p1, p4, p5}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharSequence;->parseDigitsIterative(Ljava/lang/CharSequence;II)Ljava/math/BigInteger;

    move-result-object p1

    .line 308
    :goto_38
    invoke-virtual {p2}, Ljava/math/BigInteger;->signum()I

    move-result p3

    if-nez p3, :cond_3f

    goto :goto_4b

    .line 311
    :cond_3f
    invoke-static {v4, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->computePowerOfTen(Ljava/util/NavigableMap;I)Ljava/math/BigInteger;

    move-result-object p3

    .line 312
    invoke-static {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->multiply(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    :goto_4b
    move-object p2, p1

    .line 320
    :cond_4c
    new-instance p1, Ljava/math/BigDecimal;

    if-eqz p6, :cond_54

    invoke-virtual {p2}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p2

    :cond_54
    neg-int p3, p7

    invoke-direct {p1, p2, p3}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    return-object p1
.end method
