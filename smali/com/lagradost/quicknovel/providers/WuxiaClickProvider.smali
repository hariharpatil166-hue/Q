###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider (com.lagradost.quicknovel.providers.WuxiaClickProvider)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;,
        Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWuxiaClickProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaClickProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaClickProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt\n*L\n1#1,487:1\n1603#2,9:488\n1855#2:497\n1856#2:499\n1612#2:500\n1549#2:503\n1620#2,3:504\n1549#2:511\n1620#2,3:512\n1603#2,9:517\n1855#2:526\n1856#2:528\n1612#2:529\n1#3:498\n1#3:527\n50#4:501\n43#4:502\n50#4:507\n43#4:508\n50#4:509\n43#4:510\n50#4:515\n43#4:516\n*S KotlinDebug\n*F\n+ 1 WuxiaClickProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaClickProvider\n*L\n287#1:488,9\n287#1:497\n287#1:499\n287#1:500\n305#1:503\n305#1:504,3\n377#1:511\n377#1:512,3\n400#1:517,9\n400#1:526\n400#1:528\n400#1:529\n287#1:498\n400#1:527\n304#1:501\n304#1:502\n346#1:507\n346#1:508\n376#1:509\n376#1:510\n399#1:515\n399#1:516\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0018\u00002\u00020\u0001:\tBCDEFGHIJB\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020/0\u00162\u0006\u00100\u001a\u00020\u0005H\u0086@\u00a2\u0006\u0002\u00101J\u0018\u00102\u001a\u0004\u0018\u0001032\u0006\u00100\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00101J\u0018\u00104\u001a\u0004\u0018\u00010\u00052\u0006\u00100\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00101J4\u00105\u001a\u0002062\u0006\u00107\u001a\u00020\r2\u0008\u00108\u001a\u0004\u0018\u00010\u00052\u0008\u00109\u001a\u0004\u0018\u00010\u00052\u0008\u0010:\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u0010;J,\u0010<\u001a\u0008\u0012\u0004\u0012\u00020=0\u00162\u0006\u00100\u001a\u00020\u00052\u0006\u00107\u001a\u00020\r2\u0006\u0010>\u001a\u00020\u0007H\u0096@\u00a2\u0006\u0002\u0010?J\u001c\u0010@\u001a\u0008\u0012\u0004\u0012\u00020/0\u00162\u0006\u0010A\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00101R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0018\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\tR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR#\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\"\u0010#\u001a\u0004\u0008 \u0010!R\u0014\u0010$\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u001cR\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010(\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u0019R\u0014\u0010*\u001a\u00020\u0005X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010\u001cR&\u0010,\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008-\u0010\u0019\u00a8\u0006K"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "apiHeaders",
        "",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "hasReviews",
        "getHasReviews",
        "iconBackgroundId",
        "",
        "getIconBackgroundId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "iconFullScreen",
        "getIconFullScreen",
        "iconId",
        "getIconId",
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "getMainCategories",
        "()Ljava/util/List;",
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
        "orderBys",
        "getOrderBys",
        "secondUrl",
        "getSecondUrl",
        "tags",
        "getTags",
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
        "search",
        "query",
        "Related",
        "RelatedResponse",
        "WuxiaClickChapterItem",
        "WuxiaClickSearchItem",
        "WuxiaClickSearchResponse",
        "WuxiaWorldOwner",
        "WuxiaWorldReviewItem",
        "WuxiaWorldReviewResponse",
        "WuxiaWorldUserDetail",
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
.field private final apiHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hasMainPage:Z

.field private final hasReviews:Z

.field private final iconBackgroundId:Ljava/lang/Integer;

.field private final iconFullScreen:Z

.field private final iconId:I

.field private final mainCategories:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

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

