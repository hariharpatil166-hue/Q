###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider (com.lagradost.quicknovel.providers.NovelArchiveProvider)
.class public final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;,
        Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNovelArchiveProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelArchiveProvider.kt\ncom/lagradost/quicknovel/providers/NovelArchiveProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,227:1\n1549#2:228\n1620#2,3:229\n1549#2:232\n1620#2,3:233\n766#2:236\n857#2,2:237\n1655#2,8:239\n1603#2,9:249\n1855#2:258\n1856#2:260\n1612#2:261\n1603#2,9:264\n1855#2:273\n1856#2:275\n1612#2:276\n1559#2:279\n1590#2,4:280\n1549#2:286\n1620#2,3:287\n766#2:290\n857#2,2:291\n50#3:247\n43#3:248\n50#3:262\n43#3:263\n50#3:277\n43#3:278\n50#3:284\n43#3:285\n1#4:259\n1#4:274\n*S KotlinDebug\n*F\n+ 1 NovelArchiveProvider.kt\ncom/lagradost/quicknovel/providers/NovelArchiveProvider\n*L\n32#1:228\n32#1:229,3\n63#1:232\n63#1:233,3\n64#1:236\n64#1:237,2\n65#1:239,8\n76#1:249,9\n76#1:258\n76#1:260\n76#1:261\n119#1:264,9\n119#1:273\n119#1:275\n119#1:276\n141#1:279\n141#1:280,4\n176#1:286\n176#1:287,3\n177#1:290\n177#1:291,2\n74#1:247\n74#1:248\n117#1:262\n117#1:263\n135#1:277\n135#1:278\n172#1:284\n172#1:285\n76#1:259\n119#1:274\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001:\u000789:;<=>B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010&\u001a\u0004\u0018\u00010\u00052\u0008\u0010\'\u001a\u0004\u0018\u00010\u0005H\u0002J\u0018\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u00162\u0008\u0010)\u001a\u0004\u0018\u00010\u0005H\u0002J\u0018\u0010*\u001a\u0004\u0018\u00010+2\u0006\u0010\'\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010,J\u0018\u0010-\u001a\u0004\u0018\u00010\u00052\u0006\u0010\'\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010,J4\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020\r2\u0008\u00101\u001a\u0004\u0018\u00010\u00052\u0008\u00102\u001a\u0004\u0018\u00010\u00052\u0008\u00103\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u00104J\u001c\u00105\u001a\u0008\u0012\u0004\u0012\u0002060\u00162\u0006\u00107\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010,R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0018\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0011\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000bR\u0014\u0010\u0013\u001a\u00020\rX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0016\u0010\u001d\u001a\n \u001f*\u0004\u0018\u00010\u001e0\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010 \u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u001cR&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0019R&\u0010$\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u0019\u00a8\u0006?"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "GENRE_DENYLIST",
        "",
        "",
        "baseHeaders",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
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
        "name",
        "getName",
        "orderBys",
        "getOrderBys",
        "tags",
        "getTags",
        "absoluteCover",
        "url",
        "cleanGenres",
        "genres",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "ChapterContentDto",
        "ChapterContentResponse",
        "NovelDetailDto",
        "NovelDetailResponse",
        "NovelDto",
        "NovelListResponse",
        "Pagination",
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
.field private final GENRE_DENYLIST:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field private final mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

