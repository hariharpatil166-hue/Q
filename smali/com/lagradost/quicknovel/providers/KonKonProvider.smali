###### Class com.lagradost.quicknovel.providers.KonKonProvider (com.lagradost.quicknovel.providers.KonKonProvider)
.class public final Lcom/lagradost/quicknovel/providers/KonKonProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;,
        Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKonKonProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KonKonProvider.kt\ncom/lagradost/quicknovel/providers/KonKonProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,257:1\n1#2:258\n1#2:269\n1#2:282\n1#2:312\n1#2:325\n1603#3,9:259\n1855#3:268\n1856#3:270\n1612#3:271\n1603#3,9:272\n1855#3:281\n1856#3:283\n1612#3:284\n1360#3:285\n1446#3,5:286\n1045#3:291\n1360#3:292\n1446#3,2:293\n1045#3:295\n1448#3,3:296\n766#3:299\n857#3,2:300\n1603#3,9:302\n1855#3:311\n1856#3:313\n1612#3:314\n1603#3,9:315\n1855#3:324\n1856#3:326\n1612#3:327\n*S KotlinDebug\n*F\n+ 1 KonKonProvider.kt\ncom/lagradost/quicknovel/providers/KonKonProvider\n*L\n147#1:269\n161#1:282\n199#1:312\n213#1:325\n147#1:259,9\n147#1:268\n147#1:270\n147#1:271\n161#1:272,9\n161#1:281\n161#1:283\n161#1:284\n193#1:285\n193#1:286,5\n194#1:291\n195#1:292\n195#1:293,2\n196#1:295\n195#1:296,3\n198#1:299\n198#1:300,2\n199#1:302,9\n199#1:311\n199#1:313\n199#1:314\n213#1:315,9\n213#1:324\n213#1:326\n213#1:327\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\r\u0018\u00002\u00020\u0001:\u000b456789:;<=>B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u001c\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0012\u0010\u001c\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u001f\u001a\u00020 H\u0002J \u0010!\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\"\u001a\u00020\u00042\u0006\u0010#\u001a\u00020\nH\u0082@\u00a2\u0006\u0002\u0010$J\u0018\u0010%\u001a\u0004\u0018\u00010&2\u0006\u0010\'\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010(J\u0018\u0010)\u001a\u0004\u0018\u00010\u00042\u0006\u0010\'\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010(J4\u0010*\u001a\u00020+2\u0006\u0010#\u001a\u00020\n2\u0008\u0010,\u001a\u0004\u0018\u00010\u00042\u0008\u0010-\u001a\u0004\u0018\u00010\u00042\u0008\u0010.\u001a\u0004\u0018\u00010\u0004H\u0096@\u00a2\u0006\u0002\u0010/J\u001c\u00100\u001a\u0008\u0012\u0004\u0012\u000202012\u0006\u00103\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010(R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u0006X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0014\u0010\u000f\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R#\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0018\u001a\u0004\u0008\u0015\u0010\u0016R\u0014\u0010\u0019\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011R\u000e\u0010\u001b\u001a\u00020\nX\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006?"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "api",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconBackgroundId",
        "",
        "getIconBackgroundId",
        "()Ljava/lang/Integer;",
        "iconId",
        "getIconId",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "getMapper",
        "()Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "mapper$delegate",
        "Lkotlin/Lazy;",
        "name",
        "getName",
        "pageSize",
        "getCoverUrl",
        "details",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
        "item",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
        "getNovelPage",
        "slug",
        "page",
        "(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "KonkonChapter",
        "KonkonChapterDetails",
        "KonkonChapterDetailsResponse",
        "KonkonDataListResponse",
        "KonkonGenre",
        "KonkonNovelDetails",
        "KonkonNovelDetailsResponse",
        "KonkonNovelItem",
        "KonkonPagination",
        "KonkonSearchResponse",
        "KonkonVolume",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final api:Ljava/lang/String;

.field private final hasMainPage:Z

.field private final iconBackgroundId:I

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper$delegate:Lkotlin/Lazy;

.field private final name:Ljava/lang/String;

