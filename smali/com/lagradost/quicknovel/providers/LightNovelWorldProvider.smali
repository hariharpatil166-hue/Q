###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider (com.lagradost.quicknovel.providers.LightNovelWorldProvider)
.class public final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;,
        Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLightNovelWorldProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,333:1\n1603#2,9:334\n1855#2:343\n1856#2:345\n1612#2:346\n1655#2,8:347\n1603#2,9:356\n1855#2:365\n1856#2:367\n1612#2:368\n1855#2,2:370\n1603#2,9:372\n1855#2:381\n1856#2:383\n1612#2:384\n1549#2:385\n1620#2,3:386\n1#3:344\n1#3:355\n1#3:366\n1#3:369\n1#3:382\n1#3:389\n*S KotlinDebug\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider\n*L\n125#1:334,9\n125#1:343\n125#1:345\n125#1:346\n133#1:347,8\n154#1:356,9\n154#1:365\n154#1:367\n154#1:368\n181#1:370,2\n233#1:372,9\n233#1:381\n233#1:383\n233#1:384\n260#1:385\n260#1:386,3\n125#1:344\n154#1:366\n233#1:382\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0018\u00002\u00020\u0001:\u0007ABCDEFGB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010,\u001a\u0008\u0012\u0004\u0012\u00020-0\u0016H\u0086@\u00a2\u0006\u0002\u0010.J\u0018\u0010/\u001a\u0004\u0018\u0001002\u0006\u00101\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00102J\u0018\u00103\u001a\u0004\u0018\u00010\u00052\u0006\u00101\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00102J4\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\r2\u0008\u00107\u001a\u0004\u0018\u00010\u00052\u0008\u00108\u001a\u0004\u0018\u00010\u00052\u0008\u00109\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u0010:J,\u0010;\u001a\u0008\u0012\u0004\u0012\u00020<0\u00162\u0006\u00101\u001a\u00020\u00052\u0006\u00106\u001a\u00020\r2\u0006\u0010=\u001a\u00020\u0007H\u0096@\u00a2\u0006\u0002\u0010>J\u001c\u0010?\u001a\u0008\u0012\u0004\u0012\u00020-0\u00162\u0006\u0010@\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u00102R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\n\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0018\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\tR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR#\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001e8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\"\u0010#\u001a\u0004\u0008 \u0010!R\u0014\u0010$\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u001cR\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010(\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010\u0019R&\u0010*\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008+\u0010\u0019\u00a8\u0006H"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "baseHeaders",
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
        "tags",
        "getTags",
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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
        "Author",
        "Comment",
        "Novel",
        "PostsResponse",
        "RelatedResponse",
        "SearchNovel",
        "SearchResponseDto",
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
.field private final baseHeaders:Ljava/util/Map;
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
    .registers 10

    .line 13
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 14
    const-string v0, "LightNovelWorld"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->name:Ljava/lang/String;

    .line 15
    const-string v0, "https://lightnovelworld.org"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->hasMainPage:Z

    .line 17
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->light_novel_world:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->iconId:I

    .line 19
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->iconFullScreen:Z

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->hasReviews:Z

    .line 22
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    .line 24
    sget-object v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mapper$delegate:Lkotlin/Lazy;

    const/4 v1, 0x3

    .line 30
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 31
    const-string v3, "Accept"

    const-string v5, "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 32
    const-string v3, "Accept-Language"

    const-string v5, "en-US,en;q=0.9"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 29
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    .line 36
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "All"

    const-string v6, "all"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v2, v4

    .line 37
    const-string v7, "Ongoing"

    const-string v8, "ongoing"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v2, v0

    .line 38
    const-string v7, "Completed"

    const-string v8, "completed"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v2, v5

    .line 35
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mainCategories:Ljava/util/List;

    const/16 v2, 0x39

    .line 42
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 43
    const-string v3, "Action"

    const-string v6, "action"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 44
    const-string v3, "Adult"

    const-string v6, "adult"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v5

    .line 45
    const-string v3, "Adventure"

    const-string v6, "adventure"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v1

    .line 46
    const-string v3, "Anime"

    const-string v6, "anime"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x4

    aput-object v3, v2, v6

    .line 47
    const-string v3, "Arts"

    const-string v6, "arts"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x5

    aput-object v3, v2, v6

    .line 48
    const-string v3, "Comedy"

    const-string v6, "comedy"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x6

    aput-object v3, v2, v6

    .line 49
    const-string v3, "Drama"

    const-string v6, "drama"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x7

    aput-object v3, v2, v6

    .line 50
    const-string v3, "Eastern"

    const-string v6, "eastern"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x8

    aput-object v3, v2, v6

    .line 51
    const-string v3, "Ecchi"

    const-string v6, "ecchi"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x9

    aput-object v3, v2, v6

    .line 52
    const-string v3, "Fan-Fiction"

    const-string v6, "fan-fiction"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xa

    aput-object v3, v2, v6

    .line 53
    const-string v3, "Fantasy"

    const-string v6, "fantasy"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xb

    aput-object v3, v2, v6

    .line 54
    const-string v3, "Game"

    const-string v6, "game"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xc

    aput-object v3, v2, v6

    .line 55
    const-string v3, "Gender-Bender"

    const-string v6, "gender-bender"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xd

    aput-object v3, v2, v6

    .line 56
    const-string v3, "Harem"

    const-string v6, "harem"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xe

    aput-object v3, v2, v6

    .line 57
    const-string v3, "Historical"

    const-string v6, "historical"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0xf

    aput-object v3, v2, v6

    .line 58
    const-string v3, "Horror"

    const-string v6, "horror"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x10

    aput-object v3, v2, v6

    .line 59
    const-string v3, "Isekai"

    const-string v6, "isekai"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x11

    aput-object v3, v2, v6

    .line 60
    const-string v3, "Josei"

    const-string v6, "josei"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x12

    aput-object v3, v2, v6

    .line 61
    const-string v3, "Lgbt+"

    const-string v6, "lgbt+"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x13

    aput-object v3, v2, v6

    .line 62
    const-string v3, "Magic"

    const-string v6, "magic"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x14

    aput-object v3, v2, v6

    .line 63
    const-string v3, "Magical-Realism"

    const-string v6, "magical-realism"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x15

    aput-object v3, v2, v6

    .line 64
    const-string v3, "Manhua"

    const-string v6, "manhua"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x16

    aput-object v3, v2, v6

    .line 65
    const-string v3, "Martial-Arts"

    const-string v6, "martial-arts"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x17

    aput-object v3, v2, v6

    .line 66
    const-string v3, "Mature"

    const-string v6, "mature"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x18

    aput-object v3, v2, v6

    .line 67
    const-string v3, "Mecha"

    const-string v6, "mecha"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x19

    aput-object v3, v2, v6

    .line 68
    const-string v3, "Military"

    const-string v6, "military"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1a

    aput-object v3, v2, v6

    .line 69
    const-string v3, "Modern-Life"

    const-string v6, "modern-life"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1b

    aput-object v3, v2, v6

    .line 70
    const-string v3, "Movies"

    const-string v6, "movies"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1c

    aput-object v3, v2, v6

    .line 71
    const-string v3, "Mystery"

    const-string v6, "mystery"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1d

    aput-object v3, v2, v6

    .line 72
    const-string v3, "Other"

    const-string v6, "other"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1e

    aput-object v3, v2, v6

    .line 73
    const-string v3, "Psychological"

    const-string v6, "psychological"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x1f

    aput-object v3, v2, v6

    .line 74
    const-string v3, "Realistic-Fiction"

    const-string v6, "realistic-fiction"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x20

    aput-object v3, v2, v6

    .line 75
    const-string v3, "Reincarnation"

    const-string v6, "reincarnation"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x21

    aput-object v3, v2, v6

    .line 76
    const-string v3, "Romance"

    const-string v6, "romance"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x22

    aput-object v3, v2, v6

    .line 77
    const-string v3, "School-Life"

    const-string v6, "school-life"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x23

    aput-object v3, v2, v6

    .line 78
    const-string v3, "Sci-Fi"

    const-string v6, "sci-fi"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x24

    aput-object v3, v2, v6

    .line 79
    const-string v3, "Seinen"

    const-string v6, "seinen"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x25

    aput-object v3, v2, v6

    .line 80
    const-string v3, "Shoujo"

    const-string v6, "shoujo"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x26

    aput-object v3, v2, v6

    .line 81
    const-string v3, "Shoujo-Ai"

    const-string v6, "shoujo-ai"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x27

    aput-object v3, v2, v6

    .line 82
    const-string v3, "Shounen"

    const-string v6, "shounen"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x28

    aput-object v3, v2, v6

    .line 83
    const-string v3, "Shounen-Ai"

    const-string v6, "shounen-ai"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x29

    aput-object v3, v2, v6

    .line 84
    const-string v3, "Slice-Of-Life"

    const-string v6, "slice-of-life"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2a

    aput-object v3, v2, v6

    .line 85
    const-string v3, "Smut"

    const-string v6, "smut"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2b

    aput-object v3, v2, v6

    .line 86
    const-string v3, "Sports"

    const-string v6, "sports"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2c

    aput-object v3, v2, v6

    .line 87
    const-string v3, "Supernatural"

    const-string v6, "supernatural"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2d

    aput-object v3, v2, v6

    .line 88
    const-string v3, "System"

    const-string v6, "system"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2e

    aput-object v3, v2, v6

    .line 89
    const-string v3, "Tragedy"

    const-string v6, "tragedy"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x2f

    aput-object v3, v2, v6

    .line 90
    const-string v3, "Urban"

    const-string v6, "urban"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x30

    aput-object v3, v2, v6

    .line 91
    const-string v3, "Urban-Life"

    const-string v6, "urban-life"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x31

    aput-object v3, v2, v6

    .line 92
    const-string v3, "Video-Games"

    const-string v6, "video-games"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x32

    aput-object v3, v2, v6

    .line 93
    const-string v3, "War"

    const-string v6, "war"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x33

    aput-object v3, v2, v6

    .line 94
    const-string v3, "Wuxia"

    const-string v6, "wuxia"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x34

    aput-object v3, v2, v6

    .line 95
    const-string v3, "Xianxia"

    const-string v6, "xianxia"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x35

    aput-object v3, v2, v6

    .line 96
    const-string v3, "Xuanhuan"

    const-string v6, "xuanhuan"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x36

    aput-object v3, v2, v6

    .line 97
    const-string v3, "Yaoi"

    const-string v6, "yaoi"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x37

    aput-object v3, v2, v6

    .line 98
    const-string v3, "Yuri"

    const-string v6, "yuri"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v6, 0x38

    aput-object v3, v2, v6

    .line 41
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->tags:Ljava/util/List;

    .line 102
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "New"

    const-string v3, "new"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v4

    .line 103
    const-string v2, "Popular"

    const-string v3, "popular"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 104
    const-string v0, "Updates"

    const-string v2, "updates"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v5

    .line 101
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getBaseHeaders$p(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;)Ljava/util/Map;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    return-object p0
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->hasReviews:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 19
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 17
    iget v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->iconId:I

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

    .line 35
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->name:Ljava/lang/String;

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

    .line 101
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public final getRelated(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 228
    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v4, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_103

    goto :goto_82

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 229
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/api/recommendations/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 231
    :try_start_54
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->L$0:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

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

    if-ne v2, v1, :cond_80

    return-object v1

    :cond_80
    move-object v1, v2

    move-object v2, v0

    :goto_82
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 232
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

    .line 233
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->getNovels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_fe

    check-cast v1, Ljava/lang/Iterable;

    .line 372
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 381
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a7
    :goto_a7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_fb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 380
    check-cast v4, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    .line 234
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->getSlug()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_bb

    goto :goto_f5

    .line 235
    :cond_bb
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_c2

    goto :goto_f5

    .line 236
    :cond_c2
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    .line 238
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "/novel/"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 236
    new-instance v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;)V

    move-object v11, v5

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_f5
    if-eqz v6, :cond_a7

    .line 380
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a7

    .line 384
    :cond_fb
    check-cast v3, Ljava/util/List;

    goto :goto_107

    .line 242
    :cond_fe
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3
    :try_end_102
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_102} :catch_103

    goto :goto_107

    .line 244
    :catch_103
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_107
    return-object v3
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

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 34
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 166
    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/4 v15, 0x0

    const-string v14, "/"

    const/4 v12, 0x4

    const/4 v13, 0x3

    const/4 v11, 0x1

    const/4 v10, 0x2

    if-eqz v3, :cond_99

    if-eq v3, v11, :cond_84

    if-eq v3, v10, :cond_5e

    if-eq v3, v13, :cond_43

    if-ne v3, v12, :cond_3b

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2e1

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayList;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/jsoup/nodes/Document;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    const/4 v15, 0x0

    goto/16 :goto_2b0

    :cond_5e
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v7, Lorg/jsoup/nodes/Document;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v10, v6

    move-object v11, v7

    move-object v13, v8

    move-object/from16 v27, v14

    move-object v14, v9

    move-object v9, v5

    move-object v5, v3

    goto/16 :goto_1c6

    :cond_84
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v4

    move-object/from16 v22, v14

    move-object v14, v5

    move-object/from16 v30, v3

    move-object v3, v1

    move-object/from16 v1, v30

    goto :goto_dc

    :cond_99
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 167
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput v11, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v16, 0x0

    move/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v22, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v24, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v15, v24

    if-ne v3, v15, :cond_db

    return-object v15

    :cond_db
    move-object v14, v0

    :goto_dc
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v12

    .line 168
    const-string v3, "meta[name=novel-id]"

    invoke-virtual {v12, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    const-string v4, "content"

    if-eqz v3, :cond_f9

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_f9

    iget-object v5, v14, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    :cond_f9
    const-string v3, "h1.novel-title, meta[property=og:title]"

    invoke-virtual {v12, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_2e2

    .line 170
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "meta"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_112

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_116

    :cond_112
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    :goto_116
    if-eqz v3, :cond_2e2

    .line 169
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_2e2

    .line 173
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v9, v22

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v10, 0x0

    .line 174
    invoke-static {v1, v9, v10, v8, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_140

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "chapters/"

    goto :goto_14b

    :cond_140
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/chapters/"

    :goto_14b
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    .line 176
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "?page=1"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v14, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$5:Ljava/lang/Object;

    iput v8, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/16 v16, 0x0

    move-object/from16 v20, v6

    move-object/from16 v6, v16

    move-object/from16 v7, v16

    move-object/from16 v8, v16

    const/16 v16, 0x0

    move-object/from16 v27, v9

    move/from16 v9, v16

    move/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v21, v11

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v24, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v29, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v29

    if-ne v3, v12, :cond_1ba

    return-object v12

    :cond_1ba
    move-object v13, v1

    move-object v1, v3

    move-object/from16 v5, v20

    move-object/from16 v9, v21

    move-object/from16 v11, v22

    move-object/from16 v10, v23

    move-object/from16 v14, v24

    .line 166
    :goto_1c6
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 177
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 178
    const-string v3, ".pagination-pages option, select#pageSelect option"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->last()Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1ea

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1ea

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_1ea

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move v4, v3

    goto :goto_1eb

    :cond_1ea
    const/4 v4, 0x1

    .line 180
    :goto_1eb
    const-string v3, ".chapters-grid .chapter-card, .chapter-card"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    .line 181
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 370
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1fa
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_286

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 182
    const-string v6, "onclick"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_216

    move-object/from16 p1, v1

    move-object/from16 v0, v27

    const/4 v1, 0x2

    const/4 v8, 0x0

    const/4 v15, 0x0

    goto :goto_27e

    :cond_216
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 183
    const-string v7, "location.href=\'"

    const/4 v8, 0x2

    const/4 v15, 0x0

    invoke-static {v6, v7, v15, v8, v15}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\'"

    invoke-static {v6, v7, v15, v8, v15}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 184
    const-string v7, ".chapter-title, h3"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_235

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_239

    :cond_235
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    .line 185
    :cond_239
    move-object v3, v6

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    const/4 v8, 0x1

    xor-int/lit8 v16, v16, 0x1

    move-object/from16 p1, v1

    move-object/from16 v0, v27

    const/4 v1, 0x2

    const/4 v8, 0x0

    if-eqz v16, :cond_27e

    invoke-static {v6, v0, v8, v1, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_27e

    .line 186
    move-object v6, v14

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v23

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const/16 v27, 0xc

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v22, v6

    invoke-static/range {v22 .. v28}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_27e
    :goto_27e
    move-object/from16 v1, p1

    move-object/from16 v27, v0

    move-object/from16 v0, p0

    goto/16 :goto_1fa

    :cond_286
    const/4 v3, 0x1

    const/4 v15, 0x0

    if-le v4, v3, :cond_2b6

    .line 191
    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;

    const/4 v8, 0x0

    move-object v3, v0

    move-object v6, v14

    move-object v7, v9

    invoke-direct/range {v3 .. v8}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;-><init>(ILjava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    invoke-static {v0, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_2ab

    return-object v12

    :cond_2ab
    move-object v3, v9

    move-object v5, v10

    move-object v6, v11

    move-object v7, v13

    move-object v8, v14

    :goto_2b0
    move-object v9, v3

    move-object v4, v5

    move-object v11, v6

    move-object v5, v7

    move-object v14, v8

    goto :goto_2b8

    :cond_2b6
    move-object v4, v10

    move-object v5, v13

    .line 213
    :goto_2b8
    move-object v3, v14

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    move-object v6, v9

    check-cast v6, Ljava/util/List;

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;

    invoke-direct {v0, v11, v14, v15}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function2;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v0, 0x4

    iput v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_2e1

    return-object v12

    :cond_2e1
    :goto_2e1
    return-object v1

    :cond_2e2
    const/4 v15, 0x0

    return-object v15
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 283
    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_38

    if-ne v3, v15, :cond_30

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v20, v15

    goto :goto_65

    :cond_30
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_38
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 284
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move/from16 v20, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v1, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_64

    return-object v1

    :cond_64
    move-object v1, v2

    :goto_65
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 285
    const-string v2, "div.chapter-text, #chapter-content, .chapter-content, #chapter-container"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_75

    return-object v2

    .line 287
    :cond_75
    const-string v3, "script, style, .ads, .ad, .advertisement, .chapter-nav"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 289
    const-string v3, "> p"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    .line 290
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_ab

    .line 291
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    const-string v1, ""

    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    sget-object v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;

    move-object v11, v1

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/16 v12, 0x1e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_be

    .line 293
    :cond_ab
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_be

    move-object v2, v1

    :cond_be
    :goto_be
    return-object v2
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

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 107
    iget v6, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    const/4 v9, 0x1

    if-eqz v6, :cond_45

    if-ne v6, v9, :cond_3d

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_117

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 113
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "All"

    const-string v8, "all"

    if-eqz v4, :cond_5e

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_58

    goto :goto_5e

    :cond_58
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    :cond_5e
    :goto_5e
    move-object v3, v8

    .line 114
    :cond_5f
    move-object/from16 v4, p3

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_6f

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6c

    goto :goto_6f

    :cond_6c
    move-object/from16 v4, p3

    goto :goto_71

    :cond_6f
    :goto_6f
    const-string v4, "popular"

    .line 115
    :goto_71
    move-object v10, v2

    check-cast v10, Ljava/lang/CharSequence;

    if-eqz v10, :cond_94

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_7d

    goto :goto_94

    :cond_7d
    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_84

    goto :goto_94

    :cond_84
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v10, "&status="

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_96

    :cond_94
    :goto_94
    const-string v2, ""

    .line 117
    :goto_96
    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b8

    .line 118
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/ranking/?page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_eb

    .line 120
    :cond_b8
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/genre-"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/?page="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&order="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 123
    :goto_eb
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v9, v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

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

    const/16 v21, 0xffc

    const/16 v22, 0x0

    move-object v2, v7

    move-object v7, v1

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_116

    return-object v2

    :cond_116
    move-object v2, v0

    :goto_117
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 125
    const-string v4, "div.recommendations-grid > div.recommendation-card, .ranking-card, div.novel-item, article.card"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v4, "select(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 334
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 343
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_135
    :goto_135
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1aa

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 342
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 126
    const-string v6, "a"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_151

    const-string v8, "href"

    invoke-virtual {v6, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_152

    :cond_151
    move-object v6, v7

    :goto_152
    if-nez v6, :cond_155

    goto :goto_1a4

    :cond_155
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 127
    const-string v8, "h3, .card-title, .title"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_166

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    move-object v10, v8

    goto :goto_167

    :cond_166
    move-object v10, v7

    :goto_167
    if-nez v10, :cond_16a

    goto :goto_1a4

    :cond_16a
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 128
    const-string v8, "img"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_180

    const-string v9, "src"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_17e

    goto :goto_180

    :cond_17e
    move-object v7, v8

    goto :goto_18e

    :cond_180
    :goto_180
    const-string v8, ".card-cover"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_18e

    const-string v7, "data-bg-image"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 130
    :cond_18e
    :goto_18e
    move-object v9, v2

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v9, v6}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;

    invoke-direct {v5, v2, v7}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Ljava/lang/String;)V

    move-object v13, v5

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_1a4
    if-eqz v7, :cond_135

    .line 342
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_135

    .line 346
    :cond_1aa
    check-cast v4, Ljava/util/List;

    .line 334
    check-cast v4, Ljava/lang/Iterable;

    .line 347
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 348
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 349
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1bc
    :goto_1bc
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 350
    move-object v6, v5

    check-cast v6, Lcom/lagradost/quicknovel/SearchResponse;

    .line 133
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 351
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1bc

    .line 352
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1bc

    .line 354
    :cond_1d7
    check-cast v3, Ljava/util/List;

    .line 135
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v3}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 248
    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3f

    if-ne v3, v4, :cond_37

    iget-boolean v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->Z$0:Z

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    :try_start_30
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_33} :catch_158

    move/from16 v20, v4

    goto/16 :goto_bb

    :cond_37
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 253
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->novelIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_53

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 254
    :cond_53
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/comments/?comment_type=novel&commentable_id="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&sort=newest&page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&parent_only=true"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 256
    :try_start_80
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    move/from16 v14, p3

    iput-boolean v14, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->Z$0:Z

    iput v4, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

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

    if-ne v2, v1, :cond_b7

    return-object v1

    :cond_b7
    move/from16 v3, p3

    move-object v1, v2

    move-object v2, v0

    :goto_bb
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 257
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-class v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

    invoke-virtual {v4, v1, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

    .line 258
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->getComments()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_d8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 260
    :cond_d8
    check-cast v1, Ljava/lang/Iterable;

    .line 385
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 386
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_eb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_155

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 387
    check-cast v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;

    .line 261
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler()Ljava/lang/Boolean;

    move-result-object v6

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10a

    if-nez v3, :cond_10a

    .line 262
    const-string v6, "Spoiler content hidden"

    goto :goto_112

    .line 264
    :cond_10a
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->getContent()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_112

    const-string v6, ""

    :cond_112
    :goto_112
    move-object v8, v6

    .line 266
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->getCreatedAt()Ljava/lang/String;

    move-result-object v9

    const/4 v6, 0x0

    if-eqz v9, :cond_127

    const-string v10, "T"

    const-string v11, " "

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object v11, v7

    goto :goto_128

    :cond_127
    move-object v11, v6

    .line 268
    :goto_128
    new-instance v15, Lcom/lagradost/quicknovel/UserReview;

    .line 271
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->getAuthor()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    move-result-object v7

    if-eqz v7, :cond_136

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->getUsername()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_138

    :cond_136
    const-string v7, "User"

    :cond_138
    move-object v10, v7

    .line 273
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->getAuthor()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    move-result-object v5

    if-eqz v5, :cond_146

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->getProfileImageUrl()Ljava/lang/String;

    move-result-object v6

    :cond_146
    invoke-static {v7, v6}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x0

    move-object v7, v15

    .line 268
    invoke-direct/range {v7 .. v14}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    .line 387
    invoke-interface {v4, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    .line 388
    :cond_155
    check-cast v4, Ljava/util/List;
    :try_end_157
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_157} :catch_158

    goto :goto_15c

    .line 279
    :catch_158
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_15c
    return-object v4
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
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

    move-object/from16 v3, p1

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;

    if-eqz v2, :cond_1a

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;

    iget v4, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    sub-int/2addr v1, v5

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 138
    iget v4, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    const-string v15, "/"

    const-string v14, "/novel/"

    const/4 v6, 0x1

    const/4 v12, 0x0

    if-eqz v4, :cond_48

    if-ne v4, v6, :cond_40

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    :try_start_35
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_1a8

    move-object/from16 v20, v12

    move-object/from16 v22, v14

    move-object/from16 v23, v15

    goto/16 :goto_105

    :cond_40
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_48
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 139
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/2addr v1, v6

    if-eqz v1, :cond_ad

    const-string v1, "http://"

    const/4 v4, 0x0

    const/4 v7, 0x2

    invoke-static {v3, v1, v4, v7, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_67

    const-string v1, "https://"

    invoke-static {v3, v1, v4, v7, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ad

    .line 140
    :cond_67
    invoke-static {v3, v14, v12, v7, v12}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v15, v12, v7, v12}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    const/16 v20, 0x4

    const/16 v21, 0x0

    const-string v17, "-"

    const-string v18, " "

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 142
    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_94

    const-string v1, "Direct Link"

    :cond_94
    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    sget-object v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, v2

    move-object v2, v4

    move-object/from16 v3, p1

    move v4, v8

    invoke-static/range {v1 .. v7}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v1

    .line 141
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 148
    :cond_ad
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/api/search/?q="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 151
    :try_start_cc
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v20, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v22, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v23, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v24, v5

    move-object v5, v1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v24

    if-ne v1, v2, :cond_104

    return-object v2

    :cond_104
    move-object v2, v0

    .line 138
    :goto_105
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 152
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-class v4, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

    .line 154
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->getNovels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1a3

    check-cast v1, Ljava/lang/Iterable;

    .line 356
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 365
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 364
    check-cast v4, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    .line 155
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->getTitle()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_190

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_149

    goto :goto_190

    .line 156
    :cond_149
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->getSlug()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_190

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_15c

    goto :goto_190

    .line 157
    :cond_15c
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v13, v22

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v14, v23

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v5, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;

    invoke-direct {v5, v4, v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;)V

    move-object v10, v5

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v12

    goto :goto_196

    :cond_190
    :goto_190
    move-object/from16 v13, v22

    move-object/from16 v14, v23

    move-object/from16 v12, v20

    :goto_196
    if-eqz v12, :cond_19b

    .line 364
    invoke-interface {v3, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_19b
    move-object/from16 v22, v13

    move-object/from16 v23, v14

    goto :goto_12a

    .line 368
    :cond_1a0
    check-cast v3, Ljava/util/List;

    goto :goto_1ac

    .line 160
    :cond_1a3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3
    :try_end_1a7
    .catch Ljava/lang/Exception; {:try_start_cc .. :try_end_1a7} :catch_1a8

    goto :goto_1ac

    .line 162
    :catch_1a8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_1ac
    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.Author (com.lagradost.quicknovel.providers.LightNovelWorldProvider$Author)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Author"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;",
        "",
        "username",
        "",
        "profileImageUrl",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getProfileImageUrl",
        "()Ljava/lang/String;",
        "getUsername",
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
.field private final profileImageUrl:Ljava/lang/String;

.field private final username:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 328
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 329
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    .line 330
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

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

    .line 328
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getProfileImageUrl()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "profile_image_url"
    .end annotation

    .line 330
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getUsername()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "username"
    .end annotation

    .line 329
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->username:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->profileImageUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Author(username="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", profileImageUrl="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.Comment (com.lagradost.quicknovel.providers.LightNovelWorldProvider$Comment)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Comment"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ>\u0010\u0015\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00082\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0017\u0010\u0007\u001a\u0004\u0018\u00010\u00088\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0007\u0010\u000f\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
        "",
        "content",
        "",
        "createdAt",
        "author",
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;",
        "isSpoiler",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)V",
        "getAuthor",
        "()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;",
        "getContent",
        "()Ljava/lang/String;",
        "getCreatedAt",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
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
.field private final author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

.field private final content:Ljava/lang/String;

.field private final createdAt:Ljava/lang/String;

.field private final isSpoiler:Ljava/lang/Boolean;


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

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)V
    .registers 5

    .line 321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 322
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    .line 323
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    .line 324
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    .line 325
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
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

    .line 321
    :cond_15
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    return-object v0
.end method

.method public final component4()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;
    .registers 6

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getAuthor()Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "author"
    .end annotation

    .line 324
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    return-object v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content"
    .end annotation

    .line 322
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedAt()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_at"
    .end annotation

    .line 323
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public final isSpoiler()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "is_spoiler"
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->content:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->createdAt:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->author:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Author;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;->isSpoiler:Ljava/lang/Boolean;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Comment(content="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", createdAt="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isSpoiler="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.Novel (com.lagradost.quicknovel.providers.LightNovelWorldProvider$Novel)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Novel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
        "",
        "title",
        "",
        "slug",
        "coverPath",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getCoverPath",
        "()Ljava/lang/String;",
        "getSlug",
        "getTitle",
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
.field private final coverPath:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 311
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 312
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    .line 313
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    .line 314
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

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

    .line 311
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;
    .registers 5

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getCoverPath()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "cover_path"
    .end annotation

    .line 314
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "slug"
    .end annotation

    .line 313
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "title"
    .end annotation

    .line 312
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->coverPath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Novel(title="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverPath="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.PostsResponse (com.lagradost.quicknovel.providers.LightNovelWorldProvider$PostsResponse)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PostsResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;",
        "",
        "comments",
        "",
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
        "(Ljava/util/List;)V",
        "getComments",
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
.field private final comments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
            ">;)V"
        }
    .end annotation

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 318
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 317
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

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
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getComments()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "comments"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Comment;",
            ">;"
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$PostsResponse;->comments:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PostsResponse(comments="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.RelatedResponse (com.lagradost.quicknovel.providers.LightNovelWorldProvider$RelatedResponse)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RelatedResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
        "(Ljava/util/List;)V",
        "getNovels",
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
.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
            ">;)V"
        }
    .end annotation

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 308
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 307
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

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
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getNovels()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "novels"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;",
            ">;"
        }
    .end annotation

    .line 308
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$RelatedResponse;->novels:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RelatedResponse(novels="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.SearchNovel (com.lagradost.quicknovel.providers.LightNovelWorldProvider$SearchNovel)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SearchNovel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
        "",
        "title",
        "",
        "slug",
        "coverPath",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getCoverPath",
        "()Ljava/lang/String;",
        "getSlug",
        "getTitle",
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
.field private final coverPath:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    .line 303
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    .line 304
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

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

    .line 301
    :cond_10
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;
    .registers 5

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getCoverPath()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "cover_path"
    .end annotation

    .line 304
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "slug"
    .end annotation

    .line 303
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "title"
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->coverPath:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SearchNovel(title="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverPath="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.SearchResponseDto (com.lagradost.quicknovel.providers.LightNovelWorldProvider$SearchResponseDto)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;
.super Ljava/lang/Object;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SearchResponseDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
        "(Ljava/util/List;)V",
        "getNovels",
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
.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
            ">;)V"
        }
    .end annotation

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 297
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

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
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getNovels()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "novels"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;",
            ">;"
        }
    .end annotation

    .line 298
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchResponseDto;->novels:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SearchResponseDto(novels="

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

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$getRelated$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getRelated(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0
    }
    l = {
        0xe7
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getRelated(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.C00991 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xa7,
        0xb0,
        0xbf,
        0xd5
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "document",
        "title",
        "chaptersList",
        "chaptersUrl",
        "this",
        "url",
        "document",
        "title",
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
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass4 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$4)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLightNovelWorldProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,333:1\n1855#2:334\n1549#2:335\n1620#2,3:336\n1855#2,2:339\n1856#2:341\n*S KotlinDebug\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4\n*L\n192#1:334\n193#1:335\n193#1:336,3\n208#1:339,2\n192#1:341\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$4"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0
    }
    l = {
        0xd0
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $chaptersList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $chaptersUrl:Ljava/lang/String;

.field final synthetic $maxPage:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(ILjava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Ljava/util/ArrayList<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$maxPage:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersList:Ljava/util/ArrayList;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 10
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

    new-instance v6, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$maxPage:I

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersList:Ljava/util/ArrayList;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;-><init>(ILjava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 191
    iget v2, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->label:I

    const/16 v3, 0xa

    const/4 v4, 0x1

    if-eqz v2, :cond_33

    if-ne v2, v4, :cond_2b

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$2:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v8

    move-object/from16 v8, p1

    goto/16 :goto_b6

    :cond_2b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_33
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 192
    new-instance v5, Lkotlin/ranges/IntRange;

    const/4 v6, 0x2

    iget v7, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$maxPage:I

    invoke-direct {v5, v6, v7}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5, v3}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersUrl:Ljava/lang/String;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->$chaptersList:Ljava/util/ArrayList;

    .line 334
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v14, v2

    move-object v2, v5

    move-object v5, v8

    move-object/from16 v17, v7

    move-object v7, v6

    move-object/from16 v6, v17

    :cond_5c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 193
    check-cast v8, Ljava/lang/Iterable;

    .line 335
    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v8, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    move-object v15, v9

    check-cast v15, Ljava/util/Collection;

    .line 336
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_7a
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9f

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 337
    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 194
    new-instance v9, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4$1$deferreds$1$1;

    const/4 v10, 0x0

    invoke-direct {v9, v7, v8, v6, v10}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4$1$deferreds$1$1;-><init>(Ljava/lang/String;ILcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    move-object v11, v9

    check-cast v11, Lkotlin/jvm/functions/Function2;

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    move-object v8, v14

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v8

    .line 337
    invoke-interface {v15, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    .line 338
    :cond_9f
    check-cast v15, Ljava/util/List;

    .line 208
    check-cast v15, Ljava/util/Collection;

    iput-object v14, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$0:Ljava/lang/Object;

    iput-object v7, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$1:Ljava/lang/Object;

    iput-object v6, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$2:Ljava/lang/Object;

    iput-object v5, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$3:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->L$4:Ljava/lang/Object;

    iput v4, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$4;->label:I

    invoke-static {v15, v0}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_b6

    return-object v1

    :cond_b6
    :goto_b6
    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .line 339
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_c2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/lagradost/quicknovel/ChapterData;

    .line 208
    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c2

    .line 210
    :cond_d2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass5 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$5)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nLightNovelWorldProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,333:1\n1549#2:334\n1620#2,2:335\n1622#2:338\n1#3:337\n*S KotlinDebug\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5\n*L\n220#1:334\n220#1:335,2\n220#1:338\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider$load$5"
    f = "LightNovelWorldProvider.kt"
    i = {}
    l = {
        0xe0
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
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

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 213
    iget v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    if-ne v1, v2, :cond_14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/StreamResponse;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_153

    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 214
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v3, "p.novel-author > a"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3f

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_40

    :cond_3f
    move-object v1, v3

    :goto_40
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 215
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    .line 216
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v5, "meta[property=og:image]"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_59

    const-string v5, "content"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6b

    .line 217
    :cond_59
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v5, "img.novel-cover"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_6a

    const-string v5, "src"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_6b

    :cond_6a
    move-object v4, v3

    .line 215
    :cond_6b
    :goto_6b
    invoke-static {v1, v4}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 219
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v4, "div.summary-content"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_8d

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8d

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8e

    :cond_8d
    move-object v1, v3

    :goto_8e
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 220
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v4, "div.genre-tags > span.genre-tag"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v4, "select(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 334
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 335
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 336
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 221
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    const-string v6, "text(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "toLowerCase(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_118

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    int-to-char v7, v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type java.lang.String"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "toUpperCase(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "substring(...)"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 336
    :cond_118
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    .line 338
    :cond_11c
    check-cast v4, Ljava/util/List;

    .line 220
    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 223
    move-object v1, p1

    check-cast v1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->$document:Lorg/jsoup/nodes/Document;

    const-string v5, "span.status-badge"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_13e

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_13e

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_13e
    invoke-static {v1, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 224
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$load$5;->label:I

    invoke-virtual {v1, v3}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getRelated(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_151

    return-object v0

    :cond_151
    move-object v0, p1

    move-object p1, v1

    :goto_153
    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 225
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.C01001 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {}
    l = {
        0x11c
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadHtml$2)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lorg/jsoup/nodes/Element;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lorg/jsoup/nodes/Element;",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lorg/jsoup/nodes/Element;)Ljava/lang/CharSequence;
    .registers 3

    .line 291
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->outerHtml()Ljava/lang/String;

    move-result-object p1

    const-string v0, "outerHtml(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 291
    check-cast p1, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadHtml$2;->invoke(Lorg/jsoup/nodes/Element;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.C01011 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x7b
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.C01021 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x100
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.C01031 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelWorldProvider"
    f = "LightNovelWorldProvider.kt"
    i = {
        0x0
    }
    l = {
        0x97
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$3)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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


# static fields
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 142
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$3;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 143
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider$getRelated$2$1 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$getRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getRelated(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $element:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;->$element:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 236
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 240
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$getRelated$2$1;->$element:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$Novel;->getCoverPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadMainPage$novels$1$1 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$loadMainPage$novels$1$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;->$cover:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 130
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$loadMainPage$novels$1$1;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider$mapper$2 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;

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

    .line 25
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 26
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 24
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$4$1 (com.lagradost.quicknovel.providers.LightNovelWorldProvider$search$4$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLightNovelWorldProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LightNovelWorldProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,333:1\n1#2:334\n*E\n"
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;->$novel:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 157
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 8

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;->$novel:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$SearchNovel;->getCoverPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider$search$4$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const-string v5, "http"

    invoke-static {v0, v5, v3, v4, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_30

    :cond_1b
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LightNovelWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_30
    move-object v1, v0

    :cond_31
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
