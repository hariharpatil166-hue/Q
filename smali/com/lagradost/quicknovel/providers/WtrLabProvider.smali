###### Class com.lagradost.quicknovel.providers.WtrLabProvider (com.lagradost.quicknovel.providers.WtrLabProvider)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;,
        Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWtrLabProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WtrLabProvider.kt\ncom/lagradost/quicknovel/providers/WtrLabProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,465:1\n1#2:466\n1#2:489\n1#2:502\n1549#3:467\n1620#3,3:468\n1549#3:471\n1620#3,3:472\n1549#3:475\n1620#3,3:476\n1603#3,9:479\n1855#3:488\n1856#3:490\n1612#3:491\n1603#3,9:492\n1855#3:501\n1856#3:503\n1612#3:504\n1549#3:505\n1620#3,3:506\n1549#3:509\n1620#3,3:510\n800#3,11:513\n800#3,11:524\n1559#3:535\n1590#3,4:536\n1549#3:540\n1620#3,3:541\n*S KotlinDebug\n*F\n+ 1 WtrLabProvider.kt\ncom/lagradost/quicknovel/providers/WtrLabProvider\n*L\n209#1:489\n237#1:502\n125#1:467\n125#1:468,3\n140#1:471\n140#1:472,3\n156#1:475\n156#1:476,3\n209#1:479,9\n209#1:488\n209#1:490\n209#1:491\n237#1:492,9\n237#1:501\n237#1:503\n237#1:504\n265#1:505\n265#1:506,3\n328#1:509\n328#1:510,3\n337#1:513,11\n345#1:524,11\n408#1:535\n408#1:536,4\n423#1:540\n423#1:541,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u001f\u0018\u00002\u00020\u0001:\u0011NOPQRSTUVWXYZ[\\]^B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u00042\u0006\u0010$\u001a\u00020\u0004H\u0002J$\u0010%\u001a\u0008\u0012\u0004\u0012\u00020\'0&2\u0006\u0010(\u001a\u00020\r2\u0006\u0010)\u001a\u00020\u0004H\u0082@\u00a2\u0006\u0002\u0010*J\u000e\u0010+\u001a\u00020\u0004H\u0082@\u00a2\u0006\u0002\u0010,J\u0018\u0010-\u001a\u0004\u0018\u00010\u00042\u0006\u0010.\u001a\u00020/H\u0082@\u00a2\u0006\u0002\u00100J\u001c\u00101\u001a\u0008\u0012\u0004\u0012\u0002020&2\u0006\u00103\u001a\u00020\u0004H\u0086@\u00a2\u0006\u0002\u00104J\u0018\u00105\u001a\u0004\u0018\u0001062\u0006\u00103\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J\u0018\u00107\u001a\u0004\u0018\u00010\u00042\u0006\u00103\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J4\u00108\u001a\u0002092\u0006\u0010:\u001a\u00020\r2\u0008\u0010;\u001a\u0004\u0018\u00010\u00042\u0008\u0010<\u001a\u0004\u0018\u00010\u00042\u0008\u0010=\u001a\u0004\u0018\u00010\u0004H\u0096@\u00a2\u0006\u0002\u0010>J,\u0010?\u001a\u0008\u0012\u0004\u0012\u00020@0&2\u0006\u00103\u001a\u00020\u00042\u0006\u0010:\u001a\u00020\r2\u0006\u0010A\u001a\u00020\u0007H\u0096@\u00a2\u0006\u0002\u0010BJ\u0014\u0010C\u001a\u0004\u0018\u00010\u00042\u0008\u00103\u001a\u0004\u0018\u00010\u0004H\u0002J\u001e\u0010D\u001a\u00020\u00042\u0006\u0010E\u001a\u00020\u00042\u000c\u0010F\u001a\u0008\u0012\u0004\u0012\u00020\u00040&H\u0002J\u001c\u0010G\u001a\u0008\u0012\u0004\u0012\u0002020&2\u0006\u0010H\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J\"\u0010I\u001a\u0008\u0012\u0004\u0012\u00020\u00040&2\u000c\u0010J\u001a\u0008\u0012\u0004\u0012\u00020\u00040&H\u0082@\u00a2\u0006\u0002\u0010KJ\u001c\u0010L\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010&*\u00020\u00042\u0006\u0010M\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0014\u0010\u000c\u001a\u00020\rX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R#\u0010\u0013\u001a\n \u0015*\u0004\u0018\u00010\u00140\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0018\u0010\u0019\u001a\u0004\u0008\u0016\u0010\u0017R\u0014\u0010\u001a\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0012R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001dX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001f\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\t\u00a8\u0006_"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "TAG",
        "",
        "cachedBuildId",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "hasReviews",
        "getHasReviews",
        "iconId",
        "",
        "getIconId",
        "()Ljava/lang/Integer;",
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
        "novelIdRequired",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "sourceLang",
        "usesCloudFlareKiller",
        "getUsesCloudFlareKiller",
        "decrypt",
        "",
        "encrypted",
        "encKey",
        "fetchAllChapters",
        "",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "rawId",
        "slug",
        "(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getBuildId",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getEncryptionKey",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadReviews",
        "Lcom/lagradost/quicknovel/UserReview;",
        "showSpoilers",
        "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "proxyImageUrl",
        "replaceGlossary",
        "text",
        "dictionary",
        "search",
        "query",
        "translateToEnglish",
        "data",
        "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "match",
        "regex",
        "WtrApiChapter",
        "WtrChapterResponse",
        "WtrContentBody",
        "WtrContentDataWrapper",
        "WtrContentResponse",
        "WtrFinderResponse",
        "WtrGlossaryData",
        "WtrPageProps",
        "WtrRecentItem",
        "WtrRecentResponse",
        "WtrRelatedInnerData",
        "WtrRelatedItem",
        "WtrRelatedResponse",
        "WtrReviewItem",
        "WtrReviewResponse",
        "WtrSerieData",
        "WtrSerieWrapper",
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
.field private final TAG:Ljava/lang/String;

.field private cachedBuildId:Ljava/lang/String;

.field private final hasMainPage:Z

.field private final hasReviews:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper$delegate:Lkotlin/Lazy;

.field private final name:Ljava/lang/String;

.field private final novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sourceLang:Ljava/lang/String;