.field private final orderBys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final secondUrl:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 17

    move-object/from16 v0, p0

    .line 22
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 23
    const-string v1, "WuxiaClick"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->name:Ljava/lang/String;

    .line 24
    const-string v1, "https://wuxia.click"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mainUrl:Ljava/lang/String;

    .line 25
    const-string v1, "https://wuxiaworld.eu"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->secondUrl:Ljava/lang/String;

    .line 26
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->wuxiaclickicon:I

    iput v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->iconId:I

    const/4 v1, 0x1

    .line 27
    iput-boolean v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->hasMainPage:Z

    .line 28
    iput-boolean v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->hasReviews:Z

    .line 29
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v2, 0x3

    .line 35
    new-array v3, v2, [Lkotlin/Pair;

    const-string v4, "User-Agent"

    const-string v5, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 36
    const-string v4, "Accept"

    const-string v6, "application/json"

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v1

    .line 37
    const-string v4, "Accept-Language"

    const-string v6, "en-US,en;q=0.9"

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v3, v6

    .line 34
    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v3

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    .line 40
    sget-object v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;

    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-static {v3}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v3

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mapper$delegate:Lkotlin/Lazy;

    const/16 v3, 0x25

    .line 46
    new-array v4, v3, [Lkotlin/Pair;

    const-string v7, "All"

    const-string v8, ""

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v4, v5

    .line 47
    const-string v9, "Mature"

    const-string v10, "mature"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v4, v1

    .line 48
    const-string v9, "Psychological"

    const-string v10, "psychological"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v4, v6

    .line 49
    const-string v9, "Tragedy"

    const-string v10, "tragedy"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v4, v2

    .line 50
    const-string v9, "Mystery"

    const-string v10, "mystery"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x4

    aput-object v9, v4, v10

    .line 51
    const-string v9, "Seinen"

    const-string v11, "seinen"

    invoke-static {v9, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v11, 0x5

    aput-object v9, v4, v11

    .line 52
    const-string v9, "Harem"

    const-string v12, "harem"

    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v12, 0x6

    aput-object v9, v4, v12

    .line 53
    const-string v9, "Mecha"

    const-string v13, "mecha"

    invoke-static {v9, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v13, 0x7

    aput-object v9, v4, v13

    .line 54
    const-string v9, "Xuanhuan"

    const-string v14, "xuanhuan"

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v14, 0x8

    aput-object v9, v4, v14

    .line 55
    const-string v9, "Josei"

    const-string v15, "josei"

    invoke-static {v9, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/16 v15, 0x9

    aput-object v9, v4, v15

    .line 56
    const-string v9, "Horror"

    const-string v3, "horror"

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xa

    aput-object v3, v4, v9

    .line 57
    const-string v3, "Adult"

    const-string v9, "adult"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xb

    aput-object v3, v4, v9

    .line 58
    const-string v3, "Sci-fi"

    const-string v9, "sci-fi"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xc

    aput-object v3, v4, v9

    .line 59
    const-string v3, "Action"

    const-string v9, "action"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xd

    aput-object v3, v4, v9

    .line 60
    const-string v3, "Smut"

    const-string v9, "smut"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xe

    aput-object v3, v4, v9

    .line 61
    const-string v3, "Drama"

    const-string v9, "drama"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0xf

    aput-object v3, v4, v9

    .line 62
    const-string v3, "Yaoi"

    const-string v9, "yaoi"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x10

    aput-object v3, v4, v9

    .line 63
    const-string v3, "School life"

    const-string v9, "school life"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x11

    aput-object v3, v4, v9

    .line 64
    const-string v3, "Comedy"

    const-string v9, "comedy"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x12

    aput-object v3, v4, v9

    .line 65
    const-string v3, "Gender bender"

    const-string v9, "gender bender"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x13

    aput-object v3, v4, v9

    .line 66
    const-string v3, "Adventure"

    const-string v9, "adventure"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x14

    aput-object v3, v4, v9

    .line 67
    const-string v3, "Shounen"

    const-string v9, "shounen"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x15

    aput-object v3, v4, v9

    .line 68
    const-string v3, "Romance"

    const-string v9, "romance"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x16

    aput-object v3, v4, v9

    .line 69
    const-string v3, "Fantasy"

    const-string v9, "fantasy"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x17

    aput-object v3, v4, v9

    .line 70
    const-string v3, "Xianxia"

    const-string v9, "xianxia"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x18

    aput-object v3, v4, v9

    .line 71
    const-string v3, "Martial arts"

    const-string v9, "martial arts"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x19

    aput-object v3, v4, v9

    .line 72
    const-string v3, "Shounen ai"

    const-string v9, "shounen ai"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1a

    aput-object v3, v4, v9

    .line 73
    const-string v3, "Supernatural"

    const-string v9, "supernatural"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1b

    aput-object v3, v4, v9

    .line 74
    const-string v3, "Slice of life"

    const-string v9, "slice of life"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1c

    aput-object v3, v4, v9

    .line 75
    const-string v3, "Ecchi"

    const-string v9, "ecchi"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1d

    aput-object v3, v4, v9

    .line 76
    const-string v3, "Sports"

    const-string v9, "sports"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1e

    aput-object v3, v4, v9

    .line 77
    const-string v3, "Shoujo"

    const-string v9, "shoujo"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x1f

    aput-object v3, v4, v9

    .line 78
    const-string v3, "Historical"

    const-string v9, "historical"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x20

    aput-object v3, v4, v9

    .line 79
    const-string v3, "Wuxia"

    const-string v9, "wuxia"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x21

    aput-object v3, v4, v9

    .line 80
    const-string v3, "Yuri"

    const-string v9, "yuri"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x22

    aput-object v3, v4, v9

    .line 81
    const-string v3, "Shoujo ai"

    const-string v9, "shoujo ai"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x23

    aput-object v3, v4, v9

    .line 82
    const-string v3, "Mtl"

    const-string v9, "mtl"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v9, 0x24

    aput-object v3, v4, v9

    .line 45
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mainCategories:Ljava/util/List;

    .line 86
    new-array v3, v11, [Lkotlin/Pair;

    const-string v4, "Translated chapters"

    const-string v9, "-num_of_chaps"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v5

    .line 87
    const-string v4, "Rating"

    const-string v9, "-rating"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v1

    .line 88
    const-string v4, "Name"

    const-string v9, "-name"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v6

    .line 89
    const-string v4, "Old"

    const-string v9, "-created_at"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v2

    .line 90
    const-string v4, "New"

    const-string v9, "created_at"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v10

    .line 85
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->orderBys:Ljava/util/List;

    const/16 v3, 0xae

    .line 94
    new-array v3, v3, [Lkotlin/Pair;

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v5

    .line 95
    const-string v4, "shotacon"

    const-string v5, "shotacon"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v1

    .line 96
    const-string v1, "handsome male lead"

    const-string v4, "handsome male lead"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v6

    .line 97
    const-string v1, "male protagonist"

    const-string v4, "male protagonist"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v2

    .line 98
    const-string v1, "beautiful female lead"

    const-string v2, "beautiful female lead"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v10

    .line 99
    const-string v1, "weak to strong"

    const-string v2, "weak to strong"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v11

    .line 100
    const-string v1, "transmigration"

    const-string v2, "transmigration"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v12

    .line 101
    const-string v1, "calm protagonist"

    const-string v2, "calm protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v13

    .line 102
    const-string v1, "clever protagonist"

    const-string v2, "clever protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v14

    .line 103
    const-string v1, "female protagonist"

    const-string v2, "female protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v3, v15

    .line 104
    const-string v1, "love interest falls in love first"

    const-string v2, "love interest falls in love first"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v3, v2

    .line 105
    const-string v1, "hard-working protagonist"

    const-string v2, "hard-working protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v3, v2

    .line 106
    const-string v1, "cultivation"

    const-string v2, "cultivation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v3, v2

    .line 107
    const-string v1, "strong love interests"

    const-string v2, "strong love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v3, v2

    .line 108
    const-string v1, "modern day"

    const-string v2, "modern day"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xe

    aput-object v1, v3, v2

    .line 109
    const-string v1, "nobles"

    const-string v2, "nobles"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xf

    aput-object v1, v3, v2

    .line 110
    const-string v1, "schemes and conspiracies"

    const-string v2, "schemes and conspiracies"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x10

    aput-object v1, v3, v2

    .line 111
    const-string v1, "wealthy characters"

    const-string v2, "wealthy characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x11

    aput-object v1, v3, v2

    .line 112
    const-string v1, "cunning protagonist"

    const-string v2, "cunning protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x12

    aput-object v1, v3, v2

    .line 113
    const-string v1, "misunderstandings"

    const-string v2, "misunderstandings"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x13

    aput-object v1, v3, v2

    .line 114
    const-string v1, "royalty"

    const-string v2, "royalty"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x14

    aput-object v1, v3, v2

    .line 115
    const-string v1, "devoted love interests"

    const-string v2, "devoted love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x15

    aput-object v1, v3, v2

    .line 116
    const-string v1, "multiple realms"

    const-string v2, "multiple realms"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x16

    aput-object v1, v3, v2

    .line 117
    const-string v1, "character growth"

    const-string v2, "character growth"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x17

    aput-object v1, v3, v2

    .line 118
    const-string v1, "arrogant characters"

    const-string v2, "arrogant characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x18

    aput-object v1, v3, v2

    .line 119
    const-string v1, "determined protagonist"

    const-string v2, "determined protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x19

    aput-object v1, v3, v2

    .line 120
    const-string v1, "reincarnation"

    const-string v2, "reincarnation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1a

    aput-object v1, v3, v2

    .line 121
    const-string v1, "past plays a big role"

    const-string v2, "past plays a big role"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1b

    aput-object v1, v3, v2

    .line 122
    const-string v1, "romantic subplot"

    const-string v2, "romantic subplot"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1c

    aput-object v1, v3, v2

    .line 123
    const-string v1, "magic"

    const-string v2, "magic"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1d

    aput-object v1, v3, v2

    .line 124
    const-string v1, "time skip"

    const-string v2, "time skip"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1e

    aput-object v1, v3, v2

    .line 125
    const-string v1, "dragons"

    const-string v2, "dragons"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x1f

    aput-object v1, v3, v2

    .line 126
    const-string v1, "adapted to manhua"

    const-string v2, "adapted to manhua"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x20

    aput-object v1, v3, v2

    .line 127
    const-string v1, "demons"

    const-string v2, "demons"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x21

    aput-object v1, v3, v2

    .line 128
    const-string v1, "aristocracy"

    const-string v2, "aristocracy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x22

    aput-object v1, v3, v2

    .line 129
    const-string v1, "alchemy"

    const-string v2, "alchemy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x23

    aput-object v1, v3, v2

    .line 130
    const-string v1, "hiding true identity"

    const-string v2, "hiding true identity"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x24

    aput-object v1, v3, v2

    .line 131
    const-string v1, "special abilities"

    const-string v2, "special abilities"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x25

    aput-object v1, v3, v2

    .line 132
    const-string v1, "multiple pov"

    const-string v2, "multiple pov"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x26

    aput-object v1, v3, v2

    .line 133
    const-string v1, "slow romance"

    const-string v2, "slow romance"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x27

    aput-object v1, v3, v2

    .line 134
    const-string v1, "wars"

    const-string v2, "wars"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x28

    aput-object v1, v3, v2

    .line 135
    const-string v1, "gods"

    const-string v2, "gods"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x29

    aput-object v1, v3, v2

    .line 136
    const-string v1, "ruthless protagonist"

    const-string v2, "ruthless protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2a

    aput-object v1, v3, v2

    .line 137
    const-string v1, "lucky protagonist"

    const-string v2, "lucky protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2b

    aput-object v1, v3, v2

    .line 138
    const-string v1, "monsters"

    const-string v2, "monsters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2c

    aput-object v1, v3, v2

    .line 139
    const-string v1, "hiding true abilities"

    const-string v2, "hiding true abilities"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2d

    aput-object v1, v3, v2

    .line 140
    const-string v1, "overpowered protagonist"

    const-string v2, "overpowered protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2e

    aput-object v1, v3, v2

    .line 141
    const-string v1, "polygamy"

    const-string v2, "polygamy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x2f

    aput-object v1, v3, v2

    .line 142
    const-string v1, "game elements"

    const-string v2, "game elements"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x30

    aput-object v1, v3, v2

    .line 143
    const-string v1, "possessive characters"

    const-string v2, "possessive characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x31

    aput-object v1, v3, v2

    .line 144
    const-string v1, "older love interests"

    const-string v2, "older love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x32

    aput-object v1, v3, v2

    .line 145
    const-string v1, "sword and magic"

    const-string v2, "sword and magic"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x33

    aput-object v1, v3, v2

    .line 146
    const-string v1, "doting love interests"

    const-string v2, "doting love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x34

    aput-object v1, v3, v2

    .line 147
    const-string v1, "beast companions"

    const-string v2, "beast companions"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x35

    aput-object v1, v3, v2

    .line 148
    const-string v1, "caring protagonist"

    const-string v2, "caring protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x36

    aput-object v1, v3, v2

    .line 149
    const-string v1, "death of loved ones"

    const-string v2, "death of loved ones"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x37

    aput-object v1, v3, v2

    .line 150
    const-string v1, "loyal subordinates"

    const-string v2, "loyal subordinates"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x38

    aput-object v1, v3, v2

    .line 151
    const-string v1, "artifacts"

    const-string v2, "artifacts"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x39

    aput-object v1, v3, v2

    .line 152
    const-string v1, "shameless protagonist"

    const-string v2, "shameless protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3a

    aput-object v1, v3, v2

    .line 153
    const-string v1, "sword wielder"

    const-string v2, "sword wielder"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3b

    aput-object v1, v3, v2

    .line 154
    const-string v1, "revenge"

    const-string v2, "revenge"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3c

    aput-object v1, v3, v2

    .line 155
    const-string v1, "second chance"

    const-string v2, "second chance"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3d

    aput-object v1, v3, v2

    .line 156
    const-string v1, "fantasy world"

    const-string v2, "fantasy world"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3e

    aput-object v1, v3, v2

    .line 157
    const-string v1, "tragic past"

    const-string v2, "tragic past"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x3f

    aput-object v1, v3, v2

    .line 158
    const-string v1, "cold love interests"

    const-string v2, "cold love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x40

    aput-object v1, v3, v2

    .line 159
    const-string v1, "immortals"

    const-string v2, "immortals"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x41

    aput-object v1, v3, v2

    .line 160
    const-string v1, "marriage"

    const-string v2, "marriage"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x42

    aput-object v1, v3, v2

    .line 161
    const-string v1, "body tempering"

    const-string v2, "body tempering"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x43

    aput-object v1, v3, v2

    .line 162
    const-string v1, "strength-based social hierarchy"

    const-string v2, "strength-based social hierarchy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x44

    aput-object v1, v3, v2

    .line 163
    const-string v1, "european ambience"

    const-string v2, "european ambience"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x45

    aput-object v1, v3, v2

    .line 164
    const-string v1, "adapted to manhwa"

    const-string v2, "adapted to manhwa"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x46

    aput-object v1, v3, v2

    .line 165
    const-string v1, "betrayal"

    const-string v2, "betrayal"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x47

    aput-object v1, v3, v2

    .line 166
    const-string v1, "pregnancy"

    const-string v2, "pregnancy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x48

    aput-object v1, v3, v2

    .line 167
    const-string v1, "genius protagonist"

    const-string v2, "genius protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x49

    aput-object v1, v3, v2

    .line 168
    const-string v1, "underestimated protagonist"

    const-string v2, "underestimated protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4a

    aput-object v1, v3, v2

    .line 169
    const-string v1, "first-time interc**rse"

    const-string v2, "first-time interc**rse"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4b

    aput-object v1, v3, v2

    .line 170
    const-string v1, "hidden abilities"

    const-string v2, "hidden abilities"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4c

    aput-object v1, v3, v2

    .line 171
    const-string v1, "kingdoms"

    const-string v2, "kingdoms"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4d

    aput-object v1, v3, v2

    .line 172
    const-string v1, "confident protagonist"

    const-string v2, "confident protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4e

    aput-object v1, v3, v2

    .line 173
    const-string v1, "protagonist strong from the start"

    const-string v2, "protagonist strong from the start"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x4f

    aput-object v1, v3, v2

    .line 174
    const-string v1, "bloodlines"

    const-string v2, "bloodlines"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x50

    aput-object v1, v3, v2

    .line 175
    const-string v1, "power couple"

    const-string v2, "power couple"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x51

    aput-object v1, v3, v2

    .line 176
    const-string v1, "friendship"

    const-string v2, "friendship"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x52

    aput-object v1, v3, v2

    .line 177
    const-string v1, "manipulative characters"

    const-string v2, "manipulative characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x53

    aput-object v1, v3, v2

    .line 178
    const-string v1, "strong to stronger"

    const-string v2, "strong to stronger"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x54

    aput-object v1, v3, v2

    .line 179
    const-string v1, "depictions of cruelty"

    const-string v2, "depictions of cruelty"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x55

    aput-object v1, v3, v2

    .line 180
    const-string v1, "charismatic protagonist"

    const-string v2, "charismatic protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x56

    aput-object v1, v3, v2

    .line 181
    const-string v1, "fast cultivation"

    const-string v2, "fast cultivation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x57

    aput-object v1, v3, v2

    .line 182
    const-string v1, "unique cultivation technique"

    const-string v2, "unique cultivation technique"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x58

    aput-object v1, v3, v2

    .line 183
    const-string v1, "world travel"

    const-string v2, "world travel"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x59

    aput-object v1, v3, v2

    .line 184
    const-string v1, "academy"

    const-string v2, "academy"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5a

    aput-object v1, v3, v2

    .line 185
    const-string v1, "dense protagonist"

    const-string v2, "dense protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5b

    aput-object v1, v3, v2

    .line 186
    const-string v1, "elves"

    const-string v2, "elves"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5c

    aput-object v1, v3, v2

    .line 187
    const-string v1, "previous life talent"

    const-string v2, "previous life talent"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5d

    aput-object v1, v3, v2

    .line 188
    const-string v1, "poor to rich"

    const-string v2, "poor to rich"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5e

    aput-object v1, v3, v2

    .line 189
    const-string v1, "alternate world"

    const-string v2, "alternate world"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x5f

    aput-object v1, v3, v2

    .line 190
    const-string v1, "cold protagonist"

    const-string v2, "cold protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x60

    aput-object v1, v3, v2

    .line 191
    const-string v1, "politics"

    const-string v2, "politics"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x61

    aput-object v1, v3, v2

    .line 192
    const-string v1, "pill concocting"

    const-string v2, "pill concocting"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x62

    aput-object v1, v3, v2

    .line 193
    const-string v1, "fast learner"

    const-string v2, "fast learner"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x63

    aput-object v1, v3, v2

    .line 194
    const-string v1, "obsessive love"

    const-string v2, "obsessive love"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x64

    aput-object v1, v3, v2

    .line 195
    const-string v1, "r*pe"

    const-string v2, "r*pe"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x65

    aput-object v1, v3, v2

    .line 196
    const-string v1, "long separations"

    const-string v2, "long separations"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x66

    aput-object v1, v3, v2

    .line 197
    const-string v1, "money grubber"

    const-string v2, "money grubber"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x67

    aput-object v1, v3, v2

    .line 198
    const-string v1, "transported to another world"

    const-string v2, "transported to another world"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x68

    aput-object v1, v3, v2

    .line 199
    const-string v1, "cheats"

    const-string v2, "cheats"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x69

    aput-object v1, v3, v2

    .line 200
    const-string v1, "cautious protagonist"

    const-string v2, "cautious protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6a

    aput-object v1, v3, v2

    .line 201
    const-string v1, "mature protagonist"

    const-string v2, "mature protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6b

    aput-object v1, v3, v2

    .line 202
    const-string v1, "familial love"

    const-string v2, "familial love"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6c

    aput-object v1, v3, v2

    .line 203
    const-string v1, "arranged marriage"

    const-string v2, "arranged marriage"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6d

    aput-object v1, v3, v2

    .line 204
    const-string v1, "magical space"

    const-string v2, "magical space"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6e

    aput-object v1, v3, v2

    .line 205
    const-string v1, "comedic undertone"

    const-string v2, "comedic undertone"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x6f

    aput-object v1, v3, v2

    .line 206
    const-string v1, "mysterious past"

    const-string v2, "mysterious past"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x70

    aput-object v1, v3, v2

    .line 207
    const-string v1, "male yandere"

    const-string v2, "male yandere"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x71

    aput-object v1, v3, v2

    .line 208
    const-string v1, "mysterious family background"

    const-string v2, "mysterious family background"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x72

    aput-object v1, v3, v2

    .line 209
    const-string v1, "famous protagonist"

    const-string v2, "famous protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x73

    aput-object v1, v3, v2

    .line 210
    const-string v1, "magic formations"

    const-string v2, "magic formations"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x74

    aput-object v1, v3, v2

    .line 211
    const-string v1, "family conflict"

    const-string v2, "family conflict"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x75

    aput-object v1, v3, v2

    .line 212
    const-string v1, "system administrator"

    const-string v2, "system administrator"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x76

    aput-object v1, v3, v2

    .line 213
    const-string v1, "reincarnated in another world"

    const-string v2, "reincarnated in another world"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x77

    aput-object v1, v3, v2

    .line 214
    const-string v1, "late romance"

    const-string v2, "late romance"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x78

    aput-object v1, v3, v2

    .line 215
    const-string v1, "heavenly tribulation"

    const-string v2, "heavenly tribulation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x79

    aput-object v1, v3, v2

    .line 216
    const-string v1, "proactive protagonist"

    const-string v2, "proactive protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7a

    aput-object v1, v3, v2

    .line 217
    const-string v1, "complex family relationships"

    const-string v2, "complex family relationships"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7b

    aput-object v1, v3, v2

    .line 218
    const-string v1, "pets"

    const-string v2, "pets"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7c

    aput-object v1, v3, v2

    .line 219
    const-string v1, "level system"

    const-string v2, "level system"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7d

    aput-object v1, v3, v2

    .line 220
    const-string v1, "enemies become allies"

    const-string v2, "enemies become allies"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7e

    aput-object v1, v3, v2

    .line 221
    const-string v1, "cute children"

    const-string v2, "cute children"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x7f

    aput-object v1, v3, v2

    .line 222
    const-string v1, "death"

    const-string v2, "death"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x80

    aput-object v1, v3, v2

    .line 223
    const-string v1, "mythical beasts"

    const-string v2, "mythical beasts"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x81

    aput-object v1, v3, v2

    .line 224
    const-string v1, "enemies become lovers"

    const-string v2, "enemies become lovers"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x82

    aput-object v1, v3, v2

    .line 225
    const-string v1, "soul power"

    const-string v2, "soul power"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x83

    aput-object v1, v3, v2

    .line 226
    const-string v1, "ancient china"

    const-string v2, "ancient china"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x84

    aput-object v1, v3, v2

    .line 227
    const-string v1, "dao comprehension"

    const-string v2, "dao comprehension"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x85

    aput-object v1, v3, v2

    .line 228
    const-string v1, "charming protagonist"

    const-string v2, "charming protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x86

    aput-object v1, v3, v2

    .line 229
    const-string v1, "acting"

    const-string v2, "acting"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x87

    aput-object v1, v3, v2

    .line 230
    const-string v1, "time travel"

    const-string v2, "time travel"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x88

    aput-object v1, v3, v2

    .line 231
    const-string v1, "multiple reincarnated individuals"

    const-string v2, "multiple reincarnated individuals"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x89

    aput-object v1, v3, v2

    .line 232
    const-string v1, "past trauma"

    const-string v2, "past trauma"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8a

    aput-object v1, v3, v2

    .line 233
    const-string v1, "absent parents"

    const-string v2, "absent parents"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8b

    aput-object v1, v3, v2

    .line 234
    const-string v1, "master-disciple relationship"

    const-string v2, "master-disciple relationship"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8c

    aput-object v1, v3, v2

    .line 235
    const-string v1, "childcare"

    const-string v2, "childcare"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8d

    aput-object v1, v3, v2

    .line 236
    const-string v1, "r*pe victim becomes lover"

    const-string v2, "r*pe victim becomes lover"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8e

    aput-object v1, v3, v2

    .line 237
    const-string v1, "family"

    const-string v2, "family"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8f

    aput-object v1, v3, v2

    .line 238
    const-string v1, "secret organizations"

    const-string v2, "secret organizations"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x90

    aput-object v1, v3, v2

    .line 239
    const-string v1, "phoenixes"

    const-string v2, "phoenixes"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x91

    aput-object v1, v3, v2

    .line 240
    const-string v1, "appearance different from actual age"

    const-string v2, "appearance different from actual age"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x92

    aput-object v1, v3, v2

    .line 241
    const-string v1, "curses"

    const-string v2, "curses"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x93

    aput-object v1, v3, v2

    .line 242
    const-string v1, "age progression"

    const-string v2, "age progression"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x94

    aput-object v1, v3, v2

    .line 243
    const-string v1, "secret identity"

    const-string v2, "secret identity"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x95

    aput-object v1, v3, v2

    .line 244
    const-string v1, "sharp-tongued characters"

    const-string v2, "sharp-tongued characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x96

    aput-object v1, v3, v2

    .line 245
    const-string v1, "naive protagonist"

    const-string v2, "naive protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x97

    aput-object v1, v3, v2

    .line 246
    const-string v1, "knights"

    const-string v2, "knights"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x98

    aput-object v1, v3, v2

    .line 247
    const-string v1, "kingdom building"

    const-string v2, "kingdom building"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x99

    aput-object v1, v3, v2

    .line 248
    const-string v1, "spatial manipulation"

    const-string v2, "spatial manipulation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9a

    aput-object v1, v3, v2

    .line 249
    const-string v1, "demon lord"

    const-string v2, "demon lord"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9b

    aput-object v1, v3, v2

    .line 250
    const-string v1, "tsundere"

    const-string v2, "tsundere"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9c

    aput-object v1, v3, v2

    .line 251
    const-string v1, "appearance changes"

    const-string v2, "appearance changes"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9d

    aput-object v1, v3, v2

    .line 252
    const-string v1, "cruel characters"

    const-string v2, "cruel characters"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9e

    aput-object v1, v3, v2

    .line 253
    const-string v1, "fantasy creatures"

    const-string v2, "fantasy creatures"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9f

    aput-object v1, v3, v2

    .line 254
    const-string v1, "assassins"

    const-string v2, "assassins"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa0

    aput-object v1, v3, v2

    .line 255
    const-string v1, "popular love interests"

    const-string v2, "popular love interests"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa1

    aput-object v1, v3, v2

    .line 256
    const-string v1, "spirit advisor"

    const-string v2, "spirit advisor"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa2

    aput-object v1, v3, v2

    .line 257
    const-string v1, "time manipulation"

    const-string v2, "time manipulation"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa3

    aput-object v1, v3, v2

    .line 258
    const-string v1, "dark"

    const-string v2, "dark"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa4

    aput-object v1, v3, v2

    .line 259
    const-string v1, "business management"

    const-string v2, "business management"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa5

    aput-object v1, v3, v2

    .line 260
    const-string v1, "heartwarming"

    const-string v2, "heartwarming"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa6

    aput-object v1, v3, v2

    .line 261
    const-string v1, "broken engagement"

    const-string v2, "broken engagement"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa7

    aput-object v1, v3, v2

    .line 262
    const-string v1, "destiny"

    const-string v2, "destiny"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa8

    aput-object v1, v3, v2

    .line 263
    const-string v1, "cooking"

    const-string v2, "cooking"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa9

    aput-object v1, v3, v2

    .line 264
    const-string v1, "religions"

    const-string v2, "religions"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xaa

    aput-object v1, v3, v2

    .line 265
    const-string v1, "protagonist with multiple bodies"

    const-string v2, "protagonist with multiple bodies"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xab

    aput-object v1, v3, v2

    .line 266
    const-string v1, "cute protagonist"

    const-string v2, "cute protagonist"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xac

    aput-object v1, v3, v2

    .line 267
    const-string v1, "r-18"

    const-string v2, "r-18"

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xad

    aput-object v1, v3, v2

    .line 93
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->tags:Ljava/util/List;

    return-void
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 27
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 28
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->hasReviews:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 32
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 26
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainCategories()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderBys()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 85
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public final getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 371
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v4, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_121

    goto :goto_9b

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 372
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_4e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 373
    :cond_4e
    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->secondUrl:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/novels/"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/recommendations/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 375
    :try_start_6d
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v4, 0x0

    move-object/from16 v17, v15

    move v15, v4

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v4, v1

    move-object v1, v5

    move-object/from16 v5, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_99

    return-object v1

    :cond_99
    move-object v1, v2

    move-object v2, v0

    :goto_9b
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 376
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-string v4, "<get-mapper>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 510
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 509
    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 376
    check-cast v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;

    .line 377
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->getResults()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 511
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 512
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ce
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 513
    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    .line 378
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->getName()Ljava/lang/String;

    move-result-object v5
    :try_end_de
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_de} :catch_121

    const-string v6, ""

    if-nez v5, :cond_e4

    move-object v8, v6

    goto :goto_e5

    :cond_e4
    move-object v8, v5

    .line 379
    :goto_e5
    :try_start_e5
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->getSlug()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_ec

    goto :goto_ed

    :cond_ec
    move-object v6, v5

    .line 380
    :goto_ed
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/novel/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 381
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;)V

    move-object v11, v5

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 513
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ce

    .line 514
    :cond_11e
    check-cast v3, Ljava/util/List;
    :try_end_120
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_120} :catch_121

    goto :goto_125

    .line 386
    :catch_121
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_125
    return-object v3
.end method

.method public final getSecondUrl()Ljava/lang/String;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->secondUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 320
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    const-string v20, ""

    const/4 v15, 0x3

    const/4 v5, 0x1

    const/4 v14, 0x2

    const/4 v12, 0x0

    if-eqz v3, :cond_7f

    if-eq v3, v5, :cond_69

    if-eq v3, v14, :cond_40

    if-ne v3, v15, :cond_38

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2fb

    :cond_38
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_40
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lorg/jsoup/nodes/Element;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lorg/jsoup/nodes/Document;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    :try_start_60
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_63} :catch_66

    move-object v12, v4

    goto/16 :goto_205

    :catch_66
    move-object v12, v4

    goto/16 :goto_29a

    :cond_69
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v34, v3

    move-object v3, v1

    move-object/from16 v1, v34

    move-object/from16 v35, v5

    move-object v5, v4

    move-object/from16 v4, v35

    goto :goto_b9

    :cond_7f
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 321
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v23, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v5, v23

    if-ne v3, v5, :cond_b8

    return-object v5

    :cond_b8
    move-object v4, v0

    .line 320
    :goto_b9
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 322
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 324
    const-string v6, "div.mantine-Container-root > div.mantine-Paper-root.mantine-Card-root > div"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v15

    .line 325
    const-string v6, "h5.mantine-Title-root"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_d7

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_d4

    goto :goto_d7

    :cond_d4
    move-object v12, v6

    :cond_d5
    const/4 v14, 0x0

    goto :goto_fb

    .line 326
    :cond_d7
    :goto_d7
    const-string v6, ".mantine-1ra9ysm"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_e4

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v12

    goto :goto_e5

    :cond_e4
    const/4 v12, 0x0

    :goto_e5
    if-nez v12, :cond_d5

    if-eqz v15, :cond_f6

    .line 327
    const-string v6, "h5"

    invoke-virtual {v15, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_f6

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v12

    goto :goto_f7

    :cond_f6
    const/4 v12, 0x0

    :goto_f7
    if-nez v12, :cond_d5

    const/4 v14, 0x0

    return-object v14

    .line 330
    :goto_fb
    const-string v6, "#mantine-w6wvmvx9b-panel-description div.mantine-Text-root"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_10c

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_10a

    goto :goto_10c

    :cond_10a
    move-object v13, v6

    goto :goto_130

    .line 331
    :cond_10c
    :goto_10c
    const-string v6, ".mantine-tpna8b"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_119

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_11a

    :cond_119
    move-object v6, v14

    :goto_11a
    if-nez v6, :cond_10a

    if-eqz v15, :cond_12b

    .line 332
    const-string v6, "div.mantine-Spoiler-root > div.mantine-Spoiler-content > div > div.mantine-Text-root"

    invoke-virtual {v15, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_12b

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_12c

    :cond_12b
    move-object v6, v14

    :goto_12c
    if-nez v6, :cond_10a

    move-object/from16 v13, v20

    .line 335
    :goto_130
    const-string v6, ".mantine-ss2azu"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const-string v7, "By "

    if-eqz v6, :cond_14a

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_14a

    const/4 v8, 0x2

    invoke-static {v6, v7, v14, v8, v14}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_148

    goto :goto_14b

    :cond_148
    :goto_148
    move-object v11, v6

    goto :goto_161

    :cond_14a
    const/4 v8, 0x2

    :goto_14b
    if-eqz v15, :cond_160

    .line 336
    const-string v6, "div.mantine-lqk3v2 > div"

    invoke-virtual {v15, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_160

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_160

    invoke-static {v6, v7, v14, v8, v14}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_148

    :cond_160
    move-object v11, v14

    .line 338
    :goto_161
    const-string v6, "/"

    invoke-static {v1, v6, v14, v8, v14}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 339
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v1, v9}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v6, v14, v8, v14}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 340
    iget-object v10, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v10, Ljava/util/Map;

    invoke-interface {v10, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    iget-object v9, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->secondUrl:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/api/chapters/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 343
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 345
    :try_start_19b
    sget-object v6, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v21

    iget-object v9, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$7:Ljava/lang/Object;

    iput v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I
    :try_end_1b5
    .catch Ljava/lang/Exception; {:try_start_19b .. :try_end_1b5} :catch_27c

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v22, v9

    move/from16 v9, v16

    move-object/from16 v23, v10

    move/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v24, v11

    move-object/from16 v11, v16

    const-wide/16 v18, 0x0

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-wide/from16 v12, v18

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v27, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v28, v3

    move-object/from16 v3, v21

    move-object/from16 v21, v4

    move-object/from16 v4, v17

    move-object/from16 v29, v5

    move-object/from16 v5, v22

    move-object/from16 v17, v2

    :try_start_1ec
    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1f0
    .catch Ljava/lang/Exception; {:try_start_1ec .. :try_end_1f0} :catch_279

    move-object/from16 v12, v29

    if-ne v3, v12, :cond_1f5

    return-object v12

    :cond_1f5
    move-object v10, v1

    move-object v1, v3

    move-object/from16 v11, v21

    move-object/from16 v3, v23

    move-object/from16 v5, v24

    move-object/from16 v7, v25

    move-object/from16 v6, v26

    move-object/from16 v8, v27

    move-object/from16 v9, v28

    .line 320
    :goto_205
    :try_start_205
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 346
    invoke-direct {v11}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-string v13, "<get-mapper>(...)"

    invoke-static {v4, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 508
    new-instance v13, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$$inlined$readValue$1;

    invoke-direct {v13}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$$inlined$readValue$1;-><init>()V

    check-cast v13, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 507
    invoke-virtual {v4, v1, v13}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 346
    check-cast v1, Ljava/util/List;

    .line 347
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_225
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_29a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;

    .line 348
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->getTitle()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_239

    move-object/from16 v13, v20

    .line 349
    :cond_239
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->getNovSlugChapSlug()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_240

    goto :goto_225

    .line 350
    :cond_240
    invoke-virtual {v11}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/chapter/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v29

    .line 351
    move-object/from16 v27, v11

    check-cast v27, Lcom/lagradost/quicknovel/MainAPI;

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v28

    const/16 v32, 0xc

    const/16 v33, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-static/range {v27 .. v33}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_278
    .catch Ljava/lang/Exception; {:try_start_205 .. :try_end_278} :catch_29a

    goto :goto_225

    :catch_279
    move-object/from16 v12, v29

    goto :goto_28b

    :catch_27c
    move-object/from16 v28, v3

    move-object/from16 v21, v4

    move-object/from16 v23, v10

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-object/from16 v27, v15

    move-object v12, v5

    :goto_28b
    move-object v10, v1

    move-object/from16 v11, v21

    move-object/from16 v3, v23

    move-object/from16 v5, v24

    move-object/from16 v7, v25

    move-object/from16 v6, v26

    move-object/from16 v8, v27

    move-object/from16 v9, v28

    :catch_29a
    :cond_29a
    :goto_29a
    move-object/from16 v16, v5

    move-object v15, v6

    move-object v4, v7

    move-object v5, v10

    move-object/from16 v18, v11

    .line 356
    const-string v1, ".mantine-Image-image"

    invoke-virtual {v9, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const-string v6, "src"

    if-eqz v1, :cond_2b4

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2b2

    goto :goto_2b4

    :cond_2b2
    :goto_2b2
    move-object v14, v1

    goto :goto_2c4

    :cond_2b4
    :goto_2b4
    if-eqz v8, :cond_2c3

    .line 357
    const-string v1, "img"

    invoke-virtual {v8, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_2c3

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2b2

    :cond_2c3
    const/4 v14, 0x0

    .line 359
    :goto_2c4
    move-object/from16 v1, v18

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    move-object v6, v3

    check-cast v6, Ljava/util/List;

    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;

    const/16 v20, 0x0

    move-object v13, v3

    move-object/from16 v17, v8

    move-object/from16 v19, v5

    invoke-direct/range {v13 .. v20}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Element;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v3

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v1

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_2fb

    return-object v12

    :cond_2fb
    :goto_2fb
    return-object v1
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 419
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    const/4 v5, 0x2

    const/4 v15, 0x1

    const/4 v13, 0x0

    if-eqz v4, :cond_4e

    if-eq v4, v15, :cond_3f

    if-ne v4, v5, :cond_37

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v21, v13

    goto/16 :goto_127

    :cond_37
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    :try_start_47
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4a} :catch_f9

    move-object v5, v4

    move-object v4, v2

    move-object v2, v6

    goto :goto_aa

    :cond_4e
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 420
    const-string v2, "/"

    invoke-static {v1, v2, v13, v5, v13}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 421
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/api/getchapter/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 423
    :try_start_76
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iget-object v14, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput v15, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_84} :catch_f9

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v18, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object v5, v2

    move-object v2, v6

    move-object/from16 v6, v18

    move-object/from16 v18, v3

    :try_start_a2
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_a9

    return-object v2

    :cond_a9
    move-object v5, v0

    .line 419
    :goto_aa
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 424
    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    .line 425
    const-string v5, "text"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_c5

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v13
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_c4} :catch_f7

    goto :goto_c6

    :cond_c5
    const/4 v13, 0x0

    :goto_c6
    if-nez v13, :cond_ca

    const/4 v5, 0x0

    return-object v5

    :cond_ca
    const/4 v5, 0x0

    .line 426
    :try_start_cb
    move-object v6, v13

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    new-array v7, v4, [Ljava/lang/String;

    const-string v4, "\n"

    const/4 v8, 0x0

    aput-object v4, v7, v8

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 427
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    const-string v4, ""

    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    sget-object v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;

    move-object v12, v4

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/16 v13, 0x1e

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v6 .. v14}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_f6
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_f6} :catch_fb

    goto :goto_13d

    :catch_f7
    const/4 v5, 0x0

    goto :goto_fb

    :catch_f9
    move-object v2, v6

    move-object v5, v13

    .line 436
    :catch_fb
    :goto_fb
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v21, v5

    move-object v5, v1

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_126

    return-object v2

    :cond_126
    move-object v2, v1

    :goto_127
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 437
    const-string v2, "#__next .mantine-Container-root .mantine-Paper-root > div:nth-child(4) > div"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_13a

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v13

    goto :goto_13c

    :cond_13a
    move-object/from16 v13, v21

    :goto_13c
    move-object v1, v13

    :goto_13d
    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 30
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

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v14

    .line 270
    iget v5, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    const/16 v22, 0x0

    if-eqz v5, :cond_45

    if-ne v5, v7, :cond_3d

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_10e

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 276
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "All"

    if-eqz v3, :cond_5c

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_56

    goto :goto_5c

    :cond_56
    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e

    :cond_5c
    :goto_5c
    move-object/from16 v2, v22

    .line 277
    :cond_5e
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_70

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6a

    goto :goto_70

    :cond_6a
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_72

    :cond_70
    :goto_70
    move-object/from16 v1, v22

    .line 278
    :cond_72
    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_82

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7f

    goto :goto_82

    :cond_7f
    move-object/from16 v3, p3

    goto :goto_84

    :cond_82
    :goto_82
    const-string v3, "-num_of_chaps"

    .line 280
    :goto_84
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    if-nez v1, :cond_9c

    if-eqz v2, :cond_9c

    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "tag/"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_b2

    :cond_9c
    if-eqz v1, :cond_b0

    if-nez v2, :cond_b0

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "category/"

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_b2

    .line 283
    :cond_b0
    const-string v1, "search"

    .line 284
    :goto_b2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?page="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&order_by="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    .line 285
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v2, 0x0

    move-object/from16 v23, v14

    move-wide v14, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0xffe

    const/16 v21, 0x0

    move-object/from16 v19, v4

    invoke-static/range {v5 .. v21}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v2, v23

    if-ne v3, v2, :cond_10d

    return-object v2

    :cond_10d
    move-object v2, v0

    :goto_10e
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 287
    const-string v4, "div.mantine-Grid-root > div.mantine-Grid-col > div > a"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v4, "select(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 488
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 497
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12c
    :goto_12c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_174

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 496
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 288
    const-string v6, "href"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_143

    :goto_140
    move-object/from16 v5, v22

    goto :goto_16e

    :cond_143
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 289
    const-string v6, "div.mantine-w2rcte > div"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_154

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    move-object v8, v6

    goto :goto_156

    :cond_154
    move-object/from16 v8, v22

    :goto_156
    if-nez v8, :cond_159

    goto :goto_140

    :cond_159
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 291
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;-><init>(Lorg/jsoup/nodes/Element;)V

    move-object v11, v6

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_16e
    if-eqz v5, :cond_12c

    .line 496
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_12c

    .line 500
    :cond_174
    check-cast v4, Ljava/util/List;

    .line 295
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 390
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3f

    if-ne v3, v4, :cond_37

    iget-boolean v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->Z$0:Z

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    :try_start_30
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_172

    move/from16 v20, v4

    goto/16 :goto_b9

    :cond_37
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 395
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_53

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 396
    :cond_53
    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->secondUrl:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/review/?novel_id="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&itemsPerPage=10"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 398
    :try_start_7e
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    move/from16 v14, p3

    iput-boolean v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->Z$0:Z

    iput v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v17, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move/from16 v20, v4

    move-object v4, v1

    move-object v1, v5

    move-object/from16 v5, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b5

    return-object v1

    :cond_b5
    move/from16 v3, p3

    move-object v1, v2

    move-object v2, v0

    :goto_b9
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 399
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-string v5, "<get-mapper>(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 516
    new-instance v5, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$$inlined$readValue$1;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$$inlined$readValue$1;-><init>()V

    check-cast v5, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 515
    invoke-virtual {v4, v1, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 399
    check-cast v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;

    .line 400
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->getResults()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_16d

    check-cast v1, Ljava/lang/Iterable;

    .line 517
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 526
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e8
    :goto_e8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 525
    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;

    .line 401
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getSpoiler()Ljava/lang/Boolean;

    move-result-object v6

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_106

    if-nez v3, :cond_106

    goto :goto_163

    .line 402
    :cond_106
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getDescription()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_10d

    goto :goto_163

    .line 403
    :cond_10d
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getCreatedAt()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_120

    const-string v11, "T"

    const-string v12, " "

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v12, v6

    goto :goto_121

    :cond_120
    move-object v12, v7

    .line 404
    :goto_121
    new-instance v6, Lcom/lagradost/quicknovel/UserReview;

    .line 407
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getOwnerUser()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    move-result-object v8

    if-eqz v8, :cond_135

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->getUser()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    move-result-object v8

    if-eqz v8, :cond_135

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->getUsername()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_137

    :cond_135
    const-string v8, "User"

    :cond_137
    move-object v11, v8

    .line 409
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getOwnerUser()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    move-result-object v10

    if-eqz v10, :cond_146

    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->getImageUrl()Ljava/lang/String;

    move-result-object v10

    goto :goto_147

    :cond_146
    move-object v10, v7

    :goto_147
    invoke-static {v8, v10}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 410
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->getTotalScore()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_15b

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    mul-int/lit16 v5, v5, 0xc8

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_15b
    move-object v14, v7

    const/4 v15, 0x0

    const/4 v10, 0x0

    move-object v8, v6

    .line 404
    invoke-direct/range {v8 .. v15}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    move-object v7, v6

    :goto_163
    if-eqz v7, :cond_e8

    .line 525
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_e8

    .line 529
    :cond_16a
    check-cast v4, Ljava/util/List;

    goto :goto_176

    .line 413
    :cond_16d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_171} :catch_172

    goto :goto_176

    .line 415
    :catch_172
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_176
    return-object v4
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 298
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v4, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_13a

    goto/16 :goto_a7

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 299
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "encode(...)"

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, "+"

    const-string v8, "%20"

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/search?search="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 303
    :try_start_79
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->apiHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v4, 0x0

    move-object/from16 v17, v15

    move v15, v4

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v4, v1

    move-object v1, v5

    move-object/from16 v5, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a5

    return-object v1

    :cond_a5
    move-object v1, v2

    move-object v2, v0

    .line 298
    :goto_a7
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 304
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-string v4, "<get-mapper>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 502
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 501
    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 304
    check-cast v1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->getResults()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_cd

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 305
    :cond_cd
    check-cast v1, Ljava/lang/Iterable;

    .line 503
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 504
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_137

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 505
    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;

    .line 306
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->getName()Ljava/lang/String;

    move-result-object v5
    :try_end_f0
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_f0} :catch_13a

    const-string v6, ""

    if-nez v5, :cond_f6

    move-object v8, v6

    goto :goto_f7

    :cond_f6
    move-object v8, v5

    .line 307
    :goto_f7
    :try_start_f7
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->getSlug()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_fe

    move-object v5, v6

    .line 308
    :cond_fe
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/novel/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 309
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->getImage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_120

    goto :goto_121

    :cond_120
    move-object v6, v4

    .line 311
    :goto_121
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;

    invoke-direct {v4, v6}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;-><init>(Ljava/lang/String;)V

    move-object v11, v4

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 505
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e0

    .line 506
    :cond_137
    check-cast v3, Ljava/util/List;
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_139} :catch_13a

    goto :goto_13e

    .line 316
    :catch_13a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_13e
    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.Related (com.lagradost.quicknovel.providers.WuxiaClickProvider$Related)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Related"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
        "",
        "name",
        "",
        "image",
        "slug",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getImage",
        "()Ljava/lang/String;",
        "getName",
        "getSlug",
        "component1",
        "component2",
        "component3",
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

.field private final name:Ljava/lang/String;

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

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 460
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 461
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    .line 462
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    .line 463
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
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

    .line 460
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;
    .registers 5

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "image"
    .end annotation

    .line 462
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "name"
    .end annotation

    .line 461
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "slug"
    .end annotation

    .line 463
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->image:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->slug:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Related(name="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", image="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", slug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.RelatedResponse (com.lagradost.quicknovel.providers.WuxiaClickProvider$RelatedResponse)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RelatedResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0019\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;",
        "",
        "results",
        "",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
            ">;)V"
        }
    .end annotation

    const-string v0, "results"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 456
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 457
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_8

    .line 457
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 456
    :cond_8
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;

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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;"
        }
    .end annotation

    const-string v0, "results"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getResults()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "results"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;",
            ">;"
        }
    .end annotation

    .line 457
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;->results:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RelatedResponse(results="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaClickChapterItem (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaClickChapterItem)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaClickChapterItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;",
        "",
        "title",
        "",
        "novSlugChapSlug",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getNovSlugChapSlug",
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
.field private final novSlugChapSlug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 451
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 452
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    .line 453
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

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

    .line 451
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getNovSlugChapSlug()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "novSlugChapSlug"
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "title"
    .end annotation

    .line 452
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;->novSlugChapSlug:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WuxiaClickChapterItem(title="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", novSlugChapSlug="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaClickSearchItem (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaClickSearchItem)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaClickSearchItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
        "",
        "name",
        "",
        "slug",
        "image",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getImage",
        "()Ljava/lang/String;",
        "getName",
        "getSlug",
        "component1",
        "component2",
        "component3",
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

.field private final name:Ljava/lang/String;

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

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 445
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 446
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    .line 447
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    .line 448
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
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

    .line 445
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;
    .registers 5

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "image"
    .end annotation

    .line 448
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "name"
    .end annotation

    .line 446
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "slug"
    .end annotation

    .line 447
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;->image:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WuxiaClickSearchItem(name="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaClickSearchResponse (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaClickSearchResponse)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaClickSearchResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;",
        "",
        "results",
        "",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
            ">;)V"
        }
    .end annotation

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 442
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 441
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;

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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getResults()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "results"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchItem;",
            ">;"
        }
    .end annotation

    .line 442
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;->results:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WuxiaClickSearchResponse(results="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaWorldOwner (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaWorldOwner)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaWorldOwner"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J!\u0010\r\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001J\t\u0010\u0013\u001a\u00020\u0005H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;",
        "",
        "user",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;",
        "imageUrl",
        "",
        "(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)V",
        "getImageUrl",
        "()Ljava/lang/String;",
        "getUser",
        "()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;",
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
.field private final imageUrl:Ljava/lang/String;

.field private final user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)V
    .registers 3

    .line 478
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    .line 480
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_6

    move-object p1, v0

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v0

    .line 478
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->copy(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getImageUrl()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "imageUrl"
    .end annotation

    .line 480
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getUser()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "user"
    .end annotation

    .line 479
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->user:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->imageUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WuxiaWorldOwner(user="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", imageUrl="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaWorldReviewItem (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaWorldReviewItem)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaWorldReviewItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0018\u0008\u0082\u0008\u0018\u00002\u00020\u0001BA\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0015J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\nH\u00c6\u0003\u00a2\u0006\u0002\u0010\u0012JJ\u0010\u001c\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001\u00a2\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\n2\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010 \u001a\u00020\u0005H\u00d6\u0001J\t\u0010!\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u00088\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0017\u0010\t\u001a\u0004\u0018\u00010\n8\u0007\u00a2\u0006\n\n\u0002\u0010\u0013\u001a\u0004\u0008\u0011\u0010\u0012R\u0017\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007\u00a2\u0006\n\n\u0002\u0010\u0016\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\""
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
        "",
        "description",
        "",
        "totalScore",
        "",
        "createdAt",
        "ownerUser",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;",
        "spoiler",
        "",
        "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)V",
        "getCreatedAt",
        "()Ljava/lang/String;",
        "getDescription",
        "getOwnerUser",
        "()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;",
        "getSpoiler",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getTotalScore",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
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

.field private final description:Ljava/lang/String;

.field private final ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

.field private final spoiler:Ljava/lang/Boolean;

.field private final totalScore:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 9

    const/16 v6, 0x1f

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)V
    .registers 6

    .line 470
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 471
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    .line 472
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    .line 473
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    .line 474
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    .line 475
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 12

    and-int/lit8 p7, p6, 0x1

    const/4 v0, 0x0

    if-eqz p7, :cond_7

    move-object p7, v0

    goto :goto_8

    :cond_7
    move-object p7, p1

    :goto_8
    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_e

    move-object v1, v0

    goto :goto_f

    :cond_e
    move-object v1, p2

    :goto_f
    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_15

    move-object v2, v0

    goto :goto_16

    :cond_15
    move-object v2, p3

    :goto_16
    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_1c

    move-object v3, v0

    goto :goto_1d

    :cond_1c
    move-object v3, p4

    :goto_1d
    and-int/lit8 p1, p6, 0x10

    if-eqz p1, :cond_23

    move-object p6, v0

    goto :goto_24

    :cond_23
    move-object p6, p5

    :goto_24
    move-object p1, p0

    move-object p2, p7

    move-object p3, v1

    move-object p4, v2

    move-object p5, v3

    .line 470
    invoke-direct/range {p1 .. p6}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->copy(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    return-object v0
.end method

.method public final component5()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;
    .registers 13

    new-instance v6, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;Ljava/lang/Boolean;)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getCreatedAt()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_at"
    .end annotation

    .line 473
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "description"
    .end annotation

    .line 471
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getOwnerUser()Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "owner_user"
    .end annotation

    .line 474
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    return-object v0
.end method

.method public final getSpoiler()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "spoiler"
    .end annotation

    .line 475
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getTotalScore()Ljava/lang/Integer;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "total_score"
    .end annotation

    .line 472
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    if-nez v2, :cond_39

    goto :goto_3d

    :cond_39
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_3d
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->description:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->totalScore:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->createdAt:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->ownerUser:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldOwner;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;->spoiler:Ljava/lang/Boolean;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "WuxiaWorldReviewItem(description="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", totalScore="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ownerUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spoiler="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaWorldReviewResponse (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaWorldReviewResponse)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaWorldReviewResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;",
        "",
        "results",
        "",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
            ">;)V"
        }
    .end annotation

    .line 466
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 467
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 466
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;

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
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getResults()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "results"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewItem;",
            ">;"
        }
    .end annotation

    .line 467
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;->results:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WuxiaWorldReviewResponse(results="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.WuxiaWorldUserDetail (com.lagradost.quicknovel.providers.WuxiaClickProvider$WuxiaWorldUserDetail)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
.super Ljava/lang/Object;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WuxiaWorldUserDetail"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;",
        "",
        "username",
        "",
        "(Ljava/lang/String;)V",
        "getUsername",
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
.field private final username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 484
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 483
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getUsername()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "username"
    .end annotation

    .line 484
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldUserDetail;->username:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WuxiaWorldUserDetail(username="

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

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0
    }
    l = {
        0x177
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02411 (com.lagradost.quicknovel.providers.WuxiaClickProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x141,
        0x159,
        0x167
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "document",
        "infoDiv",
        "title",
        "synopsis",
        "author",
        "chaptersList"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WuxiaClickProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nWuxiaClickProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaClickProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,487:1\n1603#2,9:488\n1855#2:497\n1856#2:500\n1612#2:501\n1#3:498\n1#3:499\n*S KotlinDebug\n*F\n+ 1 WuxiaClickProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2\n*L\n364#1:488,9\n364#1:497\n364#1:500\n364#1:501\n364#1:499\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider$load$2"
    f = "WuxiaClickProvider.kt"
    i = {}
    l = {
        0x16f
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $infoDiv:Lorg/jsoup/nodes/Element;

.field final synthetic $posterUrl:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Element;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/jsoup/nodes/Element;",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$posterUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$author:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$url:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 12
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

    new-instance v8, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$posterUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$author:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$url:Ljava/lang/String;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Element;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 359
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    if-ne v1, v2, :cond_14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/StreamResponse;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_ae

    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 360
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$posterUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 361
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 362
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$author:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 363
    move-object v1, p1

    check-cast v1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    const/4 v4, 0x0

    if-eqz v3, :cond_47

    const-string v5, "div.mantine-Group-root.mantine-1uxmzbt > div.mantine-1huvzos"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_47

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_48

    :cond_47
    move-object v3, v4

    :goto_48
    invoke-static {v1, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 364
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_97

    const-string v3, "div.mantine-Spoiler-root > div.mantine-Spoiler-content > div > div.mantine-Group-root > div"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    if-eqz v1, :cond_97

    check-cast v1, Ljava/lang/Iterable;

    .line 488
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 497
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_64
    :goto_64
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_94

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 496
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 365
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    const-string v6, "text(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object v5, v4

    :goto_8e
    if-eqz v5, :cond_64

    .line 496
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_64

    .line 501
    :cond_94
    move-object v4, v3

    check-cast v4, Ljava/util/List;

    .line 364
    :cond_97
    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 367
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->$url:Ljava/lang/String;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$2;->label:I

    invoke-virtual {v1, v3, v4}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_ac

    return-object v0

    :cond_ac
    move-object v0, p1

    move-object p1, v1

    :goto_ae
    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 368
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02421 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x1a7,
        0x1b4
    }
    m = "loadHtml"
    n = {
        "this",
        "url"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02432 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadHtml$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "lineRaw",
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


# static fields
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "lineRaw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 428
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 429
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1d

    .line 430
    const-string p1, "<div style=\"padding-bottom: 24px;\">&nbsp;</div>"

    check-cast p1, Ljava/lang/CharSequence;

    goto :goto_34

    .line 432
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<div style=\"padding-bottom: 24px; line-height: 1.8;\">"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</div>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    :goto_34
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 427
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadHtml$2;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02441 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x11d
    }
    m = "loadMainPage"
    n = {
        "this",
        "url"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02451 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x18e
    }
    m = "loadReviews"
    n = {
        "this",
        "showSpoilers"
    }
    s = {
        "L$0",
        "Z$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider.C02461 (com.lagradost.quicknovel.providers.WuxiaClickProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaClickProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaClickProvider"
    f = "WuxiaClickProvider.kt"
    i = {
        0x0
    }
    l = {
        0x12f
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$RelatedResponse;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
    }
    k = 0x1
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

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$2$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$getRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;->$item:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 381
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 382
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$getRelated$2$1;->$item:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$Related;->getImage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$load$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$load$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$load$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickChapterItem;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
    }
    k = 0x1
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

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $card:Lorg/jsoup/nodes/Element;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Element;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;->$card:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 291
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 292
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadMainPage$returnValue$1$1;->$card:Lorg/jsoup/nodes/Element;

    const-string v1, "img"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_16

    const-string v1, "src"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$loadReviews$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$loadReviews$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$loadReviews$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaWorldReviewResponse;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
    }
    k = 0x1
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

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$mapper$2 (com.lagradost.quicknovel.providers.WuxiaClickProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;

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

    .line 41
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 42
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 40
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$search$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$search$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$WuxiaClickSearchResponse;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
    }
    k = 0x1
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

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaClickProvider$search$2$1 (com.lagradost.quicknovel.providers.WuxiaClickProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaClickProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaClickProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $cover:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;->$cover:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 311
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 312
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaClickProvider$search$2$1;->$cover:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
