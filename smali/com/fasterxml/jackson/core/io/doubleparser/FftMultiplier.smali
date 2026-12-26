###### Class com.fasterxml.jackson.core.io.doubleparser.FftMultiplier (com.fasterxml.jackson.core.io.doubleparser.FftMultiplier)
.class Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;
.super Ljava/lang/Object;
.source "FftMultiplier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;,
        Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final COS_0_25:D

.field private static final FFT_THRESHOLD:I = 0x81c4

.field private static final MAX_MAG_LENGTH:I = 0x4000000

.field private static volatile ROOTS2_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector; = null

.field private static volatile ROOTS3_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector; = null

.field private static final ROOTS3_CACHE_SIZE:I = 0x14

.field private static final ROOTS_CACHE2_SIZE:I = 0x14

.field public static final SIN_0_25:D

.field private static final TOOM_COOK_THRESHOLD:I = 0x780


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide v0, 0x3fe921fb54442d18L    # 0.7853981633974483

    .line 29
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    sput-wide v2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->COS_0_25:D

    .line 30
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    sput-wide v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->SIN_0_25:D

    const/16 v0, 0x14

    .line 61
    new-array v1, v0, [Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    sput-object v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS2_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    .line 67
    new-array v0, v0, [Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    sput-object v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS3_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bitsPerFftPoint(I)I
    .registers 2

    const/16 v0, 0x2600

    if-gt p0, v0, :cond_7

    const/16 p0, 0x13

    return p0

    :cond_7
    const/16 v0, 0x4800

    if-gt p0, v0, :cond_e

    const/16 p0, 0x12

    return p0

    :cond_e
    const v0, 0x11000

    if-gt p0, v0, :cond_16

    const/16 p0, 0x11

    return p0

    :cond_16
    const/high16 v0, 0x40000

    if-gt p0, v0, :cond_1d

    const/16 p0, 0x10

    return p0

    :cond_1d
    const/high16 v0, 0xf0000

    if-gt p0, v0, :cond_24

    const/16 p0, 0xf

    return p0

    :cond_24
    const/high16 v0, 0x380000

    if-gt p0, v0, :cond_2b

    const/16 p0, 0xe

    return p0

    :cond_2b
    const/high16 v0, 0xd00000

    if-gt p0, v0, :cond_32

    const/16 p0, 0xd

    return p0

    :cond_32
    const/high16 v0, 0x1800000

    if-gt p0, v0, :cond_39

    const/16 p0, 0xc

    return p0

    :cond_39
    const/high16 v0, 0x5800000

    if-gt p0, v0, :cond_40

    const/16 p0, 0xb

    return p0

    :cond_40
    const/high16 v0, 0x14000000

    if-gt p0, v0, :cond_47

    const/16 p0, 0xa

    return p0

    :cond_47
    const/high16 v0, 0x48000000    # 131072.0f

    if-gt p0, v0, :cond_4e

    const/16 p0, 0x9

    return p0

    :cond_4e
    const/16 p0, 0x8

    return p0
.end method

.method private static calculateRootsOfUnity(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;
    .registers 16

    const/4 v0, 0x1

    if-ne p0, v0, :cond_14

    .line 121
    new-instance p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    invoke-direct {p0, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(I)V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const/4 v2, 0x0

    .line 122
    invoke-virtual {p0, v2, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    const-wide/16 v0, 0x0

    .line 123
    invoke-virtual {p0, v2, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    return-object p0

    .line 126
    :cond_14
    new-instance v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    invoke-direct {v1, p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(I)V

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const-wide/16 v7, 0x0

    const/4 v4, 0x0

    move-object v3, v1

    .line 127
    invoke-virtual/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->set(IDD)V

    .line 128
    sget-wide v5, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->COS_0_25:D

    .line 129
    sget-wide v7, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->SIN_0_25:D

    .line 130
    div-int/lit8 v2, p0, 0x2

    move v4, v2

    invoke-virtual/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->set(IDD)V

    const-wide v3, 0x3ff921fb54442d18L    # 1.5707963267948966

    int-to-double v5, p0

    div-double v9, v3, v5

    :goto_34
    if-ge v0, v2, :cond_51

    int-to-double v3, v0

    mul-double/2addr v3, v9

    .line 134
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    .line 135
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    move-object v3, v1

    move v4, v0

    move-wide v5, v11

    move-wide v7, v13

    .line 136
    invoke-virtual/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->set(IDD)V

    sub-int v4, p0, v0

    move-wide v5, v13

    move-wide v7, v11

    .line 137
    invoke-virtual/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->set(IDD)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_34

    :cond_51
    return-object v1
.end method

.method private static fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 20

    move-object/from16 v0, p0

    .line 154
    invoke-static/range {p0 .. p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v1

    .line 155
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    rsub-int/lit8 v2, v2, 0x1f

    .line 156
    new-instance v3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 157
    new-instance v4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 158
    new-instance v5, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 159
    new-instance v6, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 162
    new-instance v7, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 163
    new-instance v8, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    :goto_2a
    const/4 v10, 0x2

    if-lt v2, v10, :cond_95

    add-int/lit8 v10, v2, -0x2

    .line 166
    aget-object v10, p1, v10

    const/4 v11, 0x1

    shl-int/2addr v11, v2

    const/4 v12, 0x0

    :goto_34
    if-ge v12, v1, :cond_92

    const/4 v13, 0x0

    .line 169
    :goto_37
    div-int/lit8 v14, v11, 0x4

    if-ge v13, v14, :cond_8e

    .line 170
    invoke-virtual {v7, v10, v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 174
    invoke-virtual {v7, v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->squareInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int v15, v12, v13

    add-int/2addr v14, v15

    .line 178
    div-int/lit8 v16, v11, 0x2

    add-int v9, v15, v16

    mul-int/lit8 v16, v11, 0x3

    .line 179
    div-int/lit8 v16, v16, 0x4

    move-object/from16 v17, v10

    add-int v10, v15, v16

    .line 187
    invoke-virtual {v0, v15, v0, v14, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->addInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 188
    invoke-virtual {v3, v0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 189
    invoke-virtual {v3, v0, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 191
    invoke-virtual {v0, v15, v0, v14, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->subtractTimesIInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 192
    invoke-virtual {v4, v0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 193
    invoke-virtual {v4, v0, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->addTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 194
    invoke-virtual {v4, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->multiplyConjugate(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 196
    invoke-virtual {v0, v15, v0, v14, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->subtractInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 197
    invoke-virtual {v5, v0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 198
    invoke-virtual {v5, v0, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 199
    invoke-virtual {v5, v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->multiplyConjugate(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 201
    invoke-virtual {v0, v15, v0, v14, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->addTimesIInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 202
    invoke-virtual {v6, v0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 203
    invoke-virtual {v6, v0, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 204
    invoke-virtual {v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->multiply(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 206
    invoke-virtual {v3, v0, v15}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 207
    invoke-virtual {v4, v0, v14}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 208
    invoke-virtual {v5, v0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 209
    invoke-virtual {v6, v0, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v10, v17

    goto :goto_37

    :cond_8e
    move-object/from16 v17, v10

    add-int/2addr v12, v11

    goto :goto_34

    :cond_92
    add-int/lit8 v2, v2, -0x2

    goto :goto_2a

    :cond_95
    if-lez v2, :cond_ab

    const/4 v9, 0x0

    :goto_98
    if-ge v9, v1, :cond_ab

    .line 223
    invoke-virtual {v0, v9, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int/lit8 v2, v9, 0x1

    .line 224
    invoke-virtual {v0, v2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 225
    invoke-virtual {v0, v9, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->add(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 226
    invoke-virtual {v3, v4, v0, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    add-int/lit8 v9, v9, 0x2

    goto :goto_98

    :cond_ab
    return-void
.end method

.method private static fft3(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ID)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    int-to-double v3, v3

    const-wide/high16 v5, -0x4020000000000000L    # -0.5

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    .line 242
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    const/4 v5, 0x0

    .line 243
    :goto_14
    invoke-static/range {p0 .. p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v6

    if-ge v5, v6, :cond_a5

    .line 244
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v6

    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v8

    add-double/2addr v6, v8

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v8

    add-double/2addr v6, v8

    .line 245
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v8

    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v10

    add-double/2addr v8, v10

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v10

    add-double/2addr v8, v10

    .line 246
    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v10

    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v12

    sub-double/2addr v10, v12

    mul-double/2addr v10, v3

    .line 247
    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v12

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v14

    sub-double/2addr v12, v14

    mul-double/2addr v12, v3

    .line 248
    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v14

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v16

    add-double v14, v14, v16

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    mul-double v14, v14, v16

    .line 249
    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v18

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v20

    add-double v18, v18, v20

    mul-double v18, v18, v16

    .line 250
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v16

    sub-double v16, v16, v14

    add-double v16, v16, v10

    .line 251
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v20

    add-double v20, v20, v12

    sub-double v20, v20, v18

    .line 252
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v22

    sub-double v22, v22, v14

    sub-double v22, v22, v10

    .line 253
    invoke-virtual {v0, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v10

    sub-double/2addr v10, v12

    sub-double v10, v10, v18

    mul-double v6, v6, p4

    .line 254
    invoke-virtual {v0, v5, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    mul-double v8, v8, p4

    .line 255
    invoke-virtual {v0, v5, v8, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    mul-double v6, v16, p4

    .line 256
    invoke-virtual {v1, v5, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    mul-double v6, v20, p4

    .line 257
    invoke-virtual {v1, v5, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    mul-double v6, v22, p4

    .line 258
    invoke-virtual {v2, v5, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    mul-double v10, v10, p4

    .line 259
    invoke-virtual {v2, v5, v10, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_14

    :cond_a5
    return-void
.end method

.method private static fftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 14

    .line 280
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 281
    new-instance v7, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    const/4 v8, 0x0

    invoke-direct {v7, p0, v8, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    .line 282
    new-instance v9, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    mul-int/lit8 v1, v0, 0x2

    invoke-direct {v9, p0, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    .line 283
    new-instance v10, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v2

    invoke-direct {v10, p0, v1, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    const/4 v4, 0x1

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    move-object v1, v7

    move-object v2, v9

    move-object v3, v10

    .line 286
    invoke-static/range {v1 .. v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft3(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ID)V

    .line 289
    new-instance v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 290
    :goto_2a
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    if-ge v8, v2, :cond_41

    .line 291
    invoke-virtual {v1, p2, v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 293
    invoke-virtual {v9, v8, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugate(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 294
    invoke-virtual {v10, v8, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugate(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 295
    invoke-virtual {v10, v8, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugate(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    .line 297
    :cond_41
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    :goto_47
    if-ge v2, v0, :cond_60

    .line 298
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v3

    div-int/lit8 v3, v3, 0x4

    sub-int v3, v2, v3

    invoke-virtual {v1, p2, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 300
    invoke-virtual {v9, v2, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugateTimesI(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 301
    invoke-virtual {v10, v2, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugateTimesI(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 302
    invoke-virtual {v10, v2, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugateTimesI(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    .line 308
    :cond_60
    invoke-static {v7, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 309
    invoke-static {v9, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 310
    invoke-static {v10, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    return-void
.end method

.method static fromFftVector(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)Ljava/math/BigInteger;
    .registers 26

    move/from16 v0, p2

    .line 316
    invoke-static/range {p0 .. p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v1

    int-to-long v1, v1

    int-to-long v3, v0

    const-wide v5, 0x80000000L

    div-long/2addr v5, v3

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    int-to-long v5, v1

    mul-long/2addr v5, v3

    const-wide/16 v2, 0x1f

    add-long/2addr v5, v2

    const-wide/16 v2, 0x8

    mul-long/2addr v5, v2

    const-wide/16 v2, 0x20

    .line 317
    div-long/2addr v5, v2

    long-to-int v2, v5

    .line 318
    new-array v3, v2, [B

    const/4 v4, 0x1

    shl-int v5, v4, v0

    sub-int/2addr v5, v4

    rsub-int/lit8 v6, v0, 0x20

    mul-int/lit8 v7, v2, 0x8

    sub-int/2addr v7, v0

    shr-int/lit8 v8, v7, 0x3

    const/4 v9, 0x0

    .line 326
    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/lit8 v2, v2, -0x4

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v8

    const-wide/16 v10, 0x0

    move v12, v9

    move v13, v12

    :goto_3e
    if-gt v12, v4, :cond_8e

    move v14, v9

    :goto_41
    if-ge v14, v1, :cond_83

    move-object/from16 v15, p0

    .line 329
    invoke-virtual {v15, v14, v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->part(II)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->round(D)J

    move-result-wide v16

    add-long v16, v16, v10

    shr-long v10, v16, v0

    shr-int/lit8 v4, v7, 0x3

    .line 332
    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int/2addr v8, v4

    shl-int/lit8 v8, v8, 0x3

    ushr-int v8, v13, v8

    sub-int v13, v6, v7

    shl-int/lit8 v18, v4, 0x3

    add-int v13, v13, v18

    move-wide/from16 v19, v10

    int-to-long v9, v8

    move/from16 v21, v1

    move/from16 v22, v2

    int-to-long v1, v5

    and-long v1, v16, v1

    shl-long/2addr v1, v13

    or-long/2addr v1, v9

    long-to-int v13, v1

    .line 336
    invoke-static {v3, v4, v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->writeIntBE([BII)V

    sub-int/2addr v7, v0

    add-int/lit8 v14, v14, 0x1

    move v8, v4

    move-wide/from16 v10, v19

    move/from16 v1, v21

    move/from16 v2, v22

    const/4 v4, 0x1

    const/4 v9, 0x0

    goto :goto_41

    :cond_83
    move-object/from16 v15, p0

    move/from16 v21, v1

    move/from16 v22, v2

    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x1

    const/4 v9, 0x0

    goto :goto_3e

    .line 342
    :cond_8e
    new-instance v0, Ljava/math/BigInteger;

    move/from16 v1, p1

    invoke-direct {v0, v1, v3}, Ljava/math/BigInteger;-><init>(I[B)V

    return-object v0
.end method

.method private static getRootsOfUnity2(I)[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;
    .registers 4

    add-int/lit8 v0, p0, 0x1

    .line 352
    new-array v0, v0, [Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    :goto_4
    if-ltz p0, :cond_2c

    const/16 v1, 0x14

    const/4 v2, 0x1

    if-ge p0, v1, :cond_21

    .line 355
    sget-object v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS2_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    aget-object v1, v1, p0

    if-nez v1, :cond_1a

    .line 356
    sget-object v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS2_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    shl-int/2addr v2, p0

    invoke-static {v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->calculateRootsOfUnity(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v2

    aput-object v2, v1, p0

    .line 358
    :cond_1a
    sget-object v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS2_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    aget-object v1, v1, p0

    aput-object v1, v0, p0

    goto :goto_29

    :cond_21
    shl-int v1, v2, p0

    .line 360
    invoke-static {v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->calculateRootsOfUnity(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v1

    aput-object v1, v0, p0

    :goto_29
    add-int/lit8 p0, p0, -0x2

    goto :goto_4

    :cond_2c
    return-object v0
.end method

.method private static getRootsOfUnity3(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;
    .registers 3

    const/16 v0, 0x14

    const/4 v1, 0x3

    if-ge p0, v0, :cond_19

    .line 374
    sget-object v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS3_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    aget-object v0, v0, p0

    if-nez v0, :cond_14

    .line 375
    sget-object v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS3_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    shl-int/2addr v1, p0

    invoke-static {v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->calculateRootsOfUnity(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v1

    aput-object v1, v0, p0

    .line 377
    :cond_14
    sget-object v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ROOTS3_CACHE:[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    aget-object p0, v0, p0

    return-object p0

    :cond_19
    shl-int p0, v1, p0

    .line 379
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->calculateRootsOfUnity(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p0

    return-object p0
.end method

.method private static ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 25

    move-object/from16 v0, p0

    .line 395
    invoke-static/range {p0 .. p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v1

    .line 396
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    rsub-int/lit8 v2, v2, 0x1f

    .line 397
    new-instance v3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 398
    new-instance v4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 399
    new-instance v5, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 400
    new-instance v6, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 401
    new-instance v7, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 402
    new-instance v8, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 403
    new-instance v9, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 404
    new-instance v10, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 408
    rem-int/lit8 v11, v2, 0x2

    const/4 v13, 0x1

    if-eqz v11, :cond_4f

    const/4 v11, 0x0

    :goto_3a
    if-ge v11, v1, :cond_4d

    add-int/lit8 v14, v11, 0x1

    .line 411
    invoke-virtual {v0, v14, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 412
    invoke-virtual {v0, v11, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 413
    invoke-virtual {v0, v11, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->add(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 414
    invoke-virtual {v3, v5, v0, v14}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    add-int/lit8 v11, v11, 0x2

    goto :goto_3a

    :cond_4d
    const/4 v11, 0x2

    goto :goto_50

    :cond_4f
    move v11, v13

    .line 420
    :goto_50
    new-instance v14, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v14}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 421
    new-instance v15, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {v15}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    :goto_5a
    if-gt v11, v2, :cond_e8

    add-int/lit8 v16, v11, -0x1

    .line 423
    aget-object v12, p1, v16

    add-int/lit8 v16, v11, 0x1

    shl-int v16, v13, v16

    const/4 v13, 0x0

    :goto_65
    if-ge v13, v1, :cond_dd

    move/from16 v17, v2

    const/4 v2, 0x0

    :goto_6a
    move/from16 v18, v1

    .line 426
    div-int/lit8 v1, v16, 0x4

    if-ge v2, v1, :cond_d0

    .line 427
    invoke-virtual {v14, v12, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 431
    invoke-virtual {v14, v15}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->squareInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    move-object/from16 v19, v12

    add-int v12, v13, v2

    add-int/2addr v1, v12

    .line 435
    div-int/lit8 v20, v16, 0x2

    move/from16 v21, v11

    add-int v11, v12, v20

    mul-int/lit8 v20, v16, 0x3

    .line 436
    div-int/lit8 v20, v20, 0x4

    move/from16 v22, v13

    add-int v13, v12, v20

    .line 444
    invoke-virtual {v0, v12, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 445
    invoke-virtual {v0, v1, v14, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 446
    invoke-virtual {v0, v11, v15, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 447
    invoke-virtual {v0, v13, v14, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyConjugateInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 449
    invoke-virtual {v3, v4, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->addInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 450
    invoke-virtual {v7, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 451
    invoke-virtual {v7, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 453
    invoke-virtual {v3, v4, v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->addTimesIInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 454
    invoke-virtual {v8, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 455
    invoke-virtual {v8, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 457
    invoke-virtual {v3, v4, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 458
    invoke-virtual {v9, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 459
    invoke-virtual {v9, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 461
    invoke-virtual {v3, v4, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtractTimesIInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 462
    invoke-virtual {v10, v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 463
    invoke-virtual {v10, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->addTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 465
    invoke-virtual {v7, v0, v12}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 466
    invoke-virtual {v8, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 467
    invoke-virtual {v9, v0, v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 468
    invoke-virtual {v10, v0, v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v18

    move-object/from16 v12, v19

    move/from16 v11, v21

    move/from16 v13, v22

    goto :goto_6a

    :cond_d0
    move/from16 v21, v11

    move-object/from16 v19, v12

    move/from16 v22, v13

    add-int v13, v22, v16

    move/from16 v2, v17

    move/from16 v1, v18

    goto :goto_65

    :cond_dd
    move/from16 v18, v1

    move/from16 v17, v2

    move/from16 v21, v11

    add-int/lit8 v11, v21, 0x2

    const/4 v13, 0x1

    goto/16 :goto_5a

    :cond_e8
    move/from16 v17, v2

    const/4 v12, 0x0

    :goto_eb
    if-ge v12, v1, :cond_f6

    move/from16 v2, v17

    neg-int v3, v2

    .line 475
    invoke-virtual {v0, v12, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->timesTwoToThe(II)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_eb

    :cond_f6
    return-void
.end method

.method private static ifftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 10

    .line 496
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    .line 497
    new-instance v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    .line 498
    new-instance v3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    mul-int/lit8 v4, v0, 0x2

    invoke-direct {v3, p0, v0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    .line 499
    new-instance v5, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v6

    invoke-direct {v5, p0, v4, v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V

    .line 502
    invoke-static {v1, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 503
    invoke-static {v3, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 504
    invoke-static {v5, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 507
    new-instance p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;

    invoke-direct {p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;-><init>()V

    .line 508
    :goto_2a
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    if-ge v2, v4, :cond_41

    .line 509
    invoke-virtual {p1, p2, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 511
    invoke-virtual {v3, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiply(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 512
    invoke-virtual {v5, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiply(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 513
    invoke-virtual {v5, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiply(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    .line 515
    :cond_41
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v2

    div-int/lit8 v2, v2, 0x4

    :goto_47
    if-ge v2, v0, :cond_60

    .line 516
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I

    move-result v4

    div-int/lit8 v4, v4, 0x4

    sub-int v4, v2, v4

    invoke-virtual {p1, p2, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V

    .line 518
    invoke-virtual {v3, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyByIAnd(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 519
    invoke-virtual {v5, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyByIAnd(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    .line 520
    invoke-virtual {v5, v2, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyByIAnd(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    :cond_60
    const/4 v4, -0x1

    const-wide p0, 0x3fd5555555555555L    # 0.3333333333333333

    move-object v2, v3

    move-object v3, v5

    move-wide v5, p0

    .line 526
    invoke-static/range {v1 .. v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft3(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ID)V

    return-void
.end method

.method static multiply(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;
    .registers 8

    .line 542
    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-eqz v0, :cond_47

    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_47

    :cond_d
    if-ne p1, p0, :cond_14

    .line 548
    invoke-static {p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->square(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 551
    :cond_14
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v0

    .line 552
    invoke-virtual {p1}, Ljava/math/BigInteger;->bitLength()I

    move-result v1

    int-to-long v2, v0

    int-to-long v4, v1

    add-long/2addr v2, v4

    const-wide v4, 0x80000000L

    cmp-long v2, v2, v4

    if-gtz v2, :cond_3f

    const/16 v2, 0x780

    if-le v0, v2, :cond_3a

    if-le v1, v2, :cond_3a

    const v2, 0x81c4

    if-gt v0, v2, :cond_35

    if-le v1, v2, :cond_3a

    .line 560
    :cond_35
    invoke-static {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->multiplyFft(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 562
    :cond_3a
    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 554
    :cond_3f
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "BigInteger would overflow supported range"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 543
    :cond_47
    :goto_47
    sget-object p0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p0
.end method

.method static multiplyFft(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;
    .registers 9

    .line 608
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result v1

    mul-int/2addr v0, v1

    .line 609
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v1

    if-gez v1, :cond_13

    invoke-virtual {p0}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p0

    :cond_13
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 610
    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result v1

    if-gez v1, :cond_21

    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    :cond_21
    invoke-virtual {p1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p1

    .line 611
    array-length v1, p0

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    .line 612
    invoke-static {v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->bitsPerFftPoint(I)I

    move-result v2

    add-int/2addr v1, v2

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    .line 613
    div-int/2addr v1, v2

    add-int/lit8 v4, v1, 0x1

    .line 614
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    rsub-int/lit8 v5, v1, 0x20

    shl-int/2addr v3, v5

    mul-int/lit8 v6, v3, 0x3

    .line 618
    div-int/lit8 v6, v6, 0x4

    if-ge v4, v6, :cond_79

    const/4 v4, 0x3

    if-le v5, v4, :cond_79

    rsub-int/lit8 v3, v1, 0x1e

    .line 620
    invoke-static {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity2(I)[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v4

    .line 621
    invoke-static {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity3(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v3

    rsub-int/lit8 v1, v1, 0x1c

    .line 622
    invoke-static {v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity3(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v1

    .line 623
    invoke-static {p0, v6, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p0

    .line 624
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 625
    invoke-static {p0, v4, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 626
    invoke-static {p1, v6, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p1

    .line 627
    invoke-virtual {p1, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 628
    invoke-static {p1, v4, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 629
    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyPointwise(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 630
    invoke-static {p0, v4, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 631
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyInverseWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 632
    invoke-static {p0, v0, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fromFftVector(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 634
    :cond_79
    invoke-static {v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity2(I)[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v1

    .line 635
    invoke-static {p0, v3, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p0

    .line 636
    aget-object v4, v1, v5

    invoke-virtual {p0, v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 637
    invoke-static {p0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 638
    invoke-static {p1, v3, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p1

    .line 639
    aget-object v3, v1, v5

    invoke-virtual {p1, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 640
    invoke-static {p1, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 641
    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->multiplyPointwise(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 642
    invoke-static {p0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 643
    aget-object p1, v1, v5

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyInverseWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 644
    invoke-static {p0, v0, v2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fromFftVector(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method static square(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    .registers 3

    .line 654
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-nez v0, :cond_9

    .line 655
    sget-object p0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    return-object p0

    .line 657
    :cond_9
    invoke-virtual {p0}, Ljava/math/BigInteger;->bitLength()I

    move-result v0

    const v1, 0x81c4

    if-ge v0, v1, :cond_17

    invoke-virtual {p0, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    goto :goto_1b

    :cond_17
    invoke-static {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->squareFft(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    :goto_1b
    return-object p0
.end method

.method static squareFft(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    .registers 8

    .line 661
    invoke-virtual {p0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object p0

    .line 662
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x8

    .line 663
    invoke-static {v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->bitsPerFftPoint(I)I

    move-result v1

    add-int/2addr v0, v1

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    .line 664
    div-int/2addr v0, v1

    add-int/lit8 v3, v0, 0x1

    .line 665
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    rsub-int/lit8 v4, v0, 0x20

    shl-int v5, v2, v4

    mul-int/lit8 v6, v5, 0x3

    .line 669
    div-int/lit8 v6, v6, 0x4

    if-ge v3, v6, :cond_47

    .line 672
    invoke-static {p0, v6, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p0

    rsub-int/lit8 v3, v0, 0x1e

    .line 673
    invoke-static {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity2(I)[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v4

    .line 674
    invoke-static {v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity3(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v3

    rsub-int/lit8 v0, v0, 0x1c

    .line 675
    invoke-static {v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity3(I)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v0

    .line 676
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 677
    invoke-static {p0, v4, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 678
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->squarePointwise()V

    .line 679
    invoke-static {p0, v4, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifftMixedRadix(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 680
    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyInverseWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 681
    invoke-static {p0, v2, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fromFftVector(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0

    .line 684
    :cond_47
    invoke-static {p0, v5, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object p0

    .line 685
    invoke-static {v4}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->getRootsOfUnity2(I)[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    move-result-object v0

    .line 686
    aget-object v3, v0, v4

    invoke-virtual {p0, v3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 687
    invoke-static {p0, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 688
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->squarePointwise()V

    .line 689
    invoke-static {p0, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->ifft(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;[Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 690
    aget-object v0, v0, v4

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->applyInverseWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V

    .line 691
    invoke-static {p0, v2, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;->fromFftVector(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method static toFftVector([BII)Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;
    .registers 15

    .line 702
    new-instance v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;

    invoke-direct {v0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;-><init>(I)V

    .line 703
    array-length p1, p0

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ge p1, v2, :cond_14

    .line 704
    new-array p1, v2, [B

    .line 705
    array-length v3, p0

    rsub-int/lit8 v3, v3, 0x4

    array-length v4, p0

    invoke-static {p0, v1, p1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object p0, p1

    :cond_14
    const/4 p1, 0x1

    shl-int/2addr p1, p2

    .line 711
    div-int/lit8 v3, p1, 0x2

    add-int/lit8 v4, p1, -0x1

    rsub-int/lit8 v5, p2, 0x20

    .line 714
    array-length v6, p0

    mul-int/lit8 v6, v6, 0x8

    sub-int/2addr v6, p2

    move v7, v1

    move v8, v7

    :goto_22
    neg-int v9, p2

    if-le v6, v9, :cond_4c

    shr-int/lit8 v9, v6, 0x3

    .line 718
    invoke-static {v1, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    array-length v10, p0

    sub-int/2addr v10, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    sub-int v10, v5, v6

    shl-int/lit8 v11, v9, 0x3

    add-int/2addr v10, v11

    .line 720
    invoke-static {p0, v9}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->readIntBE([BI)I

    move-result v9

    ushr-int/2addr v9, v10

    and-int/2addr v9, v4

    add-int/2addr v9, v7

    sub-int v7, v3, v9

    ushr-int/lit8 v7, v7, 0x1f

    neg-int v10, v7

    and-int/2addr v10, p1

    sub-int/2addr v9, v10

    int-to-double v9, v9

    .line 727
    invoke-virtual {v0, v8, v9, v10}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    add-int/lit8 v8, v8, 0x1

    sub-int/2addr v6, p2

    goto :goto_22

    :cond_4c
    if-lez v7, :cond_52

    int-to-double p0, v7

    .line 732
    invoke-virtual {v0, v8, p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    :cond_52
    return-object v0
.end method

###### Class com.fasterxml.jackson.core.io.doubleparser.FftMultiplier.ComplexVector (com.fasterxml.jackson.core.io.doubleparser.FftMultiplier$ComplexVector)
.class final Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;
.super Ljava/lang/Object;
.source "FftMultiplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ComplexVector"
.end annotation


# static fields
.field private static final COMPLEX_SIZE_SHIFT:I = 0x1

.field static final IMAG:I = 0x1

.field static final REAL:I


# instance fields
.field private final a:[D

.field private final length:I

.field private final offset:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    .line 762
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    shl-int/lit8 v0, p1, 0x1

    .line 763
    new-array v0, v0, [D

    iput-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    .line 764
    iput p1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    const/4 p1, 0x0

    .line 765
    iput p1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    return-void
.end method

.method constructor <init>(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;II)V
    .registers 4

    .line 775
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sub-int/2addr p3, p2

    .line 776
    iput p3, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    .line 777
    iget-object p1, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    iput-object p1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p2, 0x1

    .line 778
    iput p1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    return-void
.end method

.method static synthetic access$000(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)I
    .registers 1

    .line 739
    iget p0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    return p0
.end method

.method private imagIdx(I)I
    .registers 3

    shl-int/lit8 p1, p1, 0x1

    .line 848
    iget v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private realIdx(I)I
    .registers 3

    shl-int/lit8 p1, p1, 0x1

    .line 949
    iget v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v0

    return p1
.end method


# virtual methods
.method add(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 9

    .line 782
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v2, v0, v1

    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    add-double/2addr v2, v4

    aput-wide v2, v0, v1

    .line 783
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    iget-wide v3, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    add-double/2addr v1, v3

    aput-wide v1, v0, p1

    return-void
.end method

.method addInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 10

    .line 787
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v1, v0, v1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v3

    add-double/2addr v1, v3

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 788
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide p1

    add-double/2addr v1, p1

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method addTimesIInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 10

    .line 792
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v1, v0, v1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v3

    sub-double/2addr v1, v3

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 793
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide p1

    add-double/2addr v1, p1

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method applyInverseWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 801
    iget v2, v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    .line 802
    iget-object v1, v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    .line 803
    iget v3, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    iget v4, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    add-int/2addr v4, v3

    shl-int/lit8 v4, v4, 0x1

    :goto_f
    if-ge v3, v4, :cond_3b

    .line 807
    iget-object v5, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v12, v5, v3

    add-int/lit8 v14, v3, 0x1

    .line 808
    aget-wide v15, v5, v14

    .line 809
    aget-wide v8, v1, v2

    add-int/lit8 v17, v2, 0x1

    aget-wide v6, v1, v17

    mul-double v10, v15, v6

    move-wide v6, v12

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v5, v3

    .line 810
    iget-object v5, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    neg-double v6, v12

    aget-wide v8, v1, v17

    aget-wide v10, v1, v2

    mul-double/2addr v10, v15

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v5, v14

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v3, v3, 0x2

    goto :goto_f

    :cond_3b
    return-void
.end method

.method applyWeights(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 11

    .line 823
    iget v0, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    .line 824
    iget-object p1, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    .line 825
    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    iget v2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    add-int/2addr v2, v1

    shl-int/lit8 v2, v2, 0x1

    :goto_b
    if-ge v1, v2, :cond_24

    .line 827
    iget-object v3, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v4, v3, v1

    .line 828
    aget-wide v6, p1, v0

    mul-double/2addr v6, v4

    aput-wide v6, v3, v1

    add-int/lit8 v6, v1, 0x1

    add-int/lit8 v7, v0, 0x1

    .line 829
    aget-wide v7, p1, v7

    mul-double/2addr v4, v7

    aput-wide v4, v3, v6

    add-int/lit8 v0, v0, 0x2

    add-int/lit8 v1, v1, 0x2

    goto :goto_b

    :cond_24
    return-void
.end method

.method copyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 6

    .line 835
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v1, v0, v1

    iput-wide v1, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 836
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    iput-wide v1, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method imag(I)D
    .registers 5

    .line 840
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method imag(ID)V
    .registers 6

    .line 844
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v1

    add-int/lit8 p1, p1, 0x1

    aput-wide p2, v0, p1

    return-void
.end method

.method multiply(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 15

    .line 856
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v0

    .line 857
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    .line 858
    iget-object v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v8, v1, v0

    .line 859
    aget-wide v10, v1, p1

    .line 860
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    neg-double v2, v10

    iget-wide v6, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double/2addr v6, v2

    move-wide v2, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 861
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v1, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double v6, v10, v1

    move-wide v2, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v1

    aput-wide v1, v0, p1

    return-void
.end method

.method multiplyByIAnd(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 15

    .line 869
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v0

    .line 870
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    .line 871
    iget-object v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v2, v1, v0

    .line 872
    aget-wide v4, v1, p1

    neg-double v6, v2

    .line 873
    iget-wide v8, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    neg-double v4, v4

    iget-wide v10, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double/2addr v10, v4

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v1, v0

    .line 874
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    iget-wide v6, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v8, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double/2addr v8, v4

    move-wide v4, v6

    move-wide v6, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v1

    aput-wide v1, v0, p1

    return-void
.end method

.method multiplyConjugate(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 15

    .line 882
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v0

    .line 883
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    .line 884
    iget-object v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v8, v1, v0

    .line 885
    aget-wide v10, v1, p1

    .line 886
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double v6, v10, v2

    move-wide v2, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 887
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    neg-double v1, v8

    iget-wide v3, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v5, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double/2addr v5, v10

    invoke-static/range {v1 .. v6}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v1

    aput-wide v1, v0, p1

    return-void
.end method

.method multiplyConjugateInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 16

    .line 891
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v8, v0, v1

    .line 892
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v10, v0, p1

    .line 893
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double v6, v10, v0

    move-wide v2, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    neg-double v2, v8

    .line 894
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide p1, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double v6, v10, p1

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide p1

    iput-wide p1, p3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method multiplyConjugateTimesI(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 15

    .line 903
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v0

    .line 904
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    .line 905
    iget-object v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v2, v1, v0

    .line 906
    aget-wide v4, v1, p1

    neg-double v2, v2

    .line 907
    iget-wide v8, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v6, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double v10, v4, v6

    move-wide v6, v2

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v1, v0

    .line 908
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    iget-wide v8, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    neg-double v4, v4

    iget-wide v6, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double v10, v4, v6

    move-wide v6, v2

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v1

    aput-wide v1, v0, p1

    return-void
.end method

.method multiplyInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 16

    .line 912
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v8, v0, v1

    .line 913
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v10, v0, p1

    .line 914
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    neg-double v0, v10

    iget-wide v2, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double v6, v0, v2

    move-wide v2, v8

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 915
    iget-wide v4, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide p1, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double v6, v10, p1

    invoke-static/range {v2 .. v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide p1

    iput-wide p1, p3, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method multiplyPointwise(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 921
    iget v2, v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    .line 922
    iget-object v1, v1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    .line 923
    iget v3, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    iget v4, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    add-int/2addr v4, v3

    shl-int/lit8 v4, v4, 0x1

    :goto_f
    if-ge v3, v4, :cond_40

    .line 926
    iget-object v5, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v12, v5, v3

    add-int/lit8 v14, v3, 0x1

    .line 927
    aget-wide v10, v5, v14

    .line 928
    aget-wide v15, v1, v2

    add-int/lit8 v6, v2, 0x1

    .line 929
    aget-wide v17, v1, v6

    neg-double v6, v10

    mul-double v19, v6, v17

    move-wide v6, v12

    move-wide v8, v15

    move-wide/from16 v21, v10

    move-wide/from16 v10, v19

    .line 930
    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v5, v3

    .line 931
    iget-object v5, v0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    mul-double v10, v21, v15

    move-wide v6, v12

    move-wide/from16 v8, v17

    invoke-static/range {v6 .. v11}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v6

    aput-wide v6, v5, v14

    add-int/lit8 v2, v2, 0x2

    add-int/lit8 v3, v3, 0x2

    goto :goto_f

    :cond_40
    return-void
.end method

.method part(II)D
    .registers 4

    .line 937
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p1, 0x1

    add-int/2addr p1, p2

    aget-wide p1, v0, p1

    return-wide p1
.end method

.method real(I)D
    .registers 5

    .line 941
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v1

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method real(ID)V
    .registers 6

    .line 945
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    shl-int/lit8 p1, p1, 0x1

    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    add-int/2addr p1, v1

    aput-wide p2, v0, p1

    return-void
.end method

.method set(IDD)V
    .registers 7

    .line 953
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result p1

    .line 954
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aput-wide p2, v0, p1

    add-int/lit8 p1, p1, 0x1

    .line 955
    aput-wide p4, v0, p1

    return-void
.end method

.method squarePointwise()V
    .registers 15

    .line 964
    iget v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->offset:I

    iget v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->length:I

    add-int/2addr v1, v0

    shl-int/lit8 v1, v1, 0x1

    :goto_7
    if-ge v0, v1, :cond_27

    .line 966
    iget-object v2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v9, v2, v0

    add-int/lit8 v11, v0, 0x1

    .line 967
    aget-wide v12, v2, v11

    neg-double v3, v12

    mul-double v7, v3, v12

    move-wide v3, v9

    move-wide v5, v9

    .line 968
    invoke-static/range {v3 .. v8}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v3

    aput-wide v3, v2, v0

    .line 969
    iget-object v2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v9, v3

    mul-double/2addr v9, v12

    aput-wide v9, v2, v11

    add-int/lit8 v0, v0, 0x2

    goto :goto_7

    :cond_27
    return-void
.end method

.method subtractInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 10

    .line 974
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v1, v0, v1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v3

    sub-double/2addr v1, v3

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 975
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide p1

    sub-double/2addr v1, p1

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtractTimesIInto(ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;ILcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 10

    .line 979
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v1

    aget-wide v1, v0, v1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v3

    add-double/2addr v1, v3

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 980
    iget-object v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    aget-wide v1, v0, p1

    invoke-virtual {p2, p3}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide p1

    sub-double/2addr v1, p1

    iput-wide v1, p4, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method timesTwoToThe(II)V
    .registers 11

    .line 984
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->realIdx(I)I

    move-result v0

    .line 985
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imagIdx(I)I

    move-result p1

    .line 986
    iget-object v1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    aget-wide v2, v1, v0

    .line 987
    aget-wide v4, v1, p1

    int-to-long v6, p2

    .line 988
    invoke-static {v2, v3, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleMath;->fastScalb(DJ)D

    move-result-wide v2

    aput-wide v2, v1, v0

    .line 989
    iget-object p2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->a:[D

    invoke-static {v4, v5, v6, v7}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleMath;->fastScalb(DJ)D

    move-result-wide v0

    aput-wide v0, p2, p1

    return-void
.end method

###### Class com.fasterxml.jackson.core.io.doubleparser.FftMultiplier.MutableComplex (com.fasterxml.jackson.core.io.doubleparser.FftMultiplier$MutableComplex)
.class final Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;
.super Ljava/lang/Object;
.source "FftMultiplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MutableComplex"
.end annotation


# instance fields
.field imag:D

.field real:D


# direct methods
.method constructor <init>()V
    .registers 1

    .line 996
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 7

    .line 1005
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v2

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1006
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide p1

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method add(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 6

    .line 1000
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1001
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method addInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 7

    .line 1014
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    add-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1015
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    add-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method addTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 7

    .line 1027
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v2

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1028
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide p1

    add-double/2addr v0, p1

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method addTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 6

    .line 1022
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1023
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method addTimesIInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 7

    .line 1036
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    sub-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1037
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    add-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method copyInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 5

    .line 1041
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    invoke-virtual {p1, p2, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    .line 1042
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    invoke-virtual {p1, p2, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    return-void
.end method

.method multiply(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 10

    .line 1046
    iget-wide v6, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1047
    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    neg-double v0, v0

    iget-wide v4, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double/2addr v4, v0

    move-wide v0, v6

    invoke-static/range {v0 .. v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1048
    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v4, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double/2addr v4, v0

    move-wide v0, v6

    invoke-static/range {v0 .. v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method multiplyConjugate(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 16

    .line 1055
    iget-wide v6, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1056
    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v4, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double/2addr v4, v0

    move-wide v0, v6

    invoke-static/range {v0 .. v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    neg-double v8, v6

    .line 1057
    iget-wide v10, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double v12, v0, v2

    invoke-static/range {v8 .. v13}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method set(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 5

    .line 1061
    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1062
    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method squareInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 8

    .line 1066
    iget-wide v2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    neg-double v4, v0

    mul-double/2addr v4, v0

    move-wide v0, v2

    invoke-static/range {v0 .. v5}, Lcom/fasterxml/jackson/core/io/doubleparser/FastDoubleSwar;->fma(DDD)D

    move-result-wide v0

    iput-wide v0, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 1067
    iget-wide v2, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    mul-double/2addr v2, v0

    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    mul-double/2addr v2, v0

    iput-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 7

    .line 1076
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide v2

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1077
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide p1

    sub-double/2addr v0, p1

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtract(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 6

    .line 1071
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1072
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtractInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 8

    .line 1086
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    sub-double/2addr v0, v2

    invoke-virtual {p2, p3, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(ID)V

    .line 1087
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    sub-double/2addr v0, v2

    invoke-virtual {p2, p3, v0, v1}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(ID)V

    return-void
.end method

.method subtractInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 7

    .line 1081
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    sub-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1082
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    sub-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtractTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;I)V
    .registers 7

    .line 1096
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->imag(I)D

    move-result-wide v2

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1097
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$ComplexVector;->real(I)D

    move-result-wide p1

    sub-double/2addr v0, p1

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtractTimesI(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 6

    .line 1091
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1092
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method

.method subtractTimesIInto(Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;)V
    .registers 7

    .line 1101
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    add-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    .line 1102
    iget-wide v0, p0, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    iget-wide v2, p1, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->real:D

    sub-double/2addr v0, v2

    iput-wide v0, p2, Lcom/fasterxml/jackson/core/io/doubleparser/FftMultiplier$MutableComplex;->imag:D

    return-void
.end method