.field private final pageSize:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 14
    const-string v0, "Konkon"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->name:Ljava/lang/String;

    .line 15
    const-string v0, "https://konkon.ink"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->mainUrl:Ljava/lang/String;

    .line 16
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_konkon:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->iconId:I

    .line 17
    sget v0, Lcom/lagradost/quicknovel/common/R$color;->white:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->iconBackgroundId:I

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->hasMainPage:Z

    .line 19
    const-string v0, "https://api-k.konkon.ink"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    const/16 v0, 0x14

    .line 20
    iput v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->pageSize:I

    .line 22
    sget-object v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->mapper$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Ljava/lang/String;
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)Ljava/lang/String;
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getNovelPage(Lcom/lagradost/quicknovel/providers/KonKonProvider;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 4

    .line 13
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getNovelPage(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Ljava/lang/String;
    .registers 5

    .line 120
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getFeaturedImageThumbMediumKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_13

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    if-nez v0, :cond_59

    .line 121
    :cond_16
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getFeaturedImageKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_28

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    if-nez v0, :cond_59

    .line 122
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getFeaturedImageThumbSmallKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3d

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_3d

    goto :goto_3e

    :cond_3d
    move-object v0, v1

    :goto_3e
    if-nez v0, :cond_59

    .line 123
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getFeaturedImage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_55

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_52

    goto :goto_53

    :cond_52
    move-object p1, v1

    :goto_53
    move-object v0, p1

    goto :goto_56

    :cond_55
    move-object v0, v1

    :goto_56
    if-nez v0, :cond_59

    return-object v1

    .line 127
    :cond_59
    :try_start_59
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object p1

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v2, "getBytes(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    .line 128
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/api/media/k/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_85} :catch_85

    :catch_85
    return-object v1
.end method

.method private final getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)Ljava/lang/String;
    .registers 5

    .line 105
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getFeaturedImageThumbMediumKey()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_13

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    if-nez v0, :cond_59

    .line 106
    :cond_16
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getFeaturedImageKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_28

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    if-nez v0, :cond_59

    .line 107
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getFeaturedImageThumbSmallKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3d

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_3d

    goto :goto_3e

    :cond_3d
    move-object v0, v1

    :goto_3e
    if-nez v0, :cond_59

    .line 108
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getFeaturedImage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_55

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_52

    goto :goto_53

    :cond_52
    move-object p1, v1

    :goto_53
    move-object v0, p1

    goto :goto_56

    :cond_55
    move-object v0, v1

    :goto_56
    if-nez v0, :cond_59

    return-object v1

    .line 112
    :cond_59
    :try_start_59
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object p1

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v2, "getBytes(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/api/media/k/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_85} :catch_85

    :catch_85
    return-object v1
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final getNovelPage(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 170
    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v4, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_d2

    goto/16 :goto_bb

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 172
    :try_start_3e
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    const-string v3, "UTF-8"

    move-object/from16 v6, p1

    invoke-static {v6, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "/api/public/novels/"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "?page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&per_page=100"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 173
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    const-string v6, "Referer"

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v17

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v4, v1

    move-object v1, v5

    move-object/from16 v5, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b9

    return-object v1

    :cond_b9
    move-object v1, v2

    move-object v2, v0

    :goto_bb
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 174
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    invoke-virtual {v2, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->getData()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    move-result-object v1
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_d1} :catch_d2

    goto :goto_d3

    :catch_d2
    const/4 v1, 0x0

    :goto_d3
    return-object v1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 18
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 17
    iget v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 16
    iget v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/LoadResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 180
    iget v5, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v5, :cond_74

    if-eq v5, v9, :cond_5e

    if-eq v5, v8, :cond_41

    if-ne v5, v7, :cond_39

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_33b

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    iget v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->I$1:I

    iget v5, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->I$0:I

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    iget-object v12, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_e7

    :cond_5e
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v28, v2

    move-object v2, v1

    move-object v1, v5

    move-object/from16 v5, v28

    goto :goto_a3

    :cond_74
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 181
    const-string v2, "/read/"

    invoke-static {v1, v2, v10, v8, v10}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x3f

    invoke-static {v2, v5, v10, v8, v10}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0x23

    invoke-static {v2, v5, v10, v8, v10}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-array v5, v9, [C

    const/16 v11, 0x2f

    aput-char v11, v5, v6

    invoke-static {v2, v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 182
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$2:Ljava/lang/Object;

    iput v9, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    invoke-direct {v0, v2, v9, v3}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getNovelPage(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_a2

    return-object v4

    :cond_a2
    move-object v11, v0

    :goto_a3
    check-cast v5, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    if-nez v5, :cond_a8

    return-object v10

    .line 183
    :cond_a8
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getChaptersPagination()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    move-result-object v12

    if-eqz v12, :cond_b9

    invoke-virtual {v12}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->getLastPage()Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_b9

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_ba

    :cond_b9
    move v12, v9

    :goto_ba
    invoke-static {v9, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 185
    new-array v13, v9, [Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    aput-object v5, v13, v6

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    if-le v12, v9, :cond_fc

    if-gt v8, v12, :cond_fc

    move-object v13, v1

    move v1, v8

    move-object v14, v11

    move-object v11, v5

    move v5, v12

    move-object v12, v2

    .line 188
    :goto_d0
    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v13, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v6, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$4:Ljava/lang/Object;

    iput v5, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->I$0:I

    iput v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->I$1:I

    iput v8, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    invoke-direct {v14, v12, v1, v3}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getNovelPage(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_e7

    return-object v4

    :cond_e7
    :goto_e7
    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    if-eqz v2, :cond_f2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_f2
    if-eq v1, v5, :cond_f7

    add-int/lit8 v1, v1, 0x1

    goto :goto_d0

    :cond_f7
    move-object/from16 v20, v11

    move-object/from16 v17, v13

    goto :goto_101

    :cond_fc
    move-object/from16 v17, v1

    move-object/from16 v20, v5

    move-object v14, v11

    .line 192
    :goto_101
    check-cast v6, Ljava/lang/Iterable;

    .line 285
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 286
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 287
    check-cast v5, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    .line 193
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getVolumes()Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_124

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    .line 287
    :cond_124
    check-cast v5, Ljava/lang/Iterable;

    .line 288
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_10e

    .line 290
    :cond_12a
    check-cast v1, Ljava/util/List;

    .line 285
    check-cast v1, Ljava/lang/Iterable;

    .line 291
    new-instance v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$$inlined$sortedBy$1;

    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$$inlined$sortedBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 292
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 293
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_146
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 294
    check-cast v5, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    .line 196
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->getChapters()Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_15c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    :cond_15c
    check-cast v5, Ljava/lang/Iterable;

    .line 295
    new-instance v6, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$lambda$14$$inlined$sortedBy$1;

    invoke-direct {v6}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$lambda$14$$inlined$sortedBy$1;-><init>()V

    check-cast v6, Ljava/util/Comparator;

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v5

    .line 294
    check-cast v5, Ljava/lang/Iterable;

    .line 296
    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_146

    .line 298
    :cond_16f
    check-cast v2, Ljava/util/List;

    .line 292
    check-cast v2, Ljava/lang/Iterable;

    .line 299
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 300
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_17e
    :goto_17e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    .line 198
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getStatus()Ljava/lang/String;

    move-result-object v6

    const-string v8, "published"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17e

    .line 300
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_17e

    .line 301
    :cond_19b
    check-cast v1, Ljava/util/List;

    .line 299
    check-cast v1, Ljava/lang/Iterable;

    .line 302
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 311
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1aa
    :goto_1aa
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_239

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 310
    check-cast v5, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    .line 200
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getTitle()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_231

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1c9

    goto :goto_231

    .line 201
    :cond_1c9
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getId()Ljava/lang/Long;

    move-result-object v8

    if-eqz v8, :cond_231

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 202
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked()Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v8, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1fe

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getUserHasAccess()Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v8, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1fe

    .line 203
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "\ud83d\udd12 "

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_1fe
    move-object/from16 v22, v6

    .line 204
    iget-object v6, v14, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/api/public/chapters/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 206
    move-object/from16 v21, v14

    check-cast v21, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;)V

    move-object/from16 v25, v6

    check-cast v25, Lkotlin/jvm/functions/Function1;

    const/16 v26, 0x4

    const/16 v27, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v27}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v5

    goto :goto_232

    :cond_231
    :goto_231
    move-object v5, v10

    :goto_232
    if-eqz v5, :cond_1aa

    .line 310
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1aa

    .line 314
    :cond_239
    move-object v1, v2

    check-cast v1, Ljava/util/List;

    .line 211
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_244

    const-string v2, "Untitled"

    :cond_244
    move-object/from16 v16, v2

    .line 212
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getGenres()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_250

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_250
    check-cast v2, Ljava/util/Collection;

    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getTags()Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_25c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    :cond_25c
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 315
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 324
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_26f
    :goto_26f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_285

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 323
    check-cast v6, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;

    .line 213
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_26f

    .line 323
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_26f

    .line 327
    :cond_285
    check-cast v5, Ljava/util/List;

    .line 315
    check-cast v5, Ljava/lang/Iterable;

    .line 214
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v22

    .line 216
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getDescription()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_29e

    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/nodes/Document;->text()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    goto :goto_2a0

    :cond_29e
    move-object/from16 v21, v10

    .line 218
    :goto_2a0
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getNovelStatus()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2b2

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "toLowerCase(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2b3

    :cond_2b2
    move-object v2, v10

    :goto_2b3
    if-eqz v2, :cond_30a

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_33c

    goto :goto_30a

    :sswitch_2bd
    const-string v5, "on hiatus"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ed

    goto :goto_30a

    :sswitch_2c6
    const-string v5, "cancelled"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d8

    goto :goto_30a

    :sswitch_2cf
    const-string v5, "canceled"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d8

    goto :goto_30a

    .line 221
    :cond_2d8
    sget-object v2, Lcom/lagradost/quicknovel/ReleaseStatus;->Dropped:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_307

    .line 218
    :sswitch_2db
    const-string v5, "complete"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_305

    goto :goto_30a

    :sswitch_2e4
    const-string v5, "hiatus"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ed

    goto :goto_30a

    .line 222
    :cond_2ed
    sget-object v2, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_307

    .line 218
    :sswitch_2f0
    const-string v5, "ongoing"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f9

    goto :goto_30a

    .line 219
    :cond_2f9
    sget-object v2, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_307

    .line 218
    :sswitch_2fc
    const-string v5, "completed"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_305

    goto :goto_30a

    .line 220
    :cond_305
    sget-object v2, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    :goto_307
    move-object/from16 v23, v2

    goto :goto_30c

    :cond_30a
    :goto_30a
    move-object/from16 v23, v10

    .line 226
    :goto_30c
    move-object v15, v14

    check-cast v15, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;

    const/16 v24, 0x0

    move-object/from16 v18, v2

    move-object/from16 v19, v14

    invoke-direct/range {v18 .. v24}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v20, v2

    check-cast v20, Lkotlin/jvm/functions/Function2;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->L$4:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    const/16 v19, 0x0

    const/16 v22, 0x8

    const/16 v23, 0x0

    move-object/from16 v18, v1

    move-object/from16 v21, v3

    invoke-static/range {v15 .. v23}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_33b

    return-object v4

    :cond_33b
    :goto_33b
    return-object v2

    :sswitch_data_33c
    .sparse-switch
        -0x539f09b5 -> :sswitch_2fc
        -0x4e97b885 -> :sswitch_2f0
        -0x4892816e -> :sswitch_2e4
        -0x23bacec7 -> :sswitch_2db
        -0x7577b67 -> :sswitch_2cf
        0x1c682951 -> :sswitch_2c6
        0x40a24ff3 -> :sswitch_2bd
    .end sparse-switch
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 235
    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    const-string v15, "script, style"

    const/4 v5, 0x2

    const/4 v14, 0x0

    const/4 v12, 0x1

    if-eqz v3, :cond_4e

    if-eq v3, v12, :cond_41

    if-ne v3, v5, :cond_39

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v14

    move-object/from16 v22, v15

    goto/16 :goto_154

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v14

    move-object/from16 v21, v15

    goto/16 :goto_c5

    :cond_4e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 236
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/api/public/chapters/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    move-object/from16 v13, p1

    invoke-static {v13, v1, v3, v5, v14}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_129

    .line 237
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "Referer"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v5

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move v1, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v20, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v21, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v1, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_c3

    return-object v1

    :cond_c3
    move-object v1, v2

    move-object v2, v0

    :goto_c5
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 238
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    invoke-virtual {v2, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    .line 239
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->getData()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    move-result-object v1

    if-nez v1, :cond_de

    return-object v20

    .line 241
    :cond_de
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->getLocked()Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fb

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked()Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10c

    :cond_fb
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->getUserHasAccess()Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10c

    .line 242
    const-string v1, "<p>This chapter is locked.</p>"

    return-object v1

    .line 245
    :cond_10c
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->getContent()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_113

    return-object v20

    .line 246
    :cond_113
    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    move-object/from16 v4, v21

    .line 247
    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 248
    invoke-virtual {v1}, Lorg/jsoup/nodes/Document;->body()Lorg/jsoup/nodes/Element;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_129
    move-object v1, v4

    move-object/from16 v20, v14

    move-object v4, v15

    .line 251
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v22, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_153

    return-object v1

    :cond_153
    move-object v1, v2

    :goto_154
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 252
    const-string v2, "article, .reader, .chapter-content"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_163

    return-object v20

    :cond_163
    move-object/from16 v2, v22

    .line 253
    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 254
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 134
    iget v4, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    const/4 v13, 0x1

    if-eqz v4, :cond_45

    if-ne v4, v13, :cond_3d

    iget v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->I$0:I

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v13

    goto/16 :goto_bc

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 140
    iget v2, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->pageSize:I

    mul-int/2addr v2, v1

    .line 141
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/api/public/novels_trending?limit="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    .line 142
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Referer"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v1, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->I$0:I

    iput v13, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move/from16 v21, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v22, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v22

    if-ne v3, v4, :cond_b9

    return-object v4

    :cond_b9
    move-object v4, v2

    move-object v2, v3

    move-object v3, v0

    :goto_bc
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 143
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    const-class v6, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    invoke-virtual {v5, v2, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    .line 144
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->getData()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_d8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 145
    :cond_d8
    check-cast v2, Ljava/lang/Iterable;

    add-int/lit8 v1, v1, -0x1

    iget v5, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider;->pageSize:I

    mul-int/2addr v1, v5

    invoke-static {v2, v1}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget v2, v3, Lcom/lagradost/quicknovel/providers/KonKonProvider;->pageSize:I

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    .line 147
    check-cast v1, Ljava/lang/Iterable;

    .line 259
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 268
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f8
    :goto_f8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_146

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 267
    check-cast v5, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    .line 148
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v7

    const/4 v6, 0x0

    if-nez v7, :cond_10c

    goto :goto_140

    .line 149
    :cond_10c
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getSlug()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_113

    goto :goto_140

    .line 150
    :cond_113
    move-object v6, v3

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/read/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;

    invoke-direct {v9, v3, v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)V

    move-object v10, v9

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_140
    if-eqz v6, :cond_f8

    .line 267
    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 271
    :cond_146
    check-cast v2, Ljava/util/List;

    .line 154
    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v1, v4, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v1
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 157
    iget v3, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    const/4 v6, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v6, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a9

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 158
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider;->api:Ljava/lang/String;

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/api/public/search?q="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 159
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v5, "Referer"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v5

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object/from16 v20, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_a8

    return-object v2

    :cond_a8
    move-object v2, v0

    :goto_a9
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 160
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    .line 161
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->getResults()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_c5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    :cond_c5
    check-cast v1, Ljava/lang/Iterable;

    .line 272
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 281
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d2
    :goto_d2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_120

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 280
    check-cast v4, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    .line 162
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v6

    const/4 v5, 0x0

    if-nez v6, :cond_e6

    goto :goto_11a

    .line 163
    :cond_e6
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->getSlug()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_ed

    goto :goto_11a

    .line 164
    :cond_ed
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/read/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;

    invoke-direct {v8, v2, v4}, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_11a
    if-eqz v5, :cond_d2

    .line 280
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d2

    .line 284
    :cond_120
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonChapter (com.lagradost.quicknovel.providers.KonKonProvider$KonkonChapter)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonChapter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008#\u0008\u0082\u0008\u0018\u00002\u00020\u0001Bi\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\t\u0012\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\n\u0008\u0001\u0010\u000c\u001a\u0004\u0018\u00010\u000b\u0012\n\u0008\u0001\u0010\r\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u000e\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u000fJ\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0013J\u000b\u0010 \u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u0010\u0010#\u001a\u0004\u0018\u00010\tH\u00c6\u0003\u00a2\u0006\u0002\u0010\u001aJ\u0010\u0010$\u001a\u0004\u0018\u00010\u000bH\u00c6\u0003\u00a2\u0006\u0002\u0010\u0015J\u0010\u0010%\u001a\u0004\u0018\u00010\u000bH\u00c6\u0003\u00a2\u0006\u0002\u0010\u0015J\u000b\u0010&\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\'\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003Jz\u0010(\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\t2\n\u0008\u0003\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\u0008\u0003\u0010\u000c\u001a\u0004\u0018\u00010\u000b2\n\u0008\u0003\u0010\r\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u000e\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010)J\u0013\u0010*\u001a\u00020\u000b2\u0008\u0010+\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010,\u001a\u00020\tH\u00d6\u0001J\t\u0010-\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\n\n\u0002\u0010\u0016\u001a\u0004\u0008\n\u0010\u0015R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0011R\u0015\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\n\n\u0002\u0010\u001b\u001a\u0004\u0008\u0019\u0010\u001aR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0011R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0011R\u0015\u0010\u000c\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\n\n\u0002\u0010\u0016\u001a\u0004\u0008\u001e\u0010\u0015\u00a8\u0006."
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
        "",
        "id",
        "",
        "title",
        "",
        "slug",
        "status",
        "sortOrder",
        "",
        "isLocked",
        "",
        "userHasAccess",
        "scheduledFor",
        "createdAt",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V",
        "getCreatedAt",
        "()Ljava/lang/String;",
        "getId",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getScheduledFor",
        "getSlug",
        "getSortOrder",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getStatus",
        "getTitle",
        "getUserHasAccess",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
        "equals",
        "other",
        "hashCode",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final createdAt:Ljava/lang/String;

.field private final id:Ljava/lang/Long;

.field private final isLocked:Ljava/lang/Boolean;

.field private final scheduledFor:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final sortOrder:Ljava/lang/Integer;

.field private final status:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final userHasAccess:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p5    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "sort_order"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "is_locked"
        .end annotation
    .end param
    .param p7    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user_has_access"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "scheduled_for"
        .end annotation
    .end param
    .param p9    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    .line 39
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    .line 41
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    .line 42
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    .line 43
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    .line 44
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    .line 45
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    .line 46
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;
    .registers 22

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    goto :goto_2b

    :cond_2a
    move-object v6, p5

    :goto_2b
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_32

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    goto :goto_34

    :cond_32
    move-object/from16 v7, p6

    :goto_34
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3b

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    goto :goto_3d

    :cond_3b
    move-object/from16 v8, p7

    :goto_3d
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_44

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    goto :goto_46

    :cond_44
    move-object/from16 v9, p8

    :goto_46
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_4d

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    goto :goto_4f

    :cond_4d
    move-object/from16 v1, p9

    :goto_4f
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component6()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component7()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;
    .registers 21
    .param p5    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "sort_order"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "is_locked"
        .end annotation
    .end param
    .param p7    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user_has_access"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "scheduled_for"
        .end annotation
    .end param
    .param p9    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param

    new-instance v10, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    move-object v0, v10

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    return-object v10
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6f

    return v2

    :cond_6f
    return v0
.end method

.method public final getCreatedAt()Ljava/lang/String;
    .registers 2

    .line 46
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/Long;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final getScheduledFor()Ljava/lang/String;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getSortOrder()Ljava/lang/Integer;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getStatus()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUserHasAccess()Ljava/lang/Boolean;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    if-nez v2, :cond_6d

    goto :goto_71

    :cond_6d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_71
    add-int/2addr v0, v1

    return v0
.end method

.method public final isLocked()Ljava/lang/Boolean;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 12

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->id:Ljava/lang/Long;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->slug:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->status:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->sortOrder:Ljava/lang/Integer;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->isLocked:Ljava/lang/Boolean;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->userHasAccess:Ljava/lang/Boolean;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->scheduledFor:Ljava/lang/String;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->createdAt:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "KonkonChapter(id="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", title="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", slug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sortOrder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isLocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", userHasAccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", scheduledFor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonChapterDetails (com.lagradost.quicknovel.providers.KonKonProvider$KonkonChapterDetails)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonChapterDetails"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0018\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001BE\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0001\u0010\t\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\u000bJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011JV\u0010\u001c\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0003\u0010\t\u001a\u0004\u0018\u00010\u00082\n\u0008\u0003\u0010\n\u001a\u0004\u0018\u00010\u0008H\u00c6\u0001\u00a2\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\u00082\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010 \u001a\u00020!H\u00d6\u0001J\t\u0010\"\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0015\u0010\t\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\t\u0010\u0011R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0013\u0010\u0011R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\rR\u0015\u0010\n\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0015\u0010\u0011\u00a8\u0006#"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;",
        "",
        "id",
        "",
        "title",
        "",
        "content",
        "locked",
        "",
        "isLocked",
        "userHasAccess",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V",
        "getContent",
        "()Ljava/lang/String;",
        "getId",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getLocked",
        "getTitle",
        "getUserHasAccess",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final content:Ljava/lang/String;

.field private final id:Ljava/lang/Long;

.field private final isLocked:Ljava/lang/Boolean;

.field private final locked:Ljava/lang/Boolean;

.field private final title:Ljava/lang/String;

.field private final userHasAccess:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V
    .registers 7
    .param p5    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "is_locked"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user_has_access"
        .end annotation
    .end param

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    .line 93
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    .line 94
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    .line 95
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    .line 96
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    .line 97
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    :cond_c
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    :cond_21
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_28

    iget-object p6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    :cond_28
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component5()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component6()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;
    .registers 15
    .param p5    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "is_locked"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user_has_access"
        .end annotation
    .end param

    new-instance v7, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    move-object v0, v7

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4e

    return v2

    :cond_4e
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/Long;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final getLocked()Ljava/lang/Boolean;
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUserHasAccess()Ljava/lang/Boolean;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    if-nez v2, :cond_46

    goto :goto_4a

    :cond_46
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_4a
    add-int/2addr v0, v1

    return v0
.end method

.method public final isLocked()Ljava/lang/Boolean;
    .registers 2

    .line 96
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->id:Ljava/lang/Long;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->content:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->locked:Ljava/lang/Boolean;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->isLocked:Ljava/lang/Boolean;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->userHasAccess:Ljava/lang/Boolean;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "KonkonChapterDetails(id="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", title="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", content="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", locked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isLocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", userHasAccess="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonChapterDetailsResponse (com.lagradost.quicknovel.providers.KonKonProvider$KonkonChapterDetailsResponse)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonChapterDetailsResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;",
        "(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)V
    .registers 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->copy(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;
    .registers 2

    .line 101
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapterDetails;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonChapterDetailsResponse(data="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonDataListResponse (com.lagradost.quicknovel.providers.KonKonProvider$KonkonDataListResponse)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonDataListResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
        "(Ljava/util/List;)V",
        "getData",
        "()Ljava/util/List;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;)V"
        }
    .end annotation

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonDataListResponse;->data:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonDataListResponse(data="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonGenre (com.lagradost.quicknovel.providers.KonKonProvider$KonkonGenre)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonGenre"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
        "",
        "name",
        "",
        "(Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonGenre(name="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonNovelDetails (com.lagradost.quicknovel.providers.KonKonProvider$KonkonNovelDetails)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonNovelDetails"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008%\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u00b1\u0001\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u000c\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\r\u001a\u0004\u0018\u00010\u0005\u0012\u000e\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u000e\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u000e\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f\u0012\n\u0008\u0001\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0002\u0010\u0016J\u0010\u0010*\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010#J\u000b\u0010+\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u0011\u0010,\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u00c6\u0003J\u0011\u0010-\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u00c6\u0003J\u0011\u0010.\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000fH\u00c6\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0015H\u00c6\u0003J\u000b\u00100\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00101\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00102\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00104\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u00107\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u00c8\u0001\u00108\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\n\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u000c\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\r\u001a\u0004\u0018\u00010\u00052\u0010\u0008\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\u0008\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\u0008\u0002\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f2\n\u0008\u0003\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u00c6\u0001\u00a2\u0006\u0002\u00109J\u0013\u0010:\u001a\u00020;2\u0008\u0010<\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010=\u001a\u00020>H\u00d6\u0001J\t\u0010?\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0018R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0018R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0018R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0018R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018R\u0019\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010$\u001a\u0004\u0008\"\u0010#R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u0018R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\u0018R\u0019\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\'\u0010!R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u0018R\u0019\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010!\u00a8\u0006@"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
        "",
        "id",
        "",
        "title",
        "",
        "slug",
        "novelStatus",
        "authorName",
        "description",
        "featuredImage",
        "featuredImageKey",
        "featuredImageThumbSmallKey",
        "featuredImageThumbMediumKey",
        "genres",
        "",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
        "tags",
        "volumes",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
        "chaptersPagination",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)V",
        "getAuthorName",
        "()Ljava/lang/String;",
        "getChaptersPagination",
        "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
        "getDescription",
        "getFeaturedImage",
        "getFeaturedImageKey",
        "getFeaturedImageThumbMediumKey",
        "getFeaturedImageThumbSmallKey",
        "getGenres",
        "()Ljava/util/List;",
        "getId",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "getNovelStatus",
        "getSlug",
        "getTags",
        "getTitle",
        "getVolumes",
        "component1",
        "component10",
        "component11",
        "component12",
        "component13",
        "component14",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final authorName:Ljava/lang/String;

.field private final chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

.field private final description:Ljava/lang/String;

.field private final featuredImage:Ljava/lang/String;

.field private final featuredImageKey:Ljava/lang/String;

.field private final featuredImageThumbMediumKey:Ljava/lang/String;

.field private final featuredImageThumbSmallKey:Ljava/lang/String;

.field private final genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/Long;

.field private final novelStatus:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Ljava/lang/String;

.field private final volumes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)V
    .registers 15
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_status"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "author_name"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_key"
        .end annotation
    .end param
    .param p9    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_small_key"
        .end annotation
    .end param
    .param p10    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_medium_key"
        .end annotation
    .end param
    .param p14    # Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapters_pagination"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
            ")V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    .line 64
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    .line 65
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    .line 66
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    .line 67
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    .line 68
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    .line 69
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    .line 70
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    .line 71
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    .line 72
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    .line 73
    iput-object p11, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    .line 74
    iput-object p12, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    .line 75
    iput-object p13, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    .line 76
    iput-object p14, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;
    .registers 32

    move-object v0, p0

    move/from16 v1, p15

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    goto :goto_c

    :cond_a
    move-object/from16 v2, p1

    :goto_c
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_13

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    goto :goto_15

    :cond_13
    move-object/from16 v3, p2

    :goto_15
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1c

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    goto :goto_1e

    :cond_1c
    move-object/from16 v4, p3

    :goto_1e
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_25

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    goto :goto_27

    :cond_25
    move-object/from16 v5, p4

    :goto_27
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_40

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    goto :goto_42

    :cond_40
    move-object/from16 v8, p7

    :goto_42
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_49

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    goto :goto_4b

    :cond_49
    move-object/from16 v9, p8

    :goto_4b
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_52

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    goto :goto_54

    :cond_52
    move-object/from16 v10, p9

    :goto_54
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_5b

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    goto :goto_5d

    :cond_5b
    move-object/from16 v11, p10

    :goto_5d
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_64

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    goto :goto_66

    :cond_64
    move-object/from16 v12, p11

    :goto_66
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_6d

    iget-object v13, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    goto :goto_6f

    :cond_6d
    move-object/from16 v13, p12

    :goto_6f
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_76

    iget-object v14, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    goto :goto_78

    :cond_76
    move-object/from16 v14, p13

    :goto_78
    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_7f

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    goto :goto_81

    :cond_7f
    move-object/from16 v1, p14

    :goto_81
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-object/from16 p12, v13

    move-object/from16 p13, v14

    move-object/from16 p14, v1

    invoke-virtual/range {p0 .. p14}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final component10()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final component12()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final component13()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    return-object v0
.end method

.method public final component14()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;
    .registers 31
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_status"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "author_name"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_key"
        .end annotation
    .end param
    .param p9    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_small_key"
        .end annotation
    .end param
    .param p10    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_medium_key"
        .end annotation
    .end param
    .param p14    # Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapters_pagination"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
            ")",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;"
        }
    .end annotation

    new-instance v15, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    move-object v0, v15

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    invoke-direct/range {v0 .. v14}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;)V

    return-object v15
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a

    return v2

    :cond_7a
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    return v2

    :cond_85
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_90

    return v2

    :cond_90
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9b

    return v2

    :cond_9b
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a6

    return v2

    :cond_a6
    return v0
.end method

.method public final getAuthorName()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    return-object v0
.end method

.method public final getChaptersPagination()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImage()Ljava/lang/String;
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageKey()Ljava/lang/String;
    .registers 2

    .line 70
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageThumbMediumKey()Ljava/lang/String;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageThumbSmallKey()Ljava/lang/String;
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenres()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final getId()Ljava/lang/Long;
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final getNovelStatus()Ljava/lang/String;
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonGenre;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getVolumes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    if-nez v2, :cond_6e

    move v2, v1

    goto :goto_72

    :cond_6e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_72
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    if-nez v2, :cond_7b

    move v2, v1

    goto :goto_7f

    :cond_7b
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_7f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    if-nez v2, :cond_88

    move v2, v1

    goto :goto_8c

    :cond_88
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_8c
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    if-nez v2, :cond_95

    move v2, v1

    goto :goto_99

    :cond_95
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_99
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    if-nez v2, :cond_a2

    move v2, v1

    goto :goto_a6

    :cond_a2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_a6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    if-nez v2, :cond_ae

    goto :goto_b2

    :cond_ae
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->hashCode()I

    move-result v1

    :goto_b2
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->id:Ljava/lang/Long;

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->title:Ljava/lang/String;

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->slug:Ljava/lang/String;

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->novelStatus:Ljava/lang/String;

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->authorName:Ljava/lang/String;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->description:Ljava/lang/String;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImage:Ljava/lang/String;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageKey:Ljava/lang/String;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbSmallKey:Ljava/lang/String;

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->featuredImageThumbMediumKey:Ljava/lang/String;

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->genres:Ljava/util/List;

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->tags:Ljava/util/List;

    iget-object v13, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->volumes:Ljava/util/List;

    iget-object v14, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->chaptersPagination:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v0, "KonkonNovelDetails(id="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", slug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", novelStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", authorName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageThumbSmallKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageThumbMediumKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", volumes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chaptersPagination="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonNovelDetailsResponse (com.lagradost.quicknovel.providers.KonKonProvider$KonkonNovelDetailsResponse)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonNovelDetailsResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
        "(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->copy(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetailsResponse;->data:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonNovelDetailsResponse(data="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonNovelItem (com.lagradost.quicknovel.providers.KonKonProvider$KonkonNovelItem)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonNovelItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u001d\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B_\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u000cJ\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0013J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003Jn\u0010 \u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\t\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\n\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020#2\u0008\u0010$\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010%\u001a\u00020&H\u00d6\u0001J\t\u0010\'\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000eR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000eR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u000eR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000e\u00a8\u0006("
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
        "",
        "id",
        "",
        "title",
        "",
        "slug",
        "novelStatus",
        "featuredImage",
        "featuredImageKey",
        "featuredImageThumbSmallKey",
        "featuredImageThumbMediumKey",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getFeaturedImage",
        "()Ljava/lang/String;",
        "getFeaturedImageKey",
        "getFeaturedImageThumbMediumKey",
        "getFeaturedImageThumbSmallKey",
        "getId",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "getNovelStatus",
        "getSlug",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final featuredImage:Ljava/lang/String;

.field private final featuredImageKey:Ljava/lang/String;

.field private final featuredImageThumbMediumKey:Ljava/lang/String;

.field private final featuredImageThumbSmallKey:Ljava/lang/String;

.field private final id:Ljava/lang/Long;

.field private final novelStatus:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_status"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image"
        .end annotation
    .end param
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_key"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_small_key"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_medium_key"
        .end annotation
    .end param

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    .line 28
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    .line 29
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    .line 31
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    .line 32
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    .line 33
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    .line 34
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;
    .registers 20

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    goto :goto_2b

    :cond_2a
    move-object v6, p5

    :goto_2b
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_32

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    goto :goto_33

    :cond_32
    move-object v7, p6

    :goto_33
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3a

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    goto :goto_3c

    :cond_3a
    move-object/from16 v8, p7

    :goto_3c
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_43

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    goto :goto_45

    :cond_43
    move-object/from16 v1, p8

    :goto_45
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;
    .registers 19
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_status"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image"
        .end annotation
    .end param
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_key"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_small_key"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "featured_image_thumb_medium_key"
        .end annotation
    .end param

    new-instance v9, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;-><init>(Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v9
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_64

    return v2

    :cond_64
    return v0
.end method

.method public final getFeaturedImage()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageKey()Ljava/lang/String;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageThumbMediumKey()Ljava/lang/String;
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getFeaturedImageThumbSmallKey()Ljava/lang/String;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/Long;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final getNovelStatus()Ljava/lang/String;
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    if-nez v2, :cond_60

    goto :goto_64

    :cond_60
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_64
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->id:Ljava/lang/Long;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->slug:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->novelStatus:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImage:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageKey:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbSmallKey:Ljava/lang/String;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;->featuredImageThumbMediumKey:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "KonkonNovelItem(id="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", title="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", slug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", novelStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageThumbSmallKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", featuredImageThumbMediumKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonPagination (com.lagradost.quicknovel.providers.KonKonProvider$KonkonPagination)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonPagination"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0006J\u001a\u0010\t\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\nJ\u0013\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
        "",
        "lastPage",
        "",
        "(Ljava/lang/Integer;)V",
        "getLastPage",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "copy",
        "(Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final lastPage:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;)V
    .registers 2
    .param p1    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "last_page"
        .end annotation
    .end param

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->copy(Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;
    .registers 3
    .param p1    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "last_page"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;-><init>(Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getLastPage()Ljava/lang/Integer;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonPagination;->lastPage:Ljava/lang/Integer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonPagination(lastPage="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonSearchResponse (com.lagradost.quicknovel.providers.KonKonProvider$KonkonSearchResponse)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonSearchResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;",
        "",
        "results",
        "",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
        "(Ljava/util/List;)V",
        "getResults",
        "()Ljava/util/List;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;)V"
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonSearchResponse;->results:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "KonkonSearchResponse(results="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.KonkonVolume (com.lagradost.quicknovel.providers.KonKonProvider$KonkonVolume)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;
.super Ljava/lang/Object;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "KonkonVolume"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0003J,\u0010\u000f\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0002\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
        "",
        "order",
        "",
        "chapters",
        "",
        "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
        "(Ljava/lang/Integer;Ljava/util/List;)V",
        "getChapters",
        "()Ljava/util/List;",
        "getOrder",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Integer;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
            ">;"
        }
    .end annotation
.end field

.field private final order:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
            ">;)V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    .line 51
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;Ljava/lang/Integer;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->copy(Ljava/lang/Integer;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/Integer;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;-><init>(Ljava/lang/Integer;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getChapters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final getOrder()Ljava/lang/Integer;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    if-nez v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_16
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->order:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->chapters:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "KonkonVolume(order="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", chapters="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.KonKonProvider$getNovelPage$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->getNovelPage(Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider"
    f = "KonKonProvider.kt"
    i = {
        0x0
    }
    l = {
        0xad
    }
    m = "getNovelPage"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$getNovelPage$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->access$getNovelPage(Lcom/lagradost/quicknovel/providers/KonKonProvider;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.C00851 (com.lagradost.quicknovel.providers.KonKonProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider"
    f = "KonKonProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xb6,
        0xbc,
        0xe2
    }
    m = "load"
    n = {
        "this",
        "url",
        "slug",
        "this",
        "url",
        "slug",
        "firstPage",
        "pages",
        "lastPage",
        "p"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "I$1"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.KonKonProvider$load$3)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "KonKonProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/lagradost/quicknovel/StreamResponse;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/StreamResponse;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider$load$3"
    f = "KonKonProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $firstPage:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

.field final synthetic $genresText:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

.field final synthetic $summaryText:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$firstPage:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$summaryText:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$genresText:Ljava/util/List;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v7, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$firstPage:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$summaryText:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$genresText:Ljava/util/List;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;-><init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public final invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/StreamResponse;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 226
    iget v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->label:I

    if-nez v0, :cond_3b

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 227
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$firstPage:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->access$getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$firstPage:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelDetails;->getAuthorName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 229
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$summaryText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$genresText:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 231
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$3;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 232
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 226
    :cond_3b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.C00861 (com.lagradost.quicknovel.providers.KonKonProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider"
    f = "KonKonProvider.kt"
    i = {
        0x0
    }
    l = {
        0xed,
        0xfb
    }
    m = "loadHtml"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.C00871 (com.lagradost.quicknovel.providers.KonKonProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider"
    f = "KonKonProvider.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x8e
    }
    m = "loadMainPage"
    n = {
        "this",
        "url",
        "page"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider.C00881 (com.lagradost.quicknovel.providers.KonKonProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "KonKonProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.KonKonProvider"
    f = "KonKonProvider.kt"
    i = {
        0x0
    }
    l = {
        0x9f
    }
    m = "search"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$load$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.KonKonProvider$load$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/KonKonProvider$load$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 KonKonProvider.kt\ncom/lagradost/quicknovel/providers/KonKonProvider\n*L\n1#1,328:1\n194#2:329\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->getOrder()Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_f

    :cond_e
    move p1, v0

    :goto_f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonVolume;->getOrder()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$load$chapters$5$1 (com.lagradost.quicknovel.providers.KonKonProvider$load$chapters$5$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "KonKonProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $ch:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;->$ch:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 206
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 6

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;->$ch:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getScheduledFor()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const-string v2, "T"

    const/4 v3, 0x0

    if-eqz v0, :cond_1a

    invoke-static {v0, v2, v3, v1, v3}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_18

    goto :goto_1a

    :cond_18
    move-object v3, v0

    goto :goto_26

    :cond_1a
    :goto_1a
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$load$chapters$5$1;->$ch:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getCreatedAt()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-static {v0, v2, v3, v1, v3}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :cond_26
    :goto_26
    invoke-virtual {p1, v3}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$load$lambda$14$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.KonKonProvider$load$lambda$14$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/KonKonProvider$load$lambda$14$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 KonKonProvider.kt\ncom/lagradost/quicknovel/providers/KonKonProvider\n*L\n1#1,328:1\n196#2:329\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getSortOrder()Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_f

    :cond_e
    move p1, v0

    :goto_f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonChapter;->getSortOrder()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.KonKonProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "KonKonProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 150
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->access$getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$mapper$2 (com.lagradost.quicknovel.providers.KonKonProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "KonKonProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 4

    .line 23
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 22
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/KonKonProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.KonKonProvider$search$2$1 (com.lagradost.quicknovel.providers.KonKonProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "KonKonProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/KonKonProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 164
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/KonKonProvider;

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/KonKonProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/providers/KonKonProvider;->access$getCoverUrl(Lcom/lagradost/quicknovel/providers/KonKonProvider;Lcom/lagradost/quicknovel/providers/KonKonProvider$KonkonNovelItem;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