.field private final usesCloudFlareKiller:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 17
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 18
    const-string v0, "WTR-LAB"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->name:Ljava/lang/String;

    .line 19
    const-string v0, "https://wtr-lab.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->hasMainPage:Z

    .line 21
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_wtrlab:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->iconId:I

    .line 22
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->usesCloudFlareKiller:Z

    .line 23
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->hasReviews:Z

    .line 25
    sget-object v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->mapper$delegate:Lkotlin/Lazy;

    .line 30
    const-string v0, "en/"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->sourceLang:Ljava/lang/String;

    .line 31
    const-string v0, "WtrLabProvider"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->TAG:Ljava/lang/String;

    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public static final synthetic access$fetchAllChapters(Lcom/lagradost/quicknovel/providers/WtrLabProvider;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 4

    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->fetchAllChapters(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getBuildId(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 2

    .line 17
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getBuildId(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getEncryptionKey(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getEncryptionKey(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 17
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->proxyImageUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$replaceGlossary(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->replaceGlossary(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$translateToEnglish(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->translateToEnglish(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 14

    .line 377
    const-string v0, "arr:"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 378
    :try_start_5
    invoke-static {p1, v0, v3, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    .line 379
    invoke-static {p1, v0, v3, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "str:"

    invoke-static {p1, v0, v3, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    :cond_17
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 380
    :cond_21
    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v6, p1, [Ljava/lang/String;

    const-string v0, ":"

    aput-object v0, v6, v3

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 381
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x3

    if-eq v1, v5, :cond_3d

    const-string p1, "Invalid encrypted format"

    return-object p1

    .line 383
    :cond_3d
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 384
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 385
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    const/16 v3, 0x20

    .line 387
    invoke-static {p2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const-string v3, "getBytes(...)"

    invoke-static {p2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    const-string v3, "AES/GCM/NoPadding"

    invoke-static {v3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    .line 390
    new-instance v5, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v6, 0x80

    invoke-direct {v5, v6, v1}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    .line 391
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v6, "AES"

    invoke-direct {v1, p2, v6}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 392
    check-cast v1, Ljava/security/Key;

    check-cast v5, Ljava/security/spec/AlgorithmParameterSpec;

    invoke-virtual {v3, v2, v1, v5}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 394
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, p1}, Lkotlin/collections/ArraysKt;->plus([B[B)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    .line 395
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    if-eqz v4, :cond_ab

    .line 398
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object p1

    const-class v0, Ljava/util/List;

    invoke-virtual {p1, p2, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    .line 397
    :cond_ab
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_ae} :catch_af

    return-object p2

    :catch_af
    move-exception p1

    .line 403
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Decryption error: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final fetchAllChapters(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p3

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 254
    iget v4, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    const/4 v5, 0x1

    if-eqz v4, :cond_50

    if-ne v4, v5, :cond_48

    iget v4, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$2:I

    iget v6, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$1:I

    iget v7, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$0:I

    iget-object v8, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$2:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    :try_start_3e
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_41} :catch_189

    move-object v15, v8

    move-object v14, v10

    move v8, v6

    move-object v6, v1

    move-object v1, v9

    goto/16 :goto_e3

    :cond_48
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_50
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 255
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    const/16 v4, 0xfa

    move-object v15, v0

    move-object v14, v2

    move v6, v4

    move v7, v5

    move/from16 v0, p1

    move-object v4, v1

    move-object/from16 v1, p2

    :goto_65
    add-int v8, v7, v6

    sub-int/2addr v8, v5

    .line 261
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/api/chapters/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "?start="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "&end="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    .line 263
    :try_start_97
    sget-object v8, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v23

    iput-object v14, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$1:Ljava/lang/Object;

    iput-object v15, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->L$2:Ljava/lang/Object;

    iput v0, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$0:I

    iput v6, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$1:I

    iput v7, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->I$2:I

    iput v5, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_ab} :catch_185

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v24, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 v25, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xffe

    const/16 v22, 0x0

    move/from16 v26, v6

    move-object/from16 v6, v23

    move/from16 v23, v7

    move-object/from16 v7, v20

    move-object/from16 v20, v4

    :try_start_d1
    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_d5} :catch_187

    if-ne v6, v3, :cond_d8

    return-object v3

    :cond_d8
    move v7, v0

    move-object v0, v6

    move-object/from16 v14, v24

    move-object/from16 v15, v25

    move/from16 v8, v26

    move-object v6, v4

    move/from16 v4, v23

    :goto_e3
    :try_start_e3
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 264
    invoke-direct {v14}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v9

    const-class v10, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

    invoke-virtual {v9, v0, v10}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

    .line 265
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->getChapters()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_18a

    check-cast v0, Ljava/lang/Iterable;

    .line 505
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v0, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .line 506
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_16a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 507
    check-cast v10, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    .line 266
    move-object/from16 v16, v14

    check-cast v16, Lcom/lagradost/quicknovel/MainAPI;

    .line 267
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->getTitle()Ljava/lang/String;

    move-result-object v17

    .line 268
    iget-object v11, v14, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->sourceLang:Ljava/lang/String;

    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->getOrder()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "serie-"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "/chapter-"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 266
    new-instance v11, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;

    invoke-direct {v11, v10}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;)V

    move-object/from16 v20, v11

    check-cast v20, Lkotlin/jvm/functions/Function1;

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v19, 0x0

    invoke-static/range {v16 .. v22}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v10

    .line 507
    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_10e

    .line 508
    :cond_16a
    check-cast v9, Ljava/util/List;

    .line 274
    move-object v0, v9

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v15, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 275
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_176} :catch_183

    if-lt v0, v8, :cond_18a

    add-int v0, v4, v8

    move-object v4, v6

    move v6, v8

    move/from16 v27, v7

    move v7, v0

    move/from16 v0, v27

    goto/16 :goto_65

    :catch_183
    move-object v8, v15

    goto :goto_189

    :catch_185
    move-object/from16 v25, v15

    :catch_187
    move-object/from16 v8, v25

    :catch_189
    :goto_189
    move-object v15, v8

    :cond_18a
    return-object v15
.end method

.method private final getBuildId(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 102
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_83

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 103
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->cachedBuildId:Ljava/lang/String;

    if-eqz v1, :cond_42

    return-object v1

    .line 104
    :cond_42
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/en/novel-finder"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    const/4 v5, 0x0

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

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_82

    return-object v2

    :cond_82
    move-object v2, v0

    :goto_83
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 106
    const-string v3, "#__NEXT_DATA__"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_9a

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    goto :goto_9b

    :cond_9a
    const/4 v1, 0x0

    :goto_9b
    if-nez v1, :cond_a0

    const-string v1, ""

    return-object v1

    .line 107
    :cond_a0
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    const-string v3, "buildId"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    .line 108
    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->cachedBuildId:Ljava/lang/String;

    .line 109
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v1
.end method

.method private final getEncryptionKey(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 363
    iget v4, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    const/4 v5, 0x1

    if-eqz v4, :cond_40

    if-ne v4, v5, :cond_38

    iget-object v4, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v6, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_a5

    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 364
    const-string v0, "script[src]"

    move-object/from16 v4, p1

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    .line 365
    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v4, v0

    move-object v0, v2

    :goto_51
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_cb

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 366
    const-string v7, "src"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 367
    sget-object v6, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v0, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->L$0:Ljava/lang/Object;

    iput-object v4, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->L$1:Ljava/lang/Object;

    iput v5, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xffe

    const/16 v22, 0x0

    move-object/from16 v20, v1

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_a0

    return-object v3

    :cond_a0
    move-object/from16 v23, v6

    move-object v6, v0

    move-object/from16 v0, v23

    :goto_a5
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 368
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v11, 0x6

    const/4 v12, 0x0

    const-string v8, "TextEncoder().encode(\""

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_c9

    add-int/lit8 v1, v7, 0x16

    add-int/lit8 v7, v7, 0x36

    .line 370
    invoke-virtual {v0, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "substring(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_c9
    move-object v0, v6

    goto :goto_51

    :cond_cb
    const/4 v0, 0x0

    return-object v0
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final match(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 434
    new-instance v0, Lkotlin/text/Regex;

    invoke-direct {v0, p2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    const/4 p2, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, p1, p2, v1, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-eqz p1, :cond_14

    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    :cond_14
    return-object v2
.end method

.method private final proxyImageUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 35
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3d

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_c

    goto :goto_3d

    .line 36
    :cond_c
    const-string v0, "https://img.wtr-lab.com/cdn/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 37
    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object p1

    .line 38
    :cond_1b
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/api/v2/img?src="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3d
    :goto_3d
    const/4 p1, 0x0

    return-object p1
.end method

.method private final replaceGlossary(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 352
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p1

    .line 353
    :cond_7
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?:wtr-lab\\s+)?\u203b([0-9]+)[\u26ec\u3013]"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    new-instance v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;

    invoke-direct {v1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;-><init>(Ljava/util/List;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateToEnglish(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    instance-of v3, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;

    if-eqz v3, :cond_1a

    move-object v3, v0

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    sub-int/2addr v0, v5

    iput v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;

    invoke-direct {v3, v1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v12

    .line 407
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    const/16 v6, 0xa

    const/4 v5, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_47

    if-ne v4, v7, :cond_3f

    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    :try_start_37
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_3a} :catch_3c

    goto/16 :goto_120

    :catch_3c
    move-exception v0

    goto/16 :goto_170

    :cond_3f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_47
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 408
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 535
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v4, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 537
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v8, v5

    :goto_5d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_94

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v8, 0x1

    if-gez v8, :cond_6e

    .line 538
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_6e
    check-cast v9, Ljava/lang/String;

    .line 408
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "<a i="

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, ">"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "</a>"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 538
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v8, v10

    goto :goto_5d

    .line 539
    :cond_94
    check-cast v4, Ljava/util/List;

    .line 410
    :try_start_96
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v0

    .line 411
    const-string v22, "https://translate-pa.googleapis.com/v1/translateHtml"

    const/4 v8, 0x3

    .line 413
    new-array v8, v8, [Lkotlin/Pair;

    const-string v9, "Content-Type"

    const-string v10, "application/json+protobuf"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v5

    .line 414
    const-string v9, "X-Goog-API-Key"

    const-string v10, "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v7

    .line 415
    const-string v9, "Referer"

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x2

    aput-object v9, v8, v10

    .line 412
    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v25

    .line 417
    const-string v8, "zh-CN"

    const-string v9, "en"

    filled-new-array {v4, v8, v9}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v8, "te_lib"

    filled-new-array {v4, v8}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    .line 410
    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->L$1:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xff7c

    const/16 v24, 0x0

    move-object v4, v0

    move v0, v5

    move-object/from16 v5, v22

    move-object/from16 v6, v25

    move-object v0, v12

    move-object/from16 v12, v26

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_11b} :catch_16e

    if-ne v3, v0, :cond_11e

    return-object v0

    :cond_11e
    move-object v0, v3

    move-object v3, v1

    .line 407
    :goto_120
    :try_start_120
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    .line 418
    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 420
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    const/4 v4, 0x0

    .line 421
    invoke-virtual {v0, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_13a

    invoke-virtual {v0, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    goto :goto_13b

    :cond_13a
    const/4 v0, 0x0

    :goto_13b
    if-eqz v0, :cond_179

    .line 422
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v4

    if-eqz v4, :cond_179

    .line 423
    check-cast v0, Ljava/lang/Iterable;

    .line 540
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 541
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_156
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 542
    check-cast v5, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 423
    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    .line 542
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_156

    .line 543
    :cond_16a
    check-cast v4, Ljava/util/List;
    :try_end_16c
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_16c} :catch_3c

    move-object v2, v4

    goto :goto_179

    :catch_16e
    move-exception v0

    move-object v3, v1

    .line 428
    :goto_170
    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->TAG:Ljava/lang/String;

    const-string v4, "Translation failed"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v3, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_179
    :goto_179
    return-object v2
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->hasReviews:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 201
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_128

    goto :goto_93

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 202
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_4e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 204
    :cond_4e
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/v2/novel/similar/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 206
    :try_start_69
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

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

    move-object/from16 v20, v4

    move-object v4, v1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_92

    return-object v2

    :cond_92
    move-object v2, v0

    :goto_93
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 207
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    .line 209
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_123

    check-cast v1, Ljava/lang/Iterable;

    .line 479
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 488
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b8
    :goto_b8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_120

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 487
    check-cast v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    .line 210
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->getInnerData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_11a

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_d2

    goto :goto_11a

    .line 211
    :cond_d2
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->getId()Ljava/lang/Long;

    move-result-object v5

    if-eqz v5, :cond_11a

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 212
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->getSlug()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_e3

    goto :goto_11a

    .line 214
    :cond_e3
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/en/novel/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 216
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;)V

    move-object v11, v5

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :cond_11a
    :goto_11a
    if-eqz v6, :cond_b8

    .line 487
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b8

    .line 491
    :cond_120
    check-cast v3, Ljava/util/List;

    goto :goto_12c

    .line 219
    :cond_123
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3
    :try_end_127
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_127} :catch_128

    goto :goto_12c

    .line 221
    :catch_128
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_12c
    return-object v3
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->usesCloudFlareKiller:Z

    return v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 26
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 166
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    const/4 v15, 0x0

    const/4 v13, 0x3

    const/4 v6, 0x1

    const/4 v14, 0x2

    const/4 v12, 0x0

    if-eqz v4, :cond_69

    if-eq v4, v6, :cond_59

    if-eq v4, v14, :cond_41

    if-ne v4, v13, :cond_39

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_180

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonNode;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v5

    move-object v5, v2

    move-object v2, v12

    goto/16 :goto_158

    :cond_59
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v4

    move-object v13, v5

    move/from16 v21, v15

    goto :goto_b4

    :cond_69
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 167
    const-string v2, "http"

    invoke-static {v1, v2, v15, v14, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_76

    move-object v2, v1

    goto :goto_7d

    :cond_76
    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v2, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 169
    :goto_7d
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$1:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v21, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v22, v5

    move-object v5, v2

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v13, v22

    if-ne v2, v13, :cond_b3

    return-object v13

    :cond_b3
    move-object v7, v0

    :goto_b4
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 170
    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 171
    const-string v4, "#__NEXT_DATA__"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_cb

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v12

    goto :goto_cc

    :cond_cb
    const/4 v12, 0x0

    :goto_cc
    if-nez v12, :cond_d0

    const/4 v2, 0x0

    return-object v2

    :cond_d0
    const/4 v2, 0x0

    .line 172
    invoke-direct {v7}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v12}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    .line 173
    const-string v5, "props"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_f8

    const-string v5, "pageProps"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_f8

    const-string v5, "serie"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_f8

    const-string v5, "serie_data"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    goto :goto_f9

    :cond_f8
    move-object v12, v2

    :goto_f9
    if-nez v12, :cond_fc

    return-object v2

    .line 175
    :cond_fc
    const-string v4, "data"

    invoke-virtual {v12, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_111

    const-string v5, "title"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_111

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v4

    goto :goto_112

    :cond_111
    move-object v4, v2

    :goto_112
    const-string v5, ""

    if-nez v4, :cond_117

    move-object v4, v5

    .line 176
    :cond_117
    const-string v6, "raw_id"

    invoke-virtual {v12, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_124

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asInt()I

    move-result v15

    goto :goto_126

    :cond_124
    move/from16 v15, v21

    .line 177
    :goto_126
    const-string v6, "slug"

    invoke-virtual {v12, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_133

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    goto :goto_134

    :cond_133
    move-object v6, v2

    :goto_134
    if-nez v6, :cond_137

    goto :goto_138

    :cond_137
    move-object v5, v6

    .line 178
    :goto_138
    iget-object v6, v7, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v6, Ljava/util/Map;

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    invoke-direct {v7, v15, v5, v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->fetchAllChapters(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_155

    return-object v13

    :cond_155
    move-object v6, v1

    move-object v1, v4

    move-object v4, v12

    .line 166
    :goto_158
    move-object v8, v5

    check-cast v8, Ljava/util/List;

    .line 182
    move-object v5, v7

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v9, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;

    invoke-direct {v9, v7, v4, v6, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/fasterxml/jackson/databind/JsonNode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    const/4 v2, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v4, v5

    move-object v5, v1

    move-object v7, v8

    move v8, v2

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_180

    return-object v13

    :cond_180
    :goto_180
    return-object v2
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 42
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

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;

    invoke-direct {v3, v1, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 284
    iget v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    const-string v6, ""

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    if-eqz v5, :cond_90

    if-eq v5, v9, :cond_6f

    if-eq v5, v11, :cond_60

    if-eq v5, v8, :cond_4e

    if-ne v5, v7, :cond_46

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_305

    :cond_46
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4e
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v5

    move-object v5, v3

    move-object v3, v8

    goto/16 :goto_2c1

    :cond_60
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iget-object v9, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2a1

    :cond_6f
    iget v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->I$1:I

    iget v13, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->I$0:I

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$4:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Ljava/util/Iterator;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v15, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    check-cast v15, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    :try_start_88
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_88 .. :try_end_8b} :catch_8d

    goto/16 :goto_1a1

    :catch_8d
    move-exception v0

    goto/16 :goto_1e6

    :cond_90
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 285
    const-string v2, "http"

    invoke-static {v0, v2, v10, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9d

    move-object v2, v0

    goto :goto_a4

    :cond_9d
    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v2, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 286
    :goto_a4
    const-string v5, "serie-(\\d+)/[^/]+/chapter-(\\d+)"

    invoke-direct {v1, v0, v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->match(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_396

    .line 287
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_396

    invoke-static {v5}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_396

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 288
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_394

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 290
    new-array v7, v11, [Ljava/lang/String;

    const-string v8, "ai"

    aput-object v8, v7, v10

    const-string v8, "web"

    aput-object v8, v7, v9

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 294
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v8, v1

    move v13, v5

    move-object v14, v7

    move-object v15, v12

    move v5, v0

    move-object v7, v2

    move-object v0, v15

    :goto_e7
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1ee

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 296
    :try_start_f3
    sget-object v17, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual/range {v17 .. v17}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v17

    .line 297
    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v12

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/api/reader/get"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 298
    const-string v11, "Content-Type"

    const-string v12, "application/json"

    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    invoke-static {v11}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v19

    const/4 v11, 0x6

    .line 300
    new-array v11, v11, [Lkotlin/Pair;

    const-string v12, "translate"

    invoke-static {v12, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v11, v10

    .line 301
    const-string v2, "language"

    const-string v12, "en"

    invoke-static {v2, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v11, v9

    .line 302
    const-string v2, "raw_id"

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v2, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v12, 0x2

    aput-object v2, v11, v12

    .line 303
    const-string v2, "chapter_no"

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v2, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v12, 0x3

    aput-object v2, v11, v12

    .line 304
    const-string v2, "retry"

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-static {v2, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v12, 0x4

    aput-object v2, v11, v12

    .line 305
    const-string v2, "force_retry"

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-static {v2, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v12, 0x5

    aput-object v2, v11, v12

    .line 299
    invoke-static {v11}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v25

    .line 296
    iput-object v8, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v15, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$3:Ljava/lang/Object;

    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$4:Ljava/lang/Object;

    iput v13, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->I$0:I

    iput v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->I$1:I

    iput v9, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const v36, 0xff7c

    const/16 v37, 0x0

    move-object/from16 v35, v3

    invoke-static/range {v17 .. v37}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_1a1

    return-object v4

    .line 284
    :cond_1a1
    :goto_1a1
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 308
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getCode()I

    move-result v11

    const/16 v12, 0xc8

    if-ne v11, v12, :cond_1ce

    .line 309
    invoke-direct {v8}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v11

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    const-class v12, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    invoke-virtual {v11, v2, v12}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    .line 310
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->getSuccess()Z

    move-result v11

    if-eqz v11, :cond_1c9

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    move-result-object v11

    if-eqz v11, :cond_1c9

    move-object v15, v2

    goto :goto_1ee

    .line 314
    :cond_1c9
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_1ea

    .line 317
    :cond_1ce
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getCode()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "HTTP error "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1e5
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_1e5} :catch_8d

    goto :goto_1ea

    .line 320
    :goto_1e6
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_1ea
    const/4 v11, 0x2

    const/4 v12, 0x0

    goto/16 :goto_e7

    :cond_1ee
    :goto_1ee
    move-object/from16 v18, v7

    move-object v9, v8

    if-eqz v15, :cond_38f

    .line 324
    invoke-virtual {v15}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->getSuccess()Z

    move-result v2

    if-nez v2, :cond_1fb

    goto/16 :goto_38f

    .line 326
    :cond_1fb
    invoke-virtual {v15}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    move-result-object v0

    if-eqz v0, :cond_38d

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    move-result-object v0

    if-nez v0, :cond_209

    goto/16 :goto_38d

    .line 327
    :cond_209
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->getBody()Ljava/lang/Object;

    move-result-object v2

    .line 328
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->getGlossaryData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    move-result-object v0

    if-eqz v0, :cond_249

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->getTerms()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_249

    check-cast v0, Ljava/lang/Iterable;

    .line 509
    new-instance v5, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v0, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 510
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_245

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 511
    check-cast v7, Ljava/util/List;

    .line 328
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_241

    move-object v7, v6

    .line 511
    :cond_241
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_22c

    .line 512
    :cond_245
    check-cast v5, Ljava/util/List;

    move-object v0, v5

    goto :goto_24d

    .line 328
    :cond_249
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 330
    :goto_24d
    instance-of v5, v2, Ljava/lang/String;

    if-eqz v5, :cond_343

    move-object v5, v2

    check-cast v5, Ljava/lang/String;

    const-string v7, "arr:"

    const/4 v8, 0x2

    const/4 v11, 0x0

    invoke-static {v5, v7, v10, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_266

    const-string v7, "str:"

    invoke-static {v5, v7, v10, v8, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_343

    .line 331
    :cond_266
    sget-object v5, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v17

    iput-object v9, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$3:Ljava/lang/Object;

    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$4:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v32, 0xffe

    const/16 v33, 0x0

    move-object/from16 v31, v3

    invoke-static/range {v17 .. v33}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_29c

    return-object v4

    :cond_29c
    move-object/from16 v38, v5

    move-object v5, v2

    move-object/from16 v2, v38

    :goto_2a1
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 332
    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 333
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object v9, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    invoke-direct {v9, v2, v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getEncryptionKey(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_2be

    return-object v4

    :cond_2be
    move-object v7, v5

    move-object v5, v3

    move-object v3, v9

    :goto_2c1
    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2c8

    const-string v0, "Failed to find Encryption Key"

    return-object v0

    .line 334
    :cond_2c8
    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    invoke-direct {v3, v8, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 336
    instance-of v8, v2, Ljava/util/List;

    if-eqz v8, :cond_321

    .line 337
    check-cast v2, Ljava/lang/Iterable;

    .line 513
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 522
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e0
    :goto_2e0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2f2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_2e0

    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2e0

    .line 523
    :cond_2f2
    check-cast v7, Ljava/util/List;

    .line 337
    iput-object v3, v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    invoke-direct {v3, v7, v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->translateToEnglish(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_305

    return-object v4

    .line 284
    :cond_305
    :goto_305
    check-cast v2, Ljava/util/List;

    .line 338
    move-object v7, v2

    check-cast v7, Ljava/lang/Iterable;

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;

    invoke-direct {v2, v3, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;)V

    move-object v13, v2

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/16 v14, 0x1e

    const/4 v15, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v15}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 339
    :cond_321
    instance-of v4, v2, Ljava/lang/String;

    if-eqz v4, :cond_341

    .line 340
    check-cast v2, Ljava/lang/String;

    invoke-direct {v3, v2, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->replaceGlossary(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "<p>"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "</p>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_341
    move-object v9, v3

    move-object v2, v7

    .line 344
    :cond_343
    instance-of v3, v2, Ljava/util/List;

    if-eqz v3, :cond_384

    .line 345
    check-cast v2, Ljava/lang/Iterable;

    .line 524
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 533
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_354
    :goto_354
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_366

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_354

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_354

    .line 534
    :cond_366
    check-cast v3, Ljava/util/List;

    .line 524
    move-object v10, v3

    check-cast v10, Ljava/lang/Iterable;

    .line 345
    move-object v11, v6

    check-cast v11, Ljava/lang/CharSequence;

    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;

    invoke-direct {v2, v9, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;)V

    move-object/from16 v16, v2

    check-cast v16, Lkotlin/jvm/functions/Function1;

    const/16 v17, 0x1e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_38c

    .line 347
    :cond_384
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v9, v2, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->replaceGlossary(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    :goto_38c
    return-object v0

    :cond_38d
    :goto_38d
    const/4 v2, 0x0

    return-object v2

    :cond_38f
    :goto_38f
    if-nez v0, :cond_393

    .line 324
    const-string v0, "Failed to load chapter content"

    :cond_393
    return-object v0

    :cond_394
    move-object v2, v12

    return-object v2

    :cond_396
    move-object v2, v12

    return-object v2
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 38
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

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 112
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    const-string v25, ""

    const-string v14, "/"

    const-string v13, "serie-"

    const/16 v11, 0xa

    const-string v10, "/api/home/recent"

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_79

    if-eq v4, v7, :cond_6a

    if-eq v4, v5, :cond_56

    if-ne v4, v6, :cond_4e

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    move-object/from16 v29, v13

    move-object v3, v2

    move-object v2, v14

    goto/16 :goto_22f

    :cond_4e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_56
    iget v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->I$0:I

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v5

    move-object v5, v2

    move-object v2, v14

    move-object v14, v13

    move v13, v11

    goto/16 :goto_1c0

    :cond_6a
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v2

    move-object v2, v10

    move-object/from16 v26, v13

    move-object/from16 v27, v14

    goto/16 :goto_ea

    :cond_79
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 118
    const-string v2, "latest"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a6

    .line 119
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 120
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 121
    const-string v1, "Content-Type"

    const-string v2, "application/json"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    .line 122
    const-string v1, "page"

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v12

    .line 119
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v1, 0x0

    move-object v2, v10

    move-object v10, v1

    move-object v11, v1

    move-object/from16 v26, v13

    move-object v13, v1

    const/4 v1, 0x0

    move-object/from16 v27, v14

    move v14, v1

    move-object/from16 v28, v15

    move v15, v1

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xff7c

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v15, v28

    if-ne v1, v15, :cond_e8

    return-object v15

    :cond_e8
    move-object v3, v1

    move-object v1, v0

    .line 112
    :goto_ea
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 123
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 124
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-class v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

    invoke-virtual {v4, v3, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

    .line 125
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->getData()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_187

    check-cast v3, Ljava/lang/Iterable;

    .line 467
    new-instance v4, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v3, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 468
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_115
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_184

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 469
    check-cast v5, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    .line 126
    move-object v6, v1

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    .line 127
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getTitle()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_13e

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getSlug()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_13e

    move-object/from16 v7, v25

    .line 128
    :cond_13e
    iget-object v8, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->sourceLang:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object v9

    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getRawId()Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object v10

    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getSlug()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v14, v26

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v13, v27

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 126
    new-instance v9, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;

    invoke-direct {v9, v1, v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;)V

    move-object v10, v9

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    .line 469
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_115

    .line 470
    :cond_184
    check-cast v4, Ljava/util/List;

    goto :goto_18b

    .line 132
    :cond_187
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 133
    :goto_18b
    new-instance v3, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v3

    :cond_1a6
    move-object v2, v14

    move-object v14, v13

    move v13, v11

    .line 136
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    move/from16 v4, p1

    iput v4, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->I$0:I

    iput v5, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    invoke-direct {v0, v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getBuildId(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v15, :cond_1ba

    return-object v15

    :cond_1ba
    move-object v12, v0

    move/from16 v31, v4

    move-object v4, v1

    move/from16 v1, v31

    .line 112
    :goto_1c0
    check-cast v5, Ljava/lang/String;

    .line 137
    invoke-virtual {v12}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    if-nez v4, :cond_1ca

    const-string v4, "update"

    :cond_1ca
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/_next/data/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/en/novel-finder.json?orderBy="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&page="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 138
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v29, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v30, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v30

    if-ne v3, v4, :cond_22d

    return-object v4

    :cond_22d
    move-object/from16 v4, v21

    :goto_22f
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 139
    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    const-class v6, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    invoke-virtual {v5, v3, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    .line 140
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->getPageProps()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->getSeries()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 471
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 472
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_25c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2b3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 473
    check-cast v6, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    .line 141
    move-object v7, v4

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    .line 142
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v8

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_277

    move-object/from16 v8, v25

    .line 143
    :cond_277
    iget-object v9, v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->sourceLang:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getRawId()Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getSlug()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v14, v29

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 141
    new-instance v10, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;

    invoke-direct {v10, v4, v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V

    move-object v11, v10

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    .line 473
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_25c

    .line 474
    :cond_2b3
    check-cast v5, Ljava/util/List;

    .line 148
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
.end method

.method public loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/UserReview;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 225
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v5, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_117

    goto/16 :goto_a6

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 230
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_4f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 232
    :cond_4f
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v6, p2, -0x1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/api/review/get?serie_id="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&sort=most_liked"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 234
    :try_start_7c
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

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

    move-object/from16 v20, v4

    move-object v4, v1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_a5

    return-object v2

    :cond_a5
    move-object v2, v0

    :goto_a6
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 235
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    invoke-virtual {v2, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    .line 237
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->getData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_112

    check-cast v1, Ljava/lang/Iterable;

    .line 492
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 501
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_cb
    :goto_cb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 500
    check-cast v3, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;

    .line 238
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->getComment()Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    if-nez v5, :cond_df

    goto :goto_109

    .line 239
    :cond_df
    new-instance v12, Lcom/lagradost/quicknovel/UserReview;

    .line 242
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->getUsername()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_e9

    const-string v6, "User"

    :cond_e9
    move-object v7, v6

    .line 243
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->getCreatedAt()Ljava/lang/String;

    move-result-object v8

    .line 245
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->getRate()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_100

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    mul-int/lit16 v3, v3, 0xc8

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    move-object v10, v3

    goto :goto_101

    :cond_100
    move-object v10, v4

    :goto_101
    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v4, v12

    .line 239
    invoke-direct/range {v4 .. v11}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    move-object v4, v12

    :goto_109
    if-eqz v4, :cond_cb

    .line 500
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_cb

    .line 504
    :cond_10f
    check-cast v2, Ljava/util/List;

    goto :goto_11b

    .line 248
    :cond_112
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_116} :catch_117

    goto :goto_11b

    .line 250
    :catch_117
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :goto_11b
    return-object v2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 26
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 151
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    const/4 v5, 0x2

    const/4 v4, 0x1

    if-eqz v3, :cond_50

    if-eq v3, v4, :cond_3e

    if-ne v3, v5, :cond_36

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_ba

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v4

    move-object/from16 v22, v3

    move-object v3, v1

    move-object/from16 v1, v22

    goto :goto_63

    :cond_50
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 152
    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$1:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    invoke-direct {v0, v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getBuildId(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v15, :cond_62

    return-object v15

    :cond_62
    move-object v14, v0

    .line 151
    :goto_63
    check-cast v3, Ljava/lang/String;

    .line 153
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/_next/data/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/en/novel-finder.json?text="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 154
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$0:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    move-object/from16 v20, v14

    move-object v14, v1

    const/4 v1, 0x0

    move-object/from16 v21, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v21

    if-ne v1, v2, :cond_b8

    return-object v2

    :cond_b8
    move-object/from16 v2, v20

    :goto_ba
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    .line 156
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->getPageProps()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->getSeries()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 475
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 476
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_140

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 477
    check-cast v4, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    .line 157
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    .line 158
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getTitle()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_102

    const-string v6, ""

    .line 159
    :cond_102
    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->sourceLang:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getRawId()Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getSlug()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "serie-"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 157
    new-instance v8, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;

    invoke-direct {v8, v2, v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 477
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e7

    .line 478
    :cond_140
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrApiChapter (com.lagradost.quicknovel.providers.WtrLabProvider$WtrApiChapter)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrApiChapter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B1\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0005\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ:\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000f\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
        "",
        "title",
        "",
        "order",
        "",
        "updated_at",
        "rawId",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)V",
        "getOrder",
        "()I",
        "getRawId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getTitle",
        "()Ljava/lang/String;",
        "getUpdated_at",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
        "equals",
        "",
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
.field private final order:I

.field private final rawId:Ljava/lang/Integer;

.field private final title:Ljava/lang/String;

.field private final updated_at:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)V
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # I
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "order"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "updated_at"
        .end annotation
    .end param
    .param p4    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    .line 76
    iput p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    .line 77
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    .line 78
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->copy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # I
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "order"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "updated_at"
        .end annotation
    .end param
    .param p4    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    if-eq v1, v3, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    return v2

    :cond_29
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    return v2

    :cond_34
    return v0
.end method

.method public final getOrder()I
    .registers 2

    .line 76
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    return v0
.end method

.method public final getRawId()Ljava/lang/Integer;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUpdated_at()Ljava/lang/String;
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_18

    move v1, v2

    goto :goto_1c

    :cond_18
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1c
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    if-nez v1, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_28
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->title:Ljava/lang/String;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->order:I

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->updated_at:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->rawId:Ljava/lang/Integer;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "WtrApiChapter(title="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", order="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", updated_at="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rawId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrChapterResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrChapterResponse)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrChapterResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0001\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;",
        "",
        "chapters",
        "",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
        "(Ljava/util/List;)V",
        "getChapters",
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
.field private final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapters"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
            ">;)V"
        }
    .end annotation

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapters"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getChapters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;",
            ">;"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrChapterResponse;->chapters:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrChapterResponse(chapters="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrContentBody (com.lagradost.quicknovel.providers.WtrLabProvider$WtrContentBody)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrContentBody"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001b\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0001\u0012\n\u0008\u0001\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u0005J\t\u0010\n\u001a\u00020\u0001H\u00c6\u0003J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u001f\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00012\n\u0008\u0003\u0010\u0003\u001a\u0004\u0018\u00010\u0004H\u00c6\u0001J\u0013\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0010\u001a\u00020\u0011H\u00d6\u0001J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;",
        "",
        "body",
        "glossaryData",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;",
        "(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)V",
        "getBody",
        "()Ljava/lang/Object;",
        "getGlossaryData",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;",
        "component1",
        "component2",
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
.field private final body:Ljava/lang/Object;

.field private final glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)V
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "body"
        .end annotation
    .end param
    .param p2    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "glossary_data"
        .end annotation
    .end param

    const-string v0, "body"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    .line 93
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->copy(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    return-object v0
.end method

.method public final component2()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    return-object v0
.end method

.method public final copy(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "body"
        .end annotation
    .end param
    .param p2    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "glossary_data"
        .end annotation
    .end param

    const-string v0, "body"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;-><init>(Ljava/lang/Object;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getBody()Ljava/lang/Object;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    return-object v0
.end method

.method public final getGlossaryData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    if-nez v1, :cond_e

    const/4 v1, 0x0

    goto :goto_12

    :cond_e
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->hashCode()I

    move-result v1

    :goto_12
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->body:Ljava/lang/Object;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->glossaryData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WtrContentBody(body="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", glossaryData="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrContentDataWrapper (com.lagradost.quicknovel.providers.WtrLabProvider$WtrContentDataWrapper)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrContentDataWrapper"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\u0008\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;",
        "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;",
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
.field private final data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)V
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentBody;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrContentDataWrapper(data="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrContentResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrContentResponse)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrContentResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J+\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00032\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0005H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;",
        "",
        "success",
        "",
        "message",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;",
        "(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;",
        "getMessage",
        "()Ljava/lang/String;",
        "getSuccess",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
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
.field private final data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

.field private final message:Ljava/lang/String;

.field private final success:Z


# direct methods
.method public constructor <init>(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)V
    .registers 4
    .param p1    # Z
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "message"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-boolean p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    .line 83
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-boolean p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->copy(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .registers 2

    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    return-object v0
.end method

.method public final copy(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;
    .registers 5
    .param p1    # Z
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "message"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;-><init>(ZLjava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;

    iget-boolean v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    iget-boolean v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    return-object v0
.end method

.method public final getMessage()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    return-object v0
.end method

.method public final getSuccess()Z
    .registers 2

    .line 82
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    return v0
.end method

.method public hashCode()I
    .registers 4

    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    move v1, v2

    goto :goto_13

    :cond_f
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_13
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    if-nez v1, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;->hashCode()I

    move-result v2

    :goto_1f
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->success:Z

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->message:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentResponse;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrContentDataWrapper;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WtrContentResponse(success="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", message="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrFinderResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrFinderResponse)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrFinderResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\u0008\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;",
        "",
        "pageProps",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;",
        "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)V",
        "getPageProps",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;",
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
.field private final pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)V
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "pageProps"
        .end annotation
    .end param

    const-string v0, "pageProps"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "pageProps"
        .end annotation
    .end param

    const-string v0, "pageProps"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getPageProps()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrFinderResponse;->pageProps:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrFinderResponse(pageProps="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrGlossaryData (com.lagradost.quicknovel.providers.WtrLabProvider$WtrGlossaryData)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrGlossaryData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0016\u0008\u0001\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0017\u0010\u0008\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003H\u00c6\u0003J!\u0010\t\u001a\u00020\u00002\u0016\u0008\u0003\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0004H\u00d6\u0001R\u001f\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;",
        "",
        "terms",
        "",
        "",
        "(Ljava/util/List;)V",
        "getTerms",
        "()Ljava/util/List;",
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
.field private final terms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "terms"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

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
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "terms"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getTerms()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrGlossaryData;->terms:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrGlossaryData(terms="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrPageProps (com.lagradost.quicknovel.providers.WtrLabProvider$WtrPageProps)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrPageProps"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0008\u0001\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0003\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;",
        "",
        "series",
        "",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
        "(Ljava/util/List;)V",
        "getSeries",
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
.field private final series:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "series"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
            ">;)V"
        }
    .end annotation

    const-string v0, "series"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "series"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;"
        }
    .end annotation

    const-string v0, "series"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getSeries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrPageProps;->series:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrPageProps(series="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrRecentItem (com.lagradost.quicknovel.providers.WtrLabProvider$WtrRecentItem)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrRecentItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\u0008\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
        "",
        "serie",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
        "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V",
        "getSerie",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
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
.field private final serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "serie"
        .end annotation
    .end param

    const-string v0, "serie"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;
    .registers 3
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "serie"
        .end annotation
    .end param

    const-string v0, "serie"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
    .registers 2

    .line 46
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->serie:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrRecentItem(serie="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrRecentResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrRecentResponse)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrRecentResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0003\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
            ">;)V"
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 41
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentResponse;->data:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WtrRecentResponse(data="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrRelatedInnerData (com.lagradost.quicknovel.providers.WtrLabProvider$WtrRelatedInnerData)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WtrRelatedInnerData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;",
        "",
        "title",
        "",
        "image",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getImage",
        "()Ljava/lang/String;",
        "getTitle",
        "component1",
        "component2",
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
.field private final image:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "image"
        .end annotation
    .end param

    .line 448
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 449
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    .line 450
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v0

    .line 448
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "image"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2

    .line 450
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 449
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    if-nez v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_16
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->image:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WtrRelatedInnerData(title="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", image="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrRelatedItem (com.lagradost.quicknovel.providers.WtrLabProvider$WtrRelatedItem)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WtrRelatedItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J2\u0010\u0013\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0005H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
        "",
        "id",
        "",
        "slug",
        "",
        "innerData",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;",
        "(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)V",
        "getId",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "getInnerData",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;",
        "getSlug",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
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
.field private final id:Ljava/lang/Long;

.field private final innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

.field private final slug:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;-><init>(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)V
    .registers 4
    .param p1    # Ljava/lang/Long;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    .line 442
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 443
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    .line 444
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    .line 445
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_b

    move-object p2, v0

    :cond_b
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_10

    move-object p3, v0

    .line 442
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;-><init>(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->copy(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    return-object v0
.end method

.method public final copy(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;
    .registers 5
    .param p1    # Ljava/lang/Long;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;-><init>(Ljava/lang/Long;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getId()Ljava/lang/Long;
    .registers 2

    .line 443
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    return-object v0
.end method

.method public final getInnerData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;
    .registers 2

    .line 445
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 444
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->id:Ljava/lang/Long;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->innerData:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WtrRelatedItem(id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", innerData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrRelatedResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrRelatedResponse)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WtrRelatedResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B#\u0012\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0010\u0008\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0003J,\u0010\u000f\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00032\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;",
        "",
        "success",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
        "(Ljava/lang/Boolean;Ljava/util/List;)V",
        "getData",
        "()Ljava/util/List;",
        "getSuccess",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;",
        "equals",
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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
            ">;"
        }
    .end annotation
.end field

.field private final success:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Boolean;Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
            ">;)V"
        }
    .end annotation

    .line 437
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 438
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    .line 439
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Boolean;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v0

    .line 437
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;Ljava/lang/Boolean;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->copy(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;
    .registers 4
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getData()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;",
            ">;"
        }
    .end annotation

    .line 439
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final getSuccess()Ljava/lang/Boolean;
    .registers 2

    .line 438
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->success:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedResponse;->data:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WtrRelatedResponse(success="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", data="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrReviewItem (com.lagradost.quicknovel.providers.WtrLabProvider$WtrReviewItem)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WtrReviewItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0008J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\rJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J>\u0010\u0014\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\n\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
        "",
        "comment",
        "",
        "rate",
        "",
        "username",
        "createdAt",
        "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V",
        "getComment",
        "()Ljava/lang/String;",
        "getCreatedAt",
        "getRate",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getUsername",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
        "equals",
        "",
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
.field private final comment:Ljava/lang/String;

.field private final createdAt:Ljava/lang/String;

.field private final rate:Ljava/lang/Integer;

.field private final username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 8

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "comment"
        .end annotation
    .end param
    .param p2    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "rate"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "username"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    .line 460
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    .line 461
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    .line 462
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 8

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_b

    move-object p2, v0

    :cond_b
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_10

    move-object p3, v0

    :cond_10
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_15

    move-object p4, v0

    .line 458
    :cond_15
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->copy(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "comment"
        .end annotation
    .end param
    .param p2    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "rate"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "username"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getComment()Ljava/lang/String;
    .registers 2

    .line 459
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedAt()Ljava/lang/String;
    .registers 2

    .line 462
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getRate()Ljava/lang/Integer;
    .registers 2

    .line 460
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getUsername()Ljava/lang/String;
    .registers 2

    .line 461
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->comment:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->rate:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->username:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;->createdAt:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "WtrReviewItem(comment="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", rate="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrReviewResponse (com.lagradost.quicknovel.providers.WtrLabProvider$WtrReviewResponse)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WtrReviewResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B#\u0012\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0010\u0008\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000bJ\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0003J,\u0010\u000f\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0003\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00032\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0013\u001a\u00020\u0014H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0019\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;",
        "",
        "success",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
        "(Ljava/lang/Boolean;Ljava/util/List;)V",
        "getData",
        "()Ljava/util/List;",
        "getSuccess",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;",
        "equals",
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
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
            ">;"
        }
    .end annotation
.end field

.field private final success:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Boolean;Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
            ">;)V"
        }
    .end annotation

    .line 453
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 454
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    .line 455
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Boolean;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v0

    .line 453
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;Ljava/lang/Boolean;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->copy(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/Boolean;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;
    .registers 4
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "success"
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;-><init>(Ljava/lang/Boolean;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getData()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewItem;",
            ">;"
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final getSuccess()Ljava/lang/Boolean;
    .registers 2

    .line 454
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->success:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrReviewResponse;->data:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WtrReviewResponse(success="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", data="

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

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrSerieData (com.lagradost.quicknovel.providers.WtrLabProvider$WtrSerieData)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrSerieData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B5\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J9\u0010\u0011\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;",
        "",
        "title",
        "",
        "image",
        "description",
        "author",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getDescription",
        "getImage",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final author:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final image:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "image"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "description"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "author"
        .end annotation
    .end param

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    .line 57
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    .line 58
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    .line 59
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
    .registers 6
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "image"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "description"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "author"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->image:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->description:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->author:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "WtrSerieData(title="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", image="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.WtrSerieWrapper (com.lagradost.quicknovel.providers.WtrLabProvider$WtrSerieWrapper)
.class public final Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
.super Ljava/lang/Object;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WtrSerieWrapper"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ0\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;",
        "slug",
        "",
        "rawId",
        "",
        "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;",
        "getRawId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getSlug",
        "()Ljava/lang/String;",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;",
        "equals",
        "",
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
.field private final data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

.field private final rawId:Ljava/lang/Integer;

.field private final slug:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 5
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    .line 51
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    .line 52
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;
    .registers 5
    .param p1    # Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "data"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "raw_id"
        .end annotation
    .end param

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    return-object v0
.end method

.method public final getRawId()Ljava/lang/Integer;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    move v1, v2

    goto :goto_13

    :cond_f
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_13
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    if-nez v1, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1f
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->data:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->rawId:Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WtrSerieWrapper(data="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rawId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WtrLabProvider$fetchAllChapters$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->fetchAllChapters(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x107
    }
    m = "fetchAllChapters"
    n = {
        "this",
        "slug",
        "allChapters",
        "rawId",
        "batchSize",
        "start"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "I$1",
        "I$2"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field I$2:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$fetchAllChapters(Lcom/lagradost/quicknovel/providers/WtrLabProvider;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02271 (com.lagradost.quicknovel.providers.WtrLabProvider$getBuildId$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getBuildId(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0
    }
    l = {
        0x68
    }
    m = "getBuildId"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getBuildId$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$getBuildId(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02281 (com.lagradost.quicknovel.providers.WtrLabProvider$getEncryptionKey$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getEncryptionKey(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0
    }
    l = {
        0x16f
    }
    m = "getEncryptionKey"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getEncryptionKey$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$getEncryptionKey(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02291 (com.lagradost.quicknovel.providers.WtrLabProvider$getRelated$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0
    }
    l = {
        0xce
    }
    m = "getRelated"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02301 (com.lagradost.quicknovel.providers.WtrLabProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xa9,
        0xb4,
        0xb6
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "serieNode",
        "name"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WtrLabProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWtrLabProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WtrLabProvider.kt\ncom/lagradost/quicknovel/providers/WtrLabProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,465:1\n1855#2,2:466\n766#2:468\n857#2,2:469\n*S KotlinDebug\n*F\n+ 1 WtrLabProvider.kt\ncom/lagradost/quicknovel/providers/WtrLabProvider$load$2\n*L\n195#1:466,2\n196#1:468\n196#1:469,2\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider$load$2"
    f = "WtrLabProvider.kt"
    i = {}
    l = {
        0xc5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/fasterxml/jackson/databind/JsonNode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lcom/fasterxml/jackson/databind/JsonNode;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$url:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 7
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

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$url:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/fasterxml/jackson/databind/JsonNode;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 182
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    if-ne v1, v2, :cond_14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/StreamResponse;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_118

    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 183
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v4, "data"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_3d

    const-string v6, "image"

    invoke-virtual {v3, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_3d

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    goto :goto_3e

    :cond_3d
    move-object v3, v5

    :goto_3e
    invoke-static {v1, v3}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 184
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_5a

    const-string v3, "description"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_5a

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    goto :goto_5b

    :cond_5a
    move-object v1, v5

    :goto_5b
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 185
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_73

    const-string v3, "author"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_73

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    goto :goto_74

    :cond_73
    move-object v1, v5

    :goto_74
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 187
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v3, "status"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_86

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asInt()I

    move-result v1

    goto :goto_87

    :cond_86
    const/4 v1, -0x1

    :goto_87
    if-eqz v1, :cond_90

    if-eq v1, v2, :cond_8d

    move-object v1, v5

    goto :goto_92

    .line 190
    :cond_8d
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_92

    .line 189
    :cond_90
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 188
    :goto_92
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 194
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 195
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$serieNode:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v6, "genres"

    invoke-virtual {v3, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_d8

    check-cast v3, Ljava/lang/Iterable;

    .line 466
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_ac
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 195
    invoke-virtual {v6, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_cb

    const-string v7, "name"

    invoke-virtual {v6, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_cb

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    goto :goto_cc

    :cond_cb
    move-object v6, v5

    :goto_cc
    if-nez v6, :cond_d1

    const-string v6, ""

    goto :goto_d4

    :cond_d1
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_d4
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ac

    .line 196
    :cond_d8
    check-cast v1, Ljava/lang/Iterable;

    .line 468
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 469
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e5
    :goto_e5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ff

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 196
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v2

    if-eqz v5, :cond_e5

    .line 469
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e5

    .line 470
    :cond_ff
    check-cast v3, Ljava/util/List;

    .line 196
    invoke-virtual {p1, v3}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 197
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->$url:Ljava/lang/String;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$load$2;->label:I

    invoke-virtual {v1, v3, v4}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_116

    return-object v0

    :cond_116
    move-object v0, p1

    move-object p1, v1

    :goto_118
    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 198
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02311 (com.lagradost.quicknovel.providers.WtrLabProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3
    }
    l = {
        0x128,
        0x14b,
        0x14d,
        0x151
    }
    m = "loadHtml"
    n = {
        "this",
        "fixedUrl",
        "data",
        "lastError",
        "rawId",
        "chapterNo",
        "this",
        "body",
        "dictionary",
        "this",
        "body",
        "dictionary",
        "this",
        "dictionary"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02322 (com.lagradost.quicknovel.providers.WtrLabProvider$loadHtml$2)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field final synthetic $dictionary:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;->$dictionary:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;->$dictionary:Ljava/util/List;

    invoke-static {v0, p1, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$replaceGlossary(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 338
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$2;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.WtrLabProvider$loadHtml$3)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000b\u0010\u0002\u001a\u00070\u0003\u00a2\u0006\u0002\u0008\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
        "Lkotlin/internal/NoInfer;",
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
.field final synthetic $dictionary:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;->$dictionary:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 345
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;->$dictionary:Ljava/util/List;

    invoke-static {v0, p1, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$replaceGlossary(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 345
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadHtml$3;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02331 (com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x77,
        0x88,
        0x8a
    }
    m = "loadMainPage"
    n = {
        "this",
        "this",
        "orderBy",
        "page",
        "this",
        "link"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02341 (com.lagradost.quicknovel.providers.WtrLabProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0
    }
    l = {
        0xea
    }
    m = "loadReviews"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02351 (com.lagradost.quicknovel.providers.WtrLabProvider$replaceGlossary$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->replaceGlossary(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/text/MatchResult;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "matchResult",
        "Lkotlin/text/MatchResult;",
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
.field final synthetic $dictionary:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;->$dictionary:Ljava/util/List;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .registers 5

    const-string v0, "matchResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 354
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_35

    .line 355
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_35

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;->$dictionary:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 356
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;->$dictionary:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    goto :goto_3b

    .line 358
    :cond_35
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    :goto_3b
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 353
    check-cast p1, Lkotlin/text/MatchResult;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$replaceGlossary$1;->invoke(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02361 (com.lagradost.quicknovel.providers.WtrLabProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x0,
        0x1
    }
    l = {
        0x98,
        0x9a
    }
    m = "search"
    n = {
        "this",
        "query",
        "this"
    }
    s = {
        "L$0",
        "L$1",
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider.C02371 (com.lagradost.quicknovel.providers.WtrLabProvider$translateToEnglish$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WtrLabProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->translateToEnglish(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WtrLabProvider"
    f = "WtrLabProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x19a
    }
    m = "translateToEnglish"
    n = {
        "this",
        "data"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$translateToEnglish$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$translateToEnglish(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$fetchAllChapters$batch$1$1 (com.lagradost.quicknovel.providers.WtrLabProvider$fetchAllChapters$batch$1$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->fetchAllChapters(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $it:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;->$it:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 266
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 6

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 270
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$fetchAllChapters$batch$1$1;->$it:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrApiChapter;->getUpdated_at()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    const-string v2, " "

    const/4 v3, 0x2

    invoke-static {v0, v2, v1, v3, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :cond_15
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$getRelated$2$1 (com.lagradost.quicknovel.providers.WtrLabProvider$getRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 216
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$getRelated$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedItem;->getInnerData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRelatedInnerData;->getImage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$1$1 (com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$1$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 126
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$1$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrRecentItem;->getSerie()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getImage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$2$1 (com.lagradost.quicknovel.providers.WtrLabProvider$loadMainPage$novels$2$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 141
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$loadMainPage$novels$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getImage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$mapper$2 (com.lagradost.quicknovel.providers.WtrLabProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;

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

    .line 26
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 27
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WtrLabProvider$search$2$1 (com.lagradost.quicknovel.providers.WtrLabProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WtrLabProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WtrLabProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 157
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WtrLabProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WtrLabProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieWrapper;->getData()Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider$WtrSerieData;->getImage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/WtrLabProvider;->access$proxyImageUrl(Lcom/lagradost/quicknovel/providers/WtrLabProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
