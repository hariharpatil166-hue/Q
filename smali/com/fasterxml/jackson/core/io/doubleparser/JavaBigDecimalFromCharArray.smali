###### Class com.fasterxml.jackson.core.io.doubleparser.JavaBigDecimalFromCharArray (com.fasterxml.jackson.core.io.doubleparser.JavaBigDecimalFromCharArray)
.class final Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;
.super Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigDecimalParser;
.source "JavaBigDecimalFromCharArray.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigDecimalParser;-><init>()V

    return-void
.end method


# virtual methods
.method public parseBigDecimalString([CII)Ljava/math/BigDecimal;
    .registers 30

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 38
    :try_start_4
    array-length v2, v0

    move/from16 v3, p3

    invoke-static {v2, v1, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->checkBounds(III)I

    move-result v5

    .line 39
    invoke-static/range {p3 .. p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->hasManyDigits(I)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 40
    invoke-virtual/range {p0 .. p3}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->parseBigDecimalStringWithManyDigits([CII)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 48
    :cond_16
    invoke-static {v0, v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v2

    const/16 v3, 0x2d

    const/4 v6, 0x1

    if-ne v2, v3, :cond_21

    move v9, v6

    goto :goto_22

    :cond_21
    const/4 v9, 0x0

    :goto_22
    const/16 v7, 0x2b

    if-nez v9, :cond_2b

    if-ne v2, v7, :cond_29

    goto :goto_2b

    :cond_29
    :goto_29
    move v10, v1

    goto :goto_34

    :cond_2b
    :goto_2b
    add-int/lit8 v1, v1, 0x1

    .line 56
    invoke-static {v0, v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v2

    if-eqz v2, :cond_11d

    goto :goto_29

    :goto_34
    const/4 v1, -0x1

    move v8, v10

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    :goto_39
    const-wide/16 v16, 0x30

    const-wide/16 v18, 0xa

    if-ge v8, v5, :cond_76

    .line 65
    aget-char v2, v0, v8

    .line 66
    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v20

    if-eqz v20, :cond_4e

    mul-long v13, v13, v18

    int-to-long v11, v2

    add-long/2addr v13, v11

    sub-long v13, v13, v16

    goto :goto_74

    :cond_4e
    const/16 v11, 0x2e

    if-ne v2, v11, :cond_76

    if-ltz v1, :cond_56

    move v1, v6

    goto :goto_57

    :cond_56
    const/4 v1, 0x0

    :goto_57
    or-int/2addr v15, v1

    move v1, v8

    :goto_59
    add-int/lit8 v11, v5, -0x4

    if-ge v1, v11, :cond_6f

    add-int/lit8 v11, v1, 0x1

    .line 73
    invoke-static {v0, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->tryToParseFourDigits([CI)I

    move-result v11

    if-gez v11, :cond_66

    goto :goto_6f

    :cond_66
    const-wide/16 v16, 0x2710

    mul-long v13, v13, v16

    int-to-long v11, v11

    add-long/2addr v13, v11

    add-int/lit8 v1, v1, 0x4

    goto :goto_59

    :cond_6f
    :goto_6f
    move/from16 v25, v8

    move v8, v1

    move/from16 v1, v25

    :goto_74
    add-int/2addr v8, v6

    goto :goto_39

    :cond_76
    if-gez v1, :cond_7e

    sub-int v1, v8, v10

    move v11, v8

    const-wide/16 v6, 0x0

    goto :goto_8a

    :cond_7e
    sub-int v11, v8, v10

    sub-int/2addr v11, v6

    sub-int v12, v1, v8

    add-int/2addr v12, v6

    int-to-long v6, v12

    move/from16 v25, v11

    move v11, v1

    move/from16 v1, v25

    :goto_8a
    or-int/lit8 v2, v2, 0x20

    const/16 v12, 0x65

    if-ne v2, v12, :cond_e5

    add-int/lit8 v2, v8, 0x1

    .line 102
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v12

    if-ne v12, v3, :cond_9a

    const/4 v3, 0x1

    goto :goto_9b

    :cond_9a
    const/4 v3, 0x0

    :goto_9b
    if-nez v3, :cond_a1

    const/16 v4, 0x2b

    if-ne v12, v4, :cond_a7

    :cond_a1
    add-int/lit8 v2, v8, 0x2

    .line 105
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v12

    .line 107
    :cond_a7
    invoke-static {v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v4

    const/16 v20, 0x1

    xor-int/lit8 v4, v4, 0x1

    or-int/2addr v15, v4

    const-wide/16 v21, 0x0

    :goto_b2
    const-wide/32 v23, 0x7fffffff

    cmp-long v4, v21, v23

    if-gez v4, :cond_c5

    mul-long v21, v21, v18

    move/from16 p2, v10

    move/from16 p3, v11

    int-to-long v10, v12

    add-long v21, v21, v10

    sub-long v21, v21, v16

    goto :goto_c9

    :cond_c5
    move/from16 p2, v10

    move/from16 p3, v11

    :goto_c9
    move-wide/from16 v10, v21

    const/4 v4, 0x1

    add-int/2addr v2, v4

    .line 113
    invoke-static {v0, v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v12

    .line 114
    invoke-static {v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v20

    if-nez v20, :cond_de

    if-eqz v3, :cond_da

    neg-long v10, v10

    :cond_da
    add-long/2addr v6, v10

    move-wide v10, v6

    move v12, v8

    goto :goto_ed

    :cond_de
    move-wide/from16 v21, v10

    move/from16 v10, p2

    move/from16 v11, p3

    goto :goto_b2

    :cond_e5
    move/from16 p2, v10

    move/from16 p3, v11

    const/4 v4, 0x1

    move v12, v5

    move-wide v10, v6

    move v2, v8

    :goto_ed
    if-nez v1, :cond_f0

    goto :goto_f1

    :cond_f0
    const/4 v4, 0x0

    :goto_f1
    or-int v3, v15, v4

    move v4, v2

    move v6, v1

    move-wide v7, v10

    .line 123
    invoke-static/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->checkParsedBigDecimalBounds(ZIIIJ)V

    const/16 v2, 0x13

    if-ge v1, v2, :cond_10b

    .line 125
    new-instance v0, Ljava/math/BigDecimal;

    if-eqz v9, :cond_102

    neg-long v13, v13

    :cond_102
    invoke-direct {v0, v13, v14}, Ljava/math/BigDecimal;-><init>(J)V

    long-to-int v1, v10

    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->scaleByPowerOfTen(I)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    :cond_10b
    add-int/lit8 v5, p3, 0x1

    long-to-int v8, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move v6, v12

    move v7, v9

    .line 127
    invoke-virtual/range {v1 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->valueOfBigDecimalString([CIIIIZI)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 58
    :cond_11d
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_125
    .catch Ljava/lang/ArithmeticException; {:try_start_4 .. :try_end_125} :catch_125

    :catch_125
    move-exception v0

    .line 129
    new-instance v1, Ljava/lang/NumberFormatException;

    const-string v2, "value exceeds limits"

    invoke-direct {v1, v2}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    .line 130
    invoke-virtual {v1, v0}, Ljava/lang/NumberFormatException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 131
    throw v1
.end method

.method parseBigDecimalStringWithManyDigits([CII)Ljava/math/BigDecimal;
    .registers 26

    move-object/from16 v1, p1

    move/from16 v0, p2

    add-int v4, v0, p3

    .line 147
    invoke-static {v1, v0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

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

    .line 154
    invoke-static {v1, v0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v2

    if-eqz v2, :cond_127

    :cond_20
    add-int/lit8 v9, v4, -0x8

    const/high16 v10, 0x40000000    # 2.0f

    .line 163
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    move v10, v0

    :goto_29
    if-ge v10, v9, :cond_34

    .line 164
    invoke-static {v1, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightZeroes([CI)Z

    move-result v11

    if-eqz v11, :cond_34

    add-int/lit8 v10, v10, 0x8

    goto :goto_29

    :cond_34
    :goto_34
    const/16 v11, 0x30

    if-ge v10, v4, :cond_3f

    .line 167
    aget-char v12, v1, v10

    if-ne v12, v11, :cond_3f

    add-int/lit8 v10, v10, 0x1

    goto :goto_34

    :cond_3f
    move v12, v10

    :goto_40
    if-ge v12, v9, :cond_4b

    .line 172
    invoke-static {v1, v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightDigits([CI)Z

    move-result v13

    if-eqz v13, :cond_4b

    add-int/lit8 v12, v12, 0x8

    goto :goto_40

    :cond_4b
    :goto_4b
    if-ge v12, v4, :cond_58

    .line 175
    aget-char v2, v1, v12

    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_58

    add-int/lit8 v12, v12, 0x1

    goto :goto_4b

    :cond_58
    const/16 v13, 0x2e

    if-ne v2, v13, :cond_8f

    add-int/lit8 v13, v12, 0x1

    :goto_5e
    if-ge v13, v9, :cond_69

    .line 181
    invoke-static {v1, v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightZeroes([CI)Z

    move-result v14

    if-eqz v14, :cond_69

    add-int/lit8 v13, v13, 0x8

    goto :goto_5e

    :cond_69
    :goto_69
    if-ge v13, v4, :cond_72

    .line 184
    aget-char v14, v1, v13

    if-ne v14, v11, :cond_72

    add-int/lit8 v13, v13, 0x1

    goto :goto_69

    :cond_72
    move v11, v13

    :goto_73
    if-ge v11, v9, :cond_7e

    .line 189
    invoke-static {v1, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isEightDigits([CI)Z

    move-result v14

    if-eqz v14, :cond_7e

    add-int/lit8 v11, v11, 0x8

    goto :goto_73

    :cond_7e
    :goto_7e
    if-ge v11, v4, :cond_8b

    .line 192
    aget-char v2, v1, v11

    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v9

    if-eqz v9, :cond_8b

    add-int/lit8 v11, v11, 0x1

    goto :goto_7e

    :cond_8b
    move v9, v13

    move v13, v12

    move v12, v11

    goto :goto_91

    :cond_8f
    const/4 v13, -0x1

    move v9, v13

    :goto_91
    if-gez v13, :cond_9b

    sub-int v9, v12, v10

    move v5, v9

    move v9, v12

    move v13, v9

    const-wide/16 v14, 0x0

    goto :goto_a9

    :cond_9b
    if-ne v10, v13, :cond_a0

    sub-int v11, v12, v9

    goto :goto_a3

    :cond_a0
    sub-int v11, v12, v10

    sub-int/2addr v11, v3

    :goto_a3
    sub-int v16, v13, v12

    add-int/lit8 v5, v16, 0x1

    int-to-long v14, v5

    move v5, v11

    :goto_a9
    or-int/lit8 v2, v2, 0x20

    const/16 v11, 0x65

    if-ne v2, v11, :cond_104

    add-int/lit8 v2, v12, 0x1

    .line 217
    invoke-static {v1, v2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v11

    if-ne v11, v6, :cond_b9

    move v6, v3

    goto :goto_ba

    :cond_b9
    const/4 v6, 0x0

    :goto_ba
    if-nez v6, :cond_be

    if-ne v11, v7, :cond_c4

    :cond_be
    add-int/lit8 v2, v12, 0x2

    .line 220
    invoke-static {v1, v2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v11

    .line 222
    :cond_c4
    invoke-static {v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v7

    xor-int/2addr v7, v3

    const-wide/16 v16, 0x0

    :goto_cb
    const-wide/32 v18, 0x7fffffff

    cmp-long v18, v16, v18

    if-gez v18, :cond_e3

    const-wide/16 v18, 0xa

    mul-long v16, v16, v18

    move/from16 v18, v4

    int-to-long v3, v11

    add-long v16, v16, v3

    const-wide/16 v3, 0x30

    sub-long v16, v16, v3

    move-wide/from16 v3, v16

    const/4 v11, 0x1

    goto :goto_e8

    :cond_e3
    move/from16 v18, v4

    move v11, v3

    move-wide/from16 v3, v16

    :goto_e8
    add-int/2addr v2, v11

    move/from16 v11, v18

    .line 228
    invoke-static {v1, v2, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->charAt([CII)C

    move-result v16

    .line 229
    invoke-static/range {v16 .. v16}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->isDigit(C)Z

    move-result v17

    if-nez v17, :cond_fb

    if-eqz v6, :cond_f8

    neg-long v3, v3

    :cond_f8
    add-long/2addr v14, v3

    move v3, v2

    goto :goto_108

    :cond_fb
    move-wide/from16 v20, v3

    move v4, v11

    move/from16 v11, v16

    const/4 v3, 0x1

    move-wide/from16 v16, v20

    goto :goto_cb

    :cond_104
    move v11, v4

    move v3, v12

    const/4 v7, 0x0

    move v12, v11

    :goto_108
    if-ne v0, v13, :cond_10f

    if-ne v13, v12, :cond_10f

    const/16 v19, 0x1

    goto :goto_111

    :cond_10f
    const/16 v19, 0x0

    :goto_111
    or-int v2, v7, v19

    move v4, v11

    move-wide v6, v14

    .line 238
    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->checkParsedBigDecimalBounds(ZIIIJ)V

    long-to-int v7, v14

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v10

    move v3, v13

    move v4, v9

    move v5, v12

    move v6, v8

    .line 240
    invoke-virtual/range {v0 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/JavaBigDecimalFromCharArray;->valueOfBigDecimalString([CIIIIZI)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0

    .line 156
    :cond_127
    new-instance v0, Ljava/lang/NumberFormatException;

    const-string v1, "illegal syntax"

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method valueOfBigDecimalString([CIIIIZI)Ljava/math/BigDecimal;
    .registers 12

    sub-int v0, p5, p3

    add-int/lit8 v0, v0, -0x1

    sub-int p4, p5, p4

    sub-int v1, p3, p2

    const/16 v2, 0x190

    const/4 v3, 0x0

    if-lez v1, :cond_20

    if-le v1, v2, :cond_1b

    .line 284
    invoke-static {}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->createPowersOfTenFloor16Map()Ljava/util/NavigableMap;

    move-result-object v3

    .line 285
    invoke-static {v3, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->fillPowersOfNFloor16Recursive(Ljava/util/NavigableMap;II)V

    .line 286
    invoke-static {p1, p2, p3, v3, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharArray;->parseDigitsRecursive([CIILjava/util/Map;I)Ljava/math/BigInteger;

    move-result-object p2

    goto :goto_22

    .line 288
    :cond_1b
    invoke-static {p1, p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharArray;->parseDigitsIterative([CII)Ljava/math/BigInteger;

    move-result-object p2

    goto :goto_22

    .line 291
    :cond_20
    sget-object p2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    :goto_22
    if-lez p4, :cond_50

    if-le p4, v2, :cond_36

    if-nez v3, :cond_2c

    .line 300
    invoke-static {}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->createPowersOfTenFloor16Map()Ljava/util/NavigableMap;

    move-result-object v3

    :cond_2c
    add-int/lit8 p3, p3, 0x1

    .line 302
    invoke-static {v3, p3, p5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->fillPowersOfNFloor16Recursive(Ljava/util/NavigableMap;II)V

    .line 303
    invoke-static {p1, p3, p5, v3, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharArray;->parseDigitsRecursive([CIILjava/util/Map;I)Ljava/math/BigInteger;

    move-result-object p1

    goto :goto_3c

    :cond_36
    add-int/lit8 p3, p3, 0x1

    .line 305
    invoke-static {p1, p3, p5}, Lcom/fasterxml/jackson/core/io/doubleparser/ParseDigitsTaskCharArray;->parseDigitsIterative([CII)Ljava/math/BigInteger;

    move-result-object p1

    .line 308
    :goto_3c
    invoke-virtual {p2}, Ljava/math/BigInteger;->signum()I

    move-result p3

    if-nez p3, :cond_43

    goto :goto_4f

    .line 311
    :cond_43
    invoke-static {v3, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FastIntegerMath;->computePowerOfTen(Ljava/util/NavigableMap;I)Ljava/math/BigInteger;

    move-result-object p3

    .line 312
    invoke-static {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->multiply(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    :goto_4f
    move-object p2, p1

    .line 320
    :cond_50
    new-instance p1, Ljava/math/BigDecimal;

    if-eqz p6, :cond_58

    invoke-virtual {p2}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p2

    :cond_58
    neg-int p3, p7

    invoke-direct {p1, p2, p3}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    return-object p1
.end method
