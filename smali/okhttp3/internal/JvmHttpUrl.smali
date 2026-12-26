###### Class okhttp3.internal.JvmHttpUrl (okhttp3.internal.JvmHttpUrl)
.class public final Lokhttp3/internal/JvmHttpUrl;
.super Ljava/lang/Object;
.source "-HttpUrlJvm.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002Ja\u0010\u0003\u001a\u00020\u0004*\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\u00042\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\n2\u0008\u0008\u0002\u0010\r\u001a\u00020\n2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0000\u00a2\u0006\u0002\u0008\u0010J[\u0010\u0011\u001a\u00020\u0012*\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\n2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0000\u00a2\u0006\u0002\u0008\u0015\u00a8\u0006\u0016"
    }
    d2 = {
        "Lokhttp3/internal/JvmHttpUrl;",
        "",
        "()V",
        "canonicalizeWithCharset",
        "",
        "pos",
        "",
        "limit",
        "encodeSet",
        "alreadyEncoded",
        "",
        "strict",
        "plusIsSpace",
        "unicodeAllowed",
        "charset",
        "Ljava/nio/charset/Charset;",
        "canonicalizeWithCharset$okhttp",
        "writeCanonicalized",
        "",
        "Lokio/Buffer;",
        "input",
        "writeCanonicalized$okhttp",
        "okhttp"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lokhttp3/internal/JvmHttpUrl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lokhttp3/internal/JvmHttpUrl;

    invoke-direct {v0}, Lokhttp3/internal/JvmHttpUrl;-><init>()V

    sput-object v0, Lokhttp3/internal/JvmHttpUrl;->INSTANCE:Lokhttp3/internal/JvmHttpUrl;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic canonicalizeWithCharset$okhttp$default(Lokhttp3/internal/JvmHttpUrl;Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;
    .registers 25

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    move v5, v2

    goto :goto_a

    :cond_9
    move v5, p2

    :goto_a
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_14

    .line 105
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    move v6, v1

    goto :goto_16

    :cond_14
    move/from16 v6, p3

    :goto_16
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_1c

    move v8, v2

    goto :goto_1e

    :cond_1c
    move/from16 v8, p5

    :goto_1e
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_24

    move v9, v2

    goto :goto_26

    :cond_24
    move/from16 v9, p6

    :goto_26
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_2c

    move v10, v2

    goto :goto_2e

    :cond_2c
    move/from16 v10, p7

    :goto_2e
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_34

    move v11, v2

    goto :goto_36

    :cond_34
    move/from16 v11, p8

    :goto_36
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_3d

    const/4 v0, 0x0

    move-object v12, v0

    goto :goto_3f

    :cond_3d
    move-object/from16 v12, p9

    :goto_3f
    move-object v3, p0

    move-object v4, p1

    move-object/from16 v7, p4

    .line 103
    invoke-virtual/range {v3 .. v12}, Lokhttp3/internal/JvmHttpUrl;->canonicalizeWithCharset$okhttp(Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final canonicalizeWithCharset$okhttp(Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 22

    move-object v2, p1

    move v4, p3

    move-object/from16 v5, p4

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodeSet"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    move v3, p2

    :goto_f
    if-ge v3, v4, :cond_6e

    .line 116
    invoke-virtual {p1, v3}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_4d

    const/16 v1, 0x7f

    if-eq v0, v1, :cond_4d

    const/16 v1, 0x80

    if-lt v0, v1, :cond_23

    if-eqz p8, :cond_4d

    .line 120
    :cond_23
    move-object v1, v5

    check-cast v1, Ljava/lang/CharSequence;

    int-to-char v6, v0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v1, v6, v9, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d

    const/16 v1, 0x25

    if-ne v0, v1, :cond_40

    if-eqz p5, :cond_4d

    if-eqz p6, :cond_40

    .line 122
    sget-object v1, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v1, p1, v3, p3}, Lokhttp3/internal/CommonHttpUrl;->isPercentEncoded$okhttp(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_4d

    :cond_40
    const/16 v1, 0x2b

    if-ne v0, v1, :cond_47

    if-eqz p7, :cond_47

    goto :goto_4d

    .line 140
    :cond_47
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr v3, v0

    goto :goto_f

    .line 125
    :cond_4d
    :goto_4d
    new-instance v11, Lokio/Buffer;

    invoke-direct {v11}, Lokio/Buffer;-><init>()V

    move v0, p2

    .line 126
    invoke-virtual {v11, p1, p2, v3}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;II)Lokio/Buffer;

    move-object v0, p0

    move-object v1, v11

    move-object v2, p1

    move v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    .line 127
    invoke-virtual/range {v0 .. v10}, Lokhttp3/internal/JvmHttpUrl;->writeCanonicalized$okhttp(Lokio/Buffer;Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;)V

    .line 138
    invoke-virtual {v11}, Lokio/Buffer;->readUtf8()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_6e
    move v0, p2

    .line 144
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "substring(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final writeCanonicalized$okhttp(Lokio/Buffer;Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;)V
    .registers 25

    move-object v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p10

    const-string v5, "<this>"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "input"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "encodeSet"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x0

    move/from16 v6, p3

    move-object v7, v5

    :goto_1c
    if-ge v6, v2, :cond_d3

    .line 42
    invoke-virtual {v1, v6}, Ljava/lang/String;->codePointAt(I)I

    move-result v8

    if-eqz p6, :cond_36

    const/16 v9, 0x9

    if-eq v8, v9, :cond_cc

    const/16 v9, 0xa

    if-eq v8, v9, :cond_cc

    const/16 v9, 0xc

    if-eq v8, v9, :cond_cc

    const/16 v9, 0xd

    if-ne v8, v9, :cond_36

    goto/16 :goto_cc

    .line 46
    :cond_36
    const-string v9, "+"

    const/16 v10, 0x20

    if-ne v8, v10, :cond_45

    const-string v11, " !\"#$&\'()+,/:;<=>?@[\\]^`{|}~"

    if-ne v3, v11, :cond_45

    .line 48
    invoke-virtual {p1, v9}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;)Lokio/Buffer;

    goto/16 :goto_cc

    :cond_45
    const/16 v11, 0x2b

    if-ne v8, v11, :cond_55

    if-eqz p8, :cond_55

    if-eqz p6, :cond_4e

    goto :goto_50

    .line 51
    :cond_4e
    const-string v9, "%2B"

    :goto_50
    invoke-virtual {p1, v9}, Lokio/Buffer;->writeUtf8(Ljava/lang/String;)Lokio/Buffer;

    goto/16 :goto_cc

    :cond_55
    const/16 v9, 0x25

    if-lt v8, v10, :cond_82

    const/16 v10, 0x7f

    if-eq v8, v10, :cond_82

    const/16 v10, 0x80

    if-lt v8, v10, :cond_63

    if-eqz p9, :cond_82

    .line 55
    :cond_63
    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    int-to-char v11, v8

    const/4 v12, 0x0

    const/4 v13, 0x2

    invoke-static {v10, v11, v12, v13, v5}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_82

    if-ne v8, v9, :cond_7e

    if-eqz p6, :cond_82

    if-eqz p7, :cond_7e

    .line 57
    sget-object v10, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v10, v1, v6, v2}, Lokhttp3/internal/CommonHttpUrl;->isPercentEncoded$okhttp(Ljava/lang/String;II)Z

    move-result v10

    if-nez v10, :cond_7e

    goto :goto_82

    .line 77
    :cond_7e
    invoke-virtual {p1, v8}, Lokio/Buffer;->writeUtf8CodePoint(I)Lokio/Buffer;

    goto :goto_cc

    :cond_82
    :goto_82
    if-nez v7, :cond_89

    .line 60
    new-instance v7, Lokio/Buffer;

    invoke-direct {v7}, Lokio/Buffer;-><init>()V

    :cond_89
    if-eqz v4, :cond_9d

    .line 63
    sget-object v10, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_94

    goto :goto_9d

    .line 66
    :cond_94
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v10

    add-int/2addr v10, v6

    invoke-virtual {v7, v1, v6, v10, v4}, Lokio/Buffer;->writeString(Ljava/lang/String;IILjava/nio/charset/Charset;)Lokio/Buffer;

    goto :goto_a0

    .line 64
    :cond_9d
    :goto_9d
    invoke-virtual {v7, v8}, Lokio/Buffer;->writeUtf8CodePoint(I)Lokio/Buffer;

    .line 69
    :goto_a0
    invoke-virtual {v7}, Lokio/Buffer;->exhausted()Z

    move-result v10

    if-nez v10, :cond_cc

    .line 70
    invoke-virtual {v7}, Lokio/Buffer;->readByte()B

    move-result v10

    and-int/lit16 v11, v10, 0xff

    .line 71
    invoke-virtual {p1, v9}, Lokio/Buffer;->writeByte(I)Lokio/Buffer;

    .line 72
    sget-object v12, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v12}, Lokhttp3/internal/CommonHttpUrl;->getHEX_DIGITS$okhttp()[C

    move-result-object v12

    shr-int/lit8 v11, v11, 0x4

    and-int/lit8 v11, v11, 0xf

    aget-char v11, v12, v11

    invoke-virtual {p1, v11}, Lokio/Buffer;->writeByte(I)Lokio/Buffer;

    .line 73
    sget-object v11, Lokhttp3/internal/CommonHttpUrl;->INSTANCE:Lokhttp3/internal/CommonHttpUrl;

    invoke-virtual {v11}, Lokhttp3/internal/CommonHttpUrl;->getHEX_DIGITS$okhttp()[C

    move-result-object v11

    and-int/lit8 v10, v10, 0xf

    aget-char v10, v11, v10

    invoke-virtual {p1, v10}, Lokio/Buffer;->writeByte(I)Lokio/Buffer;

    goto :goto_a0

    .line 79
    :cond_cc
    :goto_cc
    invoke-static {v8}, Ljava/lang/Character;->charCount(I)I

    move-result v8

    add-int/2addr v6, v8

    goto/16 :goto_1c

    :cond_d3
    return-void
.end method
