###### Class okhttp3.internal.HttpUrlCommon (okhttp3.internal.HttpUrlCommon)
.class public final Lokhttp3/internal/HttpUrlCommon;
.super Ljava/lang/Object;
.source "-HttpUrlJvm.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002JU\u0010\u0003\u001a\u00020\u0004*\u00020\u00042\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\u00042\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\n2\u0008\u0008\u0002\u0010\r\u001a\u00020\nH\u0000\u00a2\u0006\u0002\u0008\u000eJ1\u0010\u000f\u001a\u00020\u0010*\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\nH\u0000\u00a2\u0006\u0002\u0008\u0013\u00a8\u0006\u0014"
    }
    d2 = {
        "Lokhttp3/internal/HttpUrlCommon;",
        "",
        "()V",
        "canonicalize",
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
        "canonicalize$okhttp",
        "writePercentDecoded",
        "",
        "Lokio/Buffer;",
        "encoded",
        "writePercentDecoded$okhttp",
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
.field public static final INSTANCE:Lokhttp3/internal/HttpUrlCommon;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lokhttp3/internal/HttpUrlCommon;

    invoke-direct {v0}, Lokhttp3/internal/HttpUrlCommon;-><init>()V

    sput-object v0, Lokhttp3/internal/HttpUrlCommon;->INSTANCE:Lokhttp3/internal/HttpUrlCommon;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic canonicalize$okhttp$default(Lokhttp3/internal/HttpUrlCommon;Ljava/lang/String;IILjava/lang/String;ZZZZILjava/lang/Object;)Ljava/lang/String;
    .registers 22

    and-int/lit8 v0, p9, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move v4, v1

    goto :goto_8

    :cond_7
    move v4, p2

    :goto_8
    and-int/lit8 v0, p9, 0x2

    if-eqz v0, :cond_12

    .line 32
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    move v5, v0

    goto :goto_13

    :cond_12
    move v5, p3

    :goto_13
    and-int/lit8 v0, p9, 0x8

    if-eqz v0, :cond_19

    move v7, v1

    goto :goto_1b

    :cond_19
    move/from16 v7, p5

    :goto_1b
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_21

    move v8, v1

    goto :goto_23

    :cond_21
    move/from16 v8, p6

    :goto_23
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_29

    move v9, v1

    goto :goto_2b

    :cond_29
    move/from16 v9, p7

    :goto_2b
    and-int/lit8 v0, p9, 0x40

    if-eqz v0, :cond_31

    move v10, v1

    goto :goto_33

    :cond_31
    move/from16 v10, p8

    :goto_33
    move-object v2, p0

    move-object v3, p1

    move-object v6, p4

    .line 177
    invoke-virtual/range {v2 .. v10}, Lokhttp3/internal/HttpUrlCommon;->canonicalize$okhttp(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final canonicalize$okhttp(Ljava/lang/String;IILjava/lang/String;ZZZZ)Ljava/lang/String;
    .registers 22

    const-string v0, "<this>"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encodeSet"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 186
    sget-object v1, Lokhttp3/internal/JvmHttpUrl;->INSTANCE:Lokhttp3/internal/JvmHttpUrl;

    const/16 v11, 0x80

    const/4 v12, 0x0

    const/4 v10, 0x0

    move v3, p2

    move/from16 v4, p3

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-static/range {v1 .. v12}, Lokhttp3/internal/JvmHttpUrl;->canonicalizeWithCharset$okhttp$default(Lokhttp3/internal/JvmHttpUrl;Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writePercentDecoded$okhttp(Lokio/Buffer;Ljava/lang/String;IIZ)V
    .registers 11

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encoded"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_a
    if-ge p3, p4, :cond_52

    .line 158
    invoke-virtual {p2, p3}, Ljava/lang/String;->codePointAt(I)I

    move-result v0

    const/16 v1, 0x25

    if-ne v0, v1, :cond_3b

    add-int/lit8 v1, p3, 0x2

    if-ge v1, p4, :cond_3b

    add-int/lit8 v2, p3, 0x1

    .line 160
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lokhttp3/internal/_UtilCommonKt;->parseHexDigit(C)I

    move-result v2

    .line 161
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lokhttp3/internal/_UtilCommonKt;->parseHexDigit(C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v2, v4, :cond_49

    if-eq v3, v4, :cond_49

    shl-int/lit8 p3, v2, 0x4

    add-int/2addr p3, v3

    .line 163
    invoke-virtual {p1, p3}, Lokio/Buffer;->writeByte(I)Lokio/Buffer;

    .line 165
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result p3

    add-int/2addr p3, v1

    goto :goto_a

    :cond_3b
    const/16 v1, 0x2b

    if-ne v0, v1, :cond_49

    if-eqz p5, :cond_49

    const/16 v0, 0x20

    .line 169
    invoke-virtual {p1, v0}, Lokio/Buffer;->writeByte(I)Lokio/Buffer;

    add-int/lit8 p3, p3, 0x1

    goto :goto_a

    .line 173
    :cond_49
    invoke-virtual {p1, v0}, Lokio/Buffer;->writeUtf8CodePoint(I)Lokio/Buffer;

    .line 174
    invoke-static {v0}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr p3, v0

    goto :goto_a

    :cond_52
    return-void
.end method