.field private final name:Ljava/lang/String;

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
    .registers 14

    .line 10
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 11
    const-string v0, "Novel Archive"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->name:Ljava/lang/String;

    .line 12
    const-string v0, "https://novelarchive.cc"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->hasMainPage:Z

    .line 14
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->novelarchiveicon:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->iconId:I

    .line 16
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->iconFullScreen:Z

    const/4 v1, 0x3

    .line 19
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 20
    const-string v3, "Accept"

    const-string v5, "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 21
    const-string v3, "Accept-Language"

    const-string v5, "en-US,en;q=0.9"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 18
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->baseHeaders:Ljava/util/Map;

    .line 24
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    .line 25
    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v2, v3, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 27
    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    const/16 v7, 0x1d

    .line 28
    new-array v7, v7, [Ljava/lang/String;

    const-string v8, "Action"

    aput-object v8, v7, v4

    const-string v8, "Adventure"

    aput-object v8, v7, v0

    const-string v8, "Comedy"

    aput-object v8, v7, v5

    const-string v8, "Drama"

    aput-object v8, v7, v1

    const-string v8, "Ecchi"

    const/4 v9, 0x4

    aput-object v8, v7, v9

    const-string v8, "Fantasy"

    const/4 v10, 0x5

    aput-object v8, v7, v10

    const/4 v8, 0x6

    const-string v11, "Gender Bender"

    aput-object v11, v7, v8

    const/4 v8, 0x7

    .line 29
    const-string v11, "Harem"

    aput-object v11, v7, v8

    const/16 v8, 0x8

    const-string v11, "Historical"

    aput-object v11, v7, v8

    const/16 v8, 0x9

    const-string v11, "Horror"

    aput-object v11, v7, v8

    const-string v8, "Josei"

    const/16 v11, 0xa

    aput-object v8, v7, v11

    const/16 v8, 0xb

    const-string v12, "Martial Arts"

    aput-object v12, v7, v8

    const/16 v8, 0xc

    const-string v12, "Mature"

    aput-object v12, v7, v8

    const/16 v8, 0xd

    const-string v12, "Mecha"

    aput-object v12, v7, v8

    const/16 v8, 0xe

    .line 30
    const-string v12, "Mystery"

    aput-object v12, v7, v8

    const/16 v8, 0xf

    const-string v12, "Psychological"

    aput-object v12, v7, v8

    const/16 v8, 0x10

    const-string v12, "Romance"

    aput-object v12, v7, v8

    const/16 v8, 0x11

    const-string v12, "School Life"

    aput-object v12, v7, v8

    const/16 v8, 0x12

    const-string v12, "Sci-fi"

    aput-object v12, v7, v8

    const/16 v8, 0x13

    const-string v12, "Seinen"

    aput-object v12, v7, v8

    const/16 v8, 0x14

    const-string v12, "Shoujo"

    aput-object v12, v7, v8

    const/16 v8, 0x15

    .line 31
    const-string v12, "Shounen"

    aput-object v12, v7, v8

    const/16 v8, 0x16

    const-string v12, "Slice of Life"

    aput-object v12, v7, v8

    const/16 v8, 0x17

    const-string v12, "Sports"

    aput-object v12, v7, v8

    const/16 v8, 0x18

    const-string v12, "Supernatural"

    aput-object v12, v7, v8

    const/16 v8, 0x19

    const-string v12, "Tragedy"

    aput-object v12, v7, v8

    const/16 v8, 0x1a

    const-string v12, "Video Games"

    aput-object v12, v7, v8

    const/16 v8, 0x1b

    const-string v12, "Xianxia"

    aput-object v12, v7, v8

    const/16 v8, 0x1c

    const-string v12, "Xuanhuan"

    aput-object v12, v7, v8

    .line 27
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 228
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v7, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v8, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .line 229
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_112
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_126

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 230
    check-cast v11, Ljava/lang/String;

    .line 32
    invoke-static {v11, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    .line 230
    invoke-interface {v8, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_112

    .line 231
    :cond_126
    check-cast v8, Ljava/util/List;

    .line 228
    check-cast v8, Ljava/lang/Iterable;

    .line 27
    invoke-static {v6, v8}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->tags:Ljava/util/List;

    .line 35
    new-array v6, v9, [Lkotlin/Pair;

    const-string v7, "Recent"

    const-string v8, "recent"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v4

    .line 36
    const-string v7, "Popular"

    const-string v8, "popular"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v0

    .line 37
    const-string v7, "Rating"

    const-string v8, "rating"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v5

    .line 38
    const-string v7, "Views"

    const-string v8, "views"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v1

    .line 34
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->orderBys:Ljava/util/List;

    .line 42
    new-array v6, v1, [Lkotlin/Pair;

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v6, v4

    .line 43
    const-string v2, "Ongoing"

    const-string v3, "ongoing"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v6, v0

    .line 44
    const-string v2, "Completed"

    const-string v3, "completed"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v6, v5

    .line 41
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mainCategories:Ljava/util/List;

    .line 48
    new-array v2, v10, [Ljava/lang/String;

    const-string v3, "browse"

    aput-object v3, v2, v4

    .line 49
    const-string v3, "latest novels"

    aput-object v3, v2, v0

    .line 50
    const-string v0, "completed novels"

    aput-object v0, v2, v5

    .line 51
    const-string v0, "ongoing novels"

    aput-object v0, v2, v1

    .line 52
    const-string v0, "all novels"

    aput-object v0, v2, v9

    .line 47
    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->GENRE_DENYLIST:Ljava/util/Set;

    return-void
.end method

.method private final absoluteCover(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 56
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2e

    :cond_d
    const/4 v0, 0x0

    const/4 v2, 0x2

    .line 57
    const-string v3, "http"

    invoke-static {p1, v3, v0, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_2f

    .line 58
    :cond_18
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2f

    :cond_2e
    :goto_2e
    move-object p1, v1

    :goto_2f
    return-object p1
.end method

.method public static final synthetic access$absoluteCover(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 10
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->absoluteCover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$cleanGenres(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 10
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->cleanGenres(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final cleanGenres(Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_b5

    .line 61
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    .line 62
    new-array v1, p1, [Ljava/lang/String;

    const/4 p1, 0x0

    const-string v2, ","

    aput-object v2, v1, p1

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_b5

    check-cast p1, Ljava/lang/Iterable;

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 233
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 234
    check-cast v1, Ljava/lang/String;

    .line 63
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 234
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    .line 235
    :cond_44
    check-cast v0, Ljava/util/List;

    .line 63
    check-cast v0, Ljava/lang/Iterable;

    .line 236
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/Collection;

    .line 237
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_53
    :goto_53
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "toLowerCase(...)"

    if-eqz v1, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 64
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_53

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->GENRE_DENYLIST:Ljava/util/Set;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_53

    .line 237
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_53

    .line 238
    :cond_80
    check-cast p1, Ljava/util/List;

    .line 64
    check-cast p1, Ljava/lang/Iterable;

    .line 239
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 240
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 241
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_92
    :goto_92
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 242
    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 65
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    .line 244
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_92

    .line 246
    :cond_b2
    check-cast v1, Ljava/util/List;

    goto :goto_b6

    :cond_b5
    const/4 v1, 0x0

    :goto_b6
    if-nez v1, :cond_bc

    .line 66
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    :cond_bc
    return-object v1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 13
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 14
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->iconId:I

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

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->name:Ljava/lang/String;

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

    .line 34
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->orderBys:Ljava/util/List;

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

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->tags:Ljava/util/List;

    return-object v0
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 130
    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    const-string v13, "/novel/"

    const/4 v14, 0x2

    const/4 v12, 0x1

    const/4 v11, 0x0

    if-eqz v4, :cond_50

    if-eq v4, v12, :cond_3f

    if-ne v4, v14, :cond_37

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_19f

    :cond_37
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v13

    move-object v13, v15

    goto :goto_b4

    :cond_50
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 131
    invoke-static {v1, v13, v11, v14, v11}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "?"

    invoke-static {v2, v4, v11, v14, v11}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/api/novels/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 133
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$1:Ljava/lang/Object;

    iput v12, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    move v11, v2

    const/4 v2, 0x0

    move-object v12, v2

    const-wide/16 v16, 0x0

    move-object v2, v13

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

    move-result-object v4

    move-object/from16 v13, v22

    if-ne v4, v13, :cond_b2

    return-object v13

    :cond_b2
    move-object v6, v1

    move-object v1, v0

    .line 130
    :goto_b4
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 135
    iget-object v5, v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v7, "mapper"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    .line 278
    new-instance v7, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$$inlined$readValue$1;

    invoke-direct {v7}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$$inlined$readValue$1;-><init>()V

    check-cast v7, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 277
    invoke-virtual {v5, v4, v7}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v4

    .line 135
    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;

    .line 136
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->getNovel()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    move-result-object v4

    if-nez v4, :cond_d6

    const/4 v5, 0x0

    return-object v5

    :cond_d6
    const/4 v5, 0x0

    .line 138
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getTitle()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_de

    return-object v5

    .line 139
    :cond_de
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getId()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e5

    return-object v5

    .line 141
    :cond_e5
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getChapterNames()Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_14f

    check-cast v9, Ljava/lang/Iterable;

    .line 279
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v9, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .line 281
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v11, 0x0

    :goto_ff
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_14b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v14, v11, 0x1

    if-gez v11, :cond_110

    .line 282
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_110
    move-object/from16 v16, v12

    check-cast v16, Ljava/lang/String;

    .line 143
    move-object v15, v1

    check-cast v15, Lcom/lagradost/quicknovel/MainAPI;

    .line 145
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/chapters/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0xc

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 143
    invoke-static/range {v15 .. v21}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v11

    .line 282
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v11, v14

    goto :goto_ff

    .line 283
    :cond_14b
    check-cast v10, Ljava/util/List;

    move-object v2, v10

    goto :goto_153

    .line 147
    :cond_14f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 150
    :goto_153
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getReleaseStatus()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_169

    check-cast v8, Ljava/lang/CharSequence;

    const-string v9, "complete"

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v10, 0x1

    invoke-static {v8, v9, v10}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-ne v8, v10, :cond_16a

    sget-object v8, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_17d

    :cond_169
    const/4 v10, 0x1

    .line 151
    :cond_16a
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getOngoing()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_17b

    const-string v9, "ongoing"

    invoke-static {v8, v9, v10}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-ne v8, v10, :cond_17b

    sget-object v8, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_17d

    .line 152
    :cond_17b
    sget-object v8, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 155
    :goto_17d
    move-object v9, v1

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v10, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;

    invoke-direct {v10, v1, v4, v8, v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v1, v10

    check-cast v1, Lkotlin/jvm/functions/Function2;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v4, 0x2

    iput v4, v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v4, v9

    move-object v5, v7

    move-object v7, v2

    move-object v9, v1

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_19f

    return-object v13

    :cond_19f
    :goto_19f
    return-object v2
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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 164
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    const/4 v14, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v3, :cond_41

    if-ne v3, v12, :cond_39

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v13

    move/from16 v21, v14

    goto/16 :goto_d5

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 165
    const-string v1, "/novel/"

    const/4 v3, 0x2

    move-object/from16 v4, p1

    invoke-static {v4, v1, v13, v3, v13}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    new-array v5, v12, [Ljava/lang/String;

    const-string v1, "/chapters/"

    aput-object v1, v5, v14

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 166
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, v3, :cond_65

    return-object v13

    .line 167
    :cond_65
    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 168
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v6, "?"

    invoke-static {v4, v6, v13, v3, v13}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 170
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/api/novels/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 171
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move v1, v12

    move-object/from16 v20, v13

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move/from16 v21, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object v1, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_d3

    return-object v1

    :cond_d3
    move-object v1, v2

    move-object v2, v0

    .line 164
    :goto_d5
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 172
    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v3, "mapper"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 285
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$$inlined$readValue$1;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$$inlined$readValue$1;-><init>()V

    check-cast v3, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 284
    invoke-virtual {v2, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 172
    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;

    .line 173
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->getChapter()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    move-result-object v1

    if-eqz v1, :cond_17f

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->getContent()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_fd

    goto/16 :goto_17f

    .line 175
    :cond_fd
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/String;

    const-string v1, "\n"

    aput-object v1, v3, v21

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 286
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 287
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_122
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 288
    check-cast v3, Ljava/lang/String;

    .line 176
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 288
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_122

    .line 289
    :cond_13c
    check-cast v2, Ljava/util/List;

    .line 286
    check-cast v2, Ljava/lang/Iterable;

    .line 290
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 291
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14b
    :goto_14b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_164

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 177
    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_14b

    .line 291
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_14b

    .line 292
    :cond_164
    check-cast v1, Ljava/util/List;

    .line 290
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 178
    const-string v1, ""

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    sget-object v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;

    move-object v8, v1

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_17f
    :goto_17f
    return-object v20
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

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 90
    iget v6, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    const/4 v9, 0x1

    const/16 v23, 0x0

    if-eqz v6, :cond_47

    if-ne v6, v9, :cond_3f

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_155

    :cond_3f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_47
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 96
    const-string v4, "All"

    const v6, 0x10181

    const-string v7, "null"

    const-string v8, "none"

    const-string v10, ""

    const v11, 0x33c587

    const v12, 0x33af38

    if-eqz v1, :cond_86

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    move-result v13

    if-eqz v13, :cond_7f

    if-eq v13, v6, :cond_78

    if-eq v13, v12, :cond_71

    if-eq v13, v11, :cond_6a

    goto :goto_88

    :cond_6a
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_86

    goto :goto_88

    :cond_71
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_88

    goto :goto_86

    :cond_78
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_86

    goto :goto_88

    :cond_7f
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_86

    goto :goto_88

    :cond_86
    :goto_86
    move-object/from16 v1, v23

    :cond_88
    :goto_88
    if-eqz v2, :cond_aa

    .line 97
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->hashCode()I

    move-result v13

    if-eqz v13, :cond_a3

    if-eq v13, v12, :cond_9c

    if-eq v13, v11, :cond_95

    goto :goto_ac

    :cond_95
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_aa

    goto :goto_ac

    :cond_9c
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_ac

    goto :goto_aa

    :cond_a3
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_aa

    goto :goto_ac

    :cond_aa
    :goto_aa
    const-string v2, "recent"

    :cond_ac
    :goto_ac
    if-eqz v3, :cond_d7

    .line 98
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->hashCode()I

    move-result v13

    if-eqz v13, :cond_d0

    if-eq v13, v6, :cond_c9

    if-eq v13, v12, :cond_c2

    if-eq v13, v11, :cond_bb

    goto :goto_d9

    :cond_bb
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d7

    goto :goto_d9

    :cond_c2
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d9

    goto :goto_d7

    :cond_c9
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d7

    goto :goto_d9

    :cond_d0
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d7

    goto :goto_d9

    :cond_d7
    :goto_d7
    move-object/from16 v3, v23

    .line 100
    :cond_d9
    :goto_d9
    sget-object v4, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/api/novels"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lokhttp3/HttpUrl$Companion;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v4

    if-eqz v4, :cond_1dd

    invoke-virtual {v4}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v4

    if-eqz v4, :cond_1dd

    .line 103
    const-string v6, "page"

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 104
    const-string v6, "per_page"

    const-string v7, "24"

    invoke-virtual {v4, v6, v7}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 105
    const-string v6, "sort"

    invoke-virtual {v4, v6, v2}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    if-eqz v1, :cond_11a

    .line 108
    const-string v2, "status"

    invoke-virtual {v4, v2, v1}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    :cond_11a
    if-eqz v3, :cond_121

    .line 111
    const-string v1, "genres_include"

    invoke-virtual {v4, v1, v3}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 114
    :cond_121
    invoke-virtual {v4}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 115
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v9, v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v2, 0x0

    move-object v4, v15

    move-wide v15, v2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xffc

    const/16 v22, 0x0

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_153

    return-object v4

    :cond_153
    move-object v4, v2

    move-object v2, v0

    .line 90
    :goto_155
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 117
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v5, "mapper"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    .line 263
    new-instance v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$$inlined$readValue$1;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$$inlined$readValue$1;-><init>()V

    check-cast v5, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 262
    invoke-virtual {v3, v4, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v3

    .line 117
    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

    .line 118
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->getNovels()Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_179

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 119
    :cond_179
    check-cast v3, Ljava/lang/Iterable;

    .line 264
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 273
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_186
    :goto_186
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 272
    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    .line 120
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_19b

    :goto_198
    move-object/from16 v5, v23

    goto :goto_1cf

    .line 121
    :cond_19b
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getId()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1a2

    goto :goto_198

    .line 122
    :cond_1a2
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/novel/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 123
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v9, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;

    invoke-direct {v9, v2, v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;)V

    move-object v10, v9

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_1cf
    if-eqz v5, :cond_186

    .line 272
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_186

    .line 276
    :cond_1d5
    check-cast v4, Ljava/util/List;

    .line 127
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2

    .line 101
    :cond_1dd
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Invalid URL"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 68
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    const/4 v6, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v6, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_98

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 69
    const-string v1, "UTF-8"

    move-object/from16 v3, p1

    invoke-static {v3, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "encode(...)"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v11, 0x4

    const/4 v12, 0x0

    const-string v8, "+"

    const-string v9, "%20"

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/api/novels?page=1&per_page=24&sort=recent&search="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 72
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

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

    if-ne v1, v2, :cond_97

    return-object v2

    :cond_97
    move-object v2, v0

    .line 68
    :goto_98
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 74
    :try_start_9a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v4, "mapper"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 248
    new-instance v4, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 247
    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 74
    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

    .line 75
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->getNovels()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_bc

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 76
    :cond_bc
    check-cast v1, Ljava/lang/Iterable;

    .line 249
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 258
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c9
    :goto_c9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_117

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 257
    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    .line 77
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v6

    const/4 v5, 0x0

    if-nez v6, :cond_dd

    goto :goto_111

    .line 78
    :cond_dd
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getId()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_e4

    goto :goto_111

    .line 79
    :cond_e4
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/novel/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 81
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v8, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;

    invoke-direct {v8, v2, v4}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_111
    if-eqz v5, :cond_c9

    .line 257
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c9

    .line 261
    :cond_117
    check-cast v3, Ljava/util/List;
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_9a .. :try_end_119} :catch_11a

    return-object v3

    .line 86
    :catch_11a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.ChapterContentDto (com.lagradost.quicknovel.providers.NovelArchiveProvider$ChapterContentDto)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterContentDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;",
        "",
        "content",
        "",
        "(Ljava/lang/String;)V",
        "getContent",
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
.field private final content:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2

    .line 224
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->content:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChapterContentDto(content="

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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.ChapterContentResponse (com.lagradost.quicknovel.providers.NovelArchiveProvider$ChapterContentResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterContentResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;",
        "",
        "chapter",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;",
        "(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)V",
        "getChapter",
        "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;",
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
.field private final chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)V
    .registers 2

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 220
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->copy(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getChapter()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;->chapter:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentDto;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChapterContentResponse(chapter="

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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.NovelDetailDto (com.lagradost.quicknovel.providers.NovelArchiveProvider$NovelDetailDto)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelDetailDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008&\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0097\u0001\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\u0010\u0008\u0001\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\n\u0008\u0001\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\n\u0008\u0001\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u0012\n\u0008\u0001\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0013J\u000b\u0010\'\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010(\u001a\u0004\u0018\u00010\u000eH\u00c6\u0003\u00a2\u0006\u0002\u0010\u001eJ\u0010\u0010)\u001a\u0004\u0018\u00010\u0010H\u00c6\u0003\u00a2\u0006\u0002\u0010!J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010-\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010.\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010/\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00100\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0011\u00101\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nH\u00c6\u0003J\u000b\u00102\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u00b0\u0001\u00104\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0003\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\n\u0008\u0003\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\n\u0008\u0003\u0010\u000f\u001a\u0004\u0018\u00010\u00102\n\u0008\u0003\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u00105J\u0013\u00106\u001a\u0002072\u0008\u00108\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00109\u001a\u00020\u0010H\u00d6\u0001J\t\u0010:\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0015R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0015R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0015R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0015R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0015R\u0015\u0010\r\u001a\u0004\u0018\u00010\u000e\u00a2\u0006\n\n\u0002\u0010\u001f\u001a\u0004\u0008\u001d\u0010\u001eR\u0015\u0010\u000f\u001a\u0004\u0018\u00010\u0010\u00a2\u0006\n\n\u0002\u0010\"\u001a\u0004\u0008 \u0010!R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0015R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u0015R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u0015R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\u0015\u00a8\u0006;"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;",
        "",
        "id",
        "",
        "title",
        "author",
        "genres",
        "coverUrl",
        "description",
        "chapterNames",
        "",
        "totalChapters",
        "views",
        "rating",
        "",
        "ratingCount",
        "",
        "releaseStatus",
        "ongoing",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getChapterNames",
        "()Ljava/util/List;",
        "getCoverUrl",
        "getDescription",
        "getGenres",
        "getId",
        "getOngoing",
        "getRating",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getRatingCount",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getReleaseStatus",
        "getTitle",
        "getTotalChapters",
        "getViews",
        "component1",
        "component10",
        "component11",
        "component12",
        "component13",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;",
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
.field private final author:Ljava/lang/String;

.field private final chapterNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final coverUrl:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final genres:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final ongoing:Ljava/lang/String;

.field private final rating:Ljava/lang/Double;

.field private final ratingCount:Ljava/lang/Integer;

.field private final releaseStatus:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final totalChapters:Ljava/lang/String;

.field private final views:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_url"
        .end annotation
    .end param
    .param p7    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_names"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total_chapters"
        .end annotation
    .end param
    .param p11    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "rating_count"
        .end annotation
    .end param
    .param p12    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "release_status"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    .line 205
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    .line 206
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    .line 207
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    .line 208
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    .line 209
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    .line 210
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    .line 211
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    .line 212
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    .line 213
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    .line 214
    iput-object p11, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    .line 215
    iput-object p12, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    .line 216
    iput-object p13, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;
    .registers 30

    move-object v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    goto :goto_14

    :cond_12
    move-object/from16 v3, p2

    :goto_14
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1b

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    goto :goto_1d

    :cond_1b
    move-object/from16 v4, p3

    :goto_1d
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_24

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    goto :goto_26

    :cond_24
    move-object/from16 v5, p4

    :goto_26
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2d

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    goto :goto_2f

    :cond_2d
    move-object/from16 v6, p5

    :goto_2f
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_36

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    goto :goto_38

    :cond_36
    move-object/from16 v7, p6

    :goto_38
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_48

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    goto :goto_4a

    :cond_48
    move-object/from16 v9, p8

    :goto_4a
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_51

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    goto :goto_53

    :cond_51
    move-object/from16 v10, p9

    :goto_53
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_5a

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    goto :goto_5c

    :cond_5a
    move-object/from16 v11, p10

    :goto_5c
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_63

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    goto :goto_65

    :cond_63
    move-object/from16 v12, p11

    :goto_65
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_6c

    iget-object v13, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    goto :goto_6e

    :cond_6c
    move-object/from16 v13, p12

    :goto_6e
    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_75

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    goto :goto_77

    :cond_75
    move-object/from16 v1, p13

    :goto_77
    move-object p1, v2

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

    move-object/from16 p13, v1

    invoke-virtual/range {p0 .. p13}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    return-object v0
.end method

.method public final component11()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component12()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final component13()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;
    .registers 29
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_url"
        .end annotation
    .end param
    .param p7    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_names"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total_chapters"
        .end annotation
    .end param
    .param p11    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "rating_count"
        .end annotation
    .end param
    .param p12    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "release_status"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;"
        }
    .end annotation

    new-instance v14, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    move-object v0, v14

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

    invoke-direct/range {v0 .. v13}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-object v14
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a

    return v2

    :cond_7a
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    return v2

    :cond_85
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_90

    return v2

    :cond_90
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9b

    return v2

    :cond_9b
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getChapterNames()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    return-object v0
.end method

.method public final getCoverUrl()Ljava/lang/String;
    .registers 2

    .line 208
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenres()Ljava/lang/String;
    .registers 2

    .line 207
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .registers 2

    .line 204
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getOngoing()Ljava/lang/String;
    .registers 2

    .line 216
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    return-object v0
.end method

.method public final getRating()Ljava/lang/Double;
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    return-object v0
.end method

.method public final getRatingCount()Ljava/lang/Integer;
    .registers 2

    .line 214
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getReleaseStatus()Ljava/lang/String;
    .registers 2

    .line 215
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 205
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotalChapters()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    return-object v0
.end method

.method public final getViews()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    if-nez v2, :cond_6e

    move v2, v1

    goto :goto_72

    :cond_6e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_72
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    if-nez v2, :cond_7b

    move v2, v1

    goto :goto_7f

    :cond_7b
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_7f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    if-nez v2, :cond_88

    move v2, v1

    goto :goto_8c

    :cond_88
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_8c
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    if-nez v2, :cond_95

    move v2, v1

    goto :goto_99

    :cond_95
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_99
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    if-nez v2, :cond_a1

    goto :goto_a5

    :cond_a1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_a5
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 16

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->author:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->genres:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->coverUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->description:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->chapterNames:Ljava/util/List;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->totalChapters:Ljava/lang/String;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->views:Ljava/lang/String;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->rating:Ljava/lang/Double;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ratingCount:Ljava/lang/Integer;

    iget-object v11, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->releaseStatus:Ljava/lang/String;

    iget-object v12, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->ongoing:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "NovelDetailDto(id="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", title="

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapterNames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", totalChapters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", views="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ratingCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", releaseStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ongoing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.NovelDetailResponse (com.lagradost.quicknovel.providers.NovelArchiveProvider$NovelDetailResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelDetailResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;",
        "",
        "novel",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;",
        "(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)V",
        "getNovel",
        "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;",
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
.field private final novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)V
    .registers 2

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->copy(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getNovel()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;
    .registers 2

    .line 200
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;->novel:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NovelDetailResponse(novel="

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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.NovelDto (com.lagradost.quicknovel.providers.NovelArchiveProvider$NovelDto)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001BC\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JQ\u0010\u0017\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000b\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
        "",
        "id",
        "",
        "title",
        "author",
        "genres",
        "coverUrl",
        "description",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getCoverUrl",
        "getDescription",
        "getGenres",
        "getId",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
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

.field private final coverUrl:Ljava/lang/String;

.field private final description:Ljava/lang/String;

.field private final genres:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_url"
        .end annotation
    .end param

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    .line 192
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    .line 193
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    .line 194
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    .line 195
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    .line 196
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    :cond_c
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    :cond_21
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_28

    iget-object p6, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    :cond_28
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;
    .registers 15
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_url"
        .end annotation
    .end param

    new-instance v7, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    move-object v0, v7

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4e

    return v2

    :cond_4e
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getCoverUrl()Ljava/lang/String;
    .registers 2

    .line 195
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 196
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenres()Ljava/lang/String;
    .registers 2

    .line 194
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .registers 2

    .line 191
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 192
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    if-nez v2, :cond_46

    goto :goto_4a

    :cond_46
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_4a
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->genres:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->coverUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->description:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "NovelDto(id="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", title="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", description="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.NovelListResponse (com.lagradost.quicknovel.providers.NovelArchiveProvider$NovelListResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelListResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0011\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\'\u0010\u000e\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
        "pagination",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
        "(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)V",
        "getNovels",
        "()Ljava/util/List;",
        "getPagination",
        "()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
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
.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
            ">;"
        }
    .end annotation
.end field

.field private final pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
            ")V"
        }
    .end annotation

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    .line 183
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->copy(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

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
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
            ")",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getNovels()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;",
            ">;"
        }
    .end annotation

    .line 182
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final getPagination()Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
    .registers 2

    .line 183
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    if-nez v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hashCode()I

    move-result v1

    :goto_16
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->novels:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;->pagination:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NovelListResponse(novels="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", pagination="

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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.Pagination (com.lagradost.quicknovel.providers.NovelArchiveProvider$Pagination)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
.super Ljava/lang/Object;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pagination"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\n\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0006J\u001a\u0010\t\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\nJ\u0013\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0007\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
        "",
        "hasNext",
        "",
        "(Ljava/lang/Boolean;)V",
        "getHasNext",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "copy",
        "(Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;",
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
.field private final hasNext:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Boolean;)V
    .registers 2
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "has_next"
        .end annotation
    .end param

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->copy(Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;
    .registers 3
    .param p1    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "has_next"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;-><init>(Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getHasNext()Ljava/lang/Boolean;
    .registers 2

    .line 187
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$Pagination;->hasNext:Ljava/lang/Boolean;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pagination(hasNext="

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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelArchiveProvider"
    f = "NovelArchiveProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x85,
        0x9b
    }
    m = "load"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.NovelArchiveProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NovelArchiveProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelArchiveProvider$load$2"
    f = "NovelArchiveProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

.field final synthetic $status:Lcom/lagradost/quicknovel/ReleaseStatus;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 155
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->label:I

    if-nez v0, :cond_54

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 156
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getCoverUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->access$absoluteCover(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getDescription()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$dto:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailDto;->getGenres()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->access$cleanGenres(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 160
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 161
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 155
    :cond_54
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.C01281 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelArchiveProvider"
    f = "NovelArchiveProvider.kt"
    i = {
        0x0
    }
    l = {
        0xab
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.AnonymousClass4 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$4)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelArchiveProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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


# static fields
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;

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

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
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

    .line 178
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$4;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.C01291 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelArchiveProvider"
    f = "NovelArchiveProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x73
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider.C01301 (com.lagradost.quicknovel.providers.NovelArchiveProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelArchiveProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelArchiveProvider"
    f = "NovelArchiveProvider.kt"
    i = {
        0x0
    }
    l = {
        0x48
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$load$$inlined$readValue$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$load$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$load$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDetailResponse;",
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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$$inlined$readValue$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadHtml$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadHtml$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$ChapterContentResponse;",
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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$$inlined$readValue$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;",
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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelArchiveProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 123
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getCoverUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->access$absoluteCover(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$search$$inlined$readValue$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$search$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelListResponse;",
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

###### Class com.lagradost.quicknovel.providers.NovelArchiveProvider$search$2$1 (com.lagradost.quicknovel.providers.NovelArchiveProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelArchiveProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 81
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider$NovelDto;->getCoverUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;->access$absoluteCover(Lcom/lagradost/quicknovel/providers/NovelArchiveProvider;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
