###### Class com.lagradost.quicknovel.providers.WoopReadProvider (com.lagradost.quicknovel.providers.WoopReadProvider)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;,
        Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;,
        Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWoopReadProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WoopReadProvider.kt\ncom/lagradost/quicknovel/providers/WoopReadProvider\n+ 2 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,230:1\n50#2:231\n43#2:232\n50#2:246\n43#2:247\n50#2:261\n43#2:262\n50#2:279\n43#2:280\n1603#3,9:233\n1855#3:242\n1856#3:244\n1612#3:245\n1603#3,9:248\n1855#3:257\n1856#3:259\n1612#3:260\n1549#3:264\n1620#3,3:265\n766#3:268\n857#3,2:269\n1655#3,8:271\n1045#3:281\n1549#3:282\n1620#3,3:283\n1045#3:286\n1#4:243\n1#4:258\n1#4:263\n*S KotlinDebug\n*F\n+ 1 WoopReadProvider.kt\ncom/lagradost/quicknovel/providers/WoopReadProvider\n*L\n75#1:231\n75#1:232\n98#1:246\n98#1:247\n126#1:261\n126#1:262\n170#1:279\n170#1:280\n77#1:233,9\n77#1:242\n77#1:244\n77#1:245\n100#1:248,9\n100#1:257\n100#1:259\n100#1:260\n146#1:264\n146#1:265,3\n147#1:268\n147#1:269,2\n148#1:271,8\n172#1:281\n172#1:282\n172#1:283,3\n194#1:286\n77#1:243\n100#1:258\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001:\u0003345B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\'J\u0018\u0010(\u001a\u0004\u0018\u00010\u00052\u0006\u0010&\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\'J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u000b2\u0008\u0010,\u001a\u0004\u0018\u00010\u00052\u0008\u0010-\u001a\u0004\u0018\u00010\u00052\u0008\u0010.\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u0010/J\u001c\u00100\u001a\u0008\u0012\u0004\u0012\u0002010\u00142\u0006\u00102\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\'R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0018\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u0014\u0010\u000f\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\tR\u0014\u0010\u0011\u001a\u00020\u000bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u001aR\u0016\u0010\u001b\u001a\n \u001d*\u0004\u0018\u00010\u001c0\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001aR&\u0010 \u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\u0017R&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0017\u00a8\u00066"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "baseHeaders",
        "",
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
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "ChapterDto",
        "ListResponse",
        "NovelDto",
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
    .registers 12

    .line 10
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 11
    const-string v0, "WoopRead"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->name:Ljava/lang/String;

    .line 12
    const-string v0, "https://woopread.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->hasMainPage:Z

    .line 14
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_woopread:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->iconId:I

    .line 16
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->iconFullScreen:Z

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

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    .line 24
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    .line 25
    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v2, v3, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 27
    const-string v2, ""

    const-string v3, "All"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    const/16 v6, 0x1b

    .line 28
    new-array v6, v6, [Lkotlin/Pair;

    const-string v7, "Action"

    const-string v8, "action"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v4

    const-string v7, "Adult"

    const-string v8, "adult"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v0

    const-string v7, "Adventure"

    const-string v8, "adventure"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v5

    const-string v7, "Comedy"

    const-string v8, "comedy"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v1

    .line 29
    const-string v7, "Drama"

    const-string v8, "drama"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x4

    aput-object v7, v6, v8

    const-string v7, "Ecchi"

    const-string v9, "ecchi"

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v9, 0x5

    aput-object v7, v6, v9

    const-string v7, "Fantasy"

    const-string v10, "fantasy"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v10, 0x6

    aput-object v7, v6, v10

    const-string v7, "Gender Bender"

    const-string v10, "gender-bender"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v10, 0x7

    aput-object v7, v6, v10

    .line 30
    const-string v7, "Harem"

    const-string v10, "harem"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x8

    aput-object v7, v6, v10

    const-string v7, "Historical"

    const-string v10, "historical"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x9

    aput-object v7, v6, v10

    const-string v7, "Horror"

    const-string v10, "horror"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xa

    aput-object v7, v6, v10

    const-string v7, "Josei"

    const-string v10, "josei"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xb

    aput-object v7, v6, v10

    .line 31
    const-string v7, "Martial Arts"

    const-string v10, "martial-arts"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xc

    aput-object v7, v6, v10

    const-string v7, "Mature"

    const-string v10, "mature"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xd

    aput-object v7, v6, v10

    const-string v7, "Mecha"

    const-string v10, "mecha"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xe

    aput-object v7, v6, v10

    const-string v7, "Mystery"

    const-string v10, "mystery"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0xf

    aput-object v7, v6, v10

    .line 32
    const-string v7, "Psychological"

    const-string v10, "psychological"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x10

    aput-object v7, v6, v10

    const-string v7, "Romance"

    const-string v10, "romance"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x11

    aput-object v7, v6, v10

    const-string v7, "School Life"

    const-string v10, "school-life"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x12

    aput-object v7, v6, v10

    .line 33
    const-string v7, "Sci-fi"

    const-string v10, "sci-fi"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x13

    aput-object v7, v6, v10

    const-string v7, "Seinen"

    const-string v10, "seinen"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x14

    aput-object v7, v6, v10

    const-string v7, "Shoujo"

    const-string v10, "shoujo"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x15

    aput-object v7, v6, v10

    const-string v7, "Shounen"

    const-string v10, "shounen"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x16

    aput-object v7, v6, v10

    .line 34
    const-string v7, "Slice of Life"

    const-string v10, "slice-of-life"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x17

    aput-object v7, v6, v10

    const-string v7, "Sports"

    const-string v10, "sports"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x18

    aput-object v7, v6, v10

    const-string v7, "Supernatural"

    const-string v10, "supernatural"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x19

    aput-object v7, v6, v10

    .line 35
    const-string v7, "Tragedy"

    const-string v10, "tragedy"

    invoke-static {v7, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v10, 0x1a

    aput-object v7, v6, v10

    .line 27
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->tags:Ljava/util/List;

    .line 39
    new-array v2, v9, [Lkotlin/Pair;

    const-string v6, "Popular"

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v2, v4

    .line 40
    const-string v6, "New"

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v2, v0

    .line 41
    const-string v6, "Rating"

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v2, v5

    .line 42
    const-string v6, "Chapters"

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v2, v1

    .line 43
    const-string v6, "Updated"

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v2, v8

    .line 38
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->orderBys:Ljava/util/List;

    .line 47
    new-array v2, v9, [Lkotlin/Pair;

    const-string v6, "Any"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 48
    const-string v3, "Ongoing"

    invoke-static {v3, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 49
    const-string v0, "Completed"

    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v5

    .line 50
    const-string v0, "Hiatus"

    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v1

    .line 51
    const-string v0, "Dropped"

    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v8

    .line 46
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mainCategories:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 13
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 14
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->iconId:I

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

    .line 46
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->name:Ljava/lang/String;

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

    .line 38
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->orderBys:Ljava/util/List;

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 44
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 111
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const-string v20, ""

    const-string v15, "mapper"

    const/4 v14, 0x4

    const/4 v12, 0x3

    const/4 v6, 0x1

    const-string v13, "/series/"

    const-string v11, "/"

    const/4 v10, 0x2

    const/4 v9, 0x0

    if-eqz v3, :cond_b9

    if-eq v3, v6, :cond_99

    if-eq v3, v10, :cond_7f

    if-eq v3, v12, :cond_49

    if-ne v3, v14, :cond_41

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_57e

    :cond_41
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_49
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/ReleaseStatus;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v12, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v14, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v24, v10

    move-object/from16 v23, v11

    move-object/from16 v25, v12

    move-object/from16 v30, v13

    move-object/from16 v31, v15

    move-object v12, v5

    move-object v5, v3

    move-object/from16 v40, v8

    move-object v8, v6

    move-object/from16 v6, v40

    goto/16 :goto_499

    :cond_7f
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v14, v3

    move-object v12, v6

    move-object/from16 v23, v11

    move-object/from16 v30, v13

    move-object/from16 v31, v15

    move-object v15, v5

    goto/16 :goto_231

    :cond_99
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    :try_start_a5
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_a8} :catch_b1

    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object/from16 v27, v15

    move-object v15, v5

    goto/16 :goto_154

    :catch_b1
    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object v14, v15

    move-object v15, v5

    goto/16 :goto_1b9

    :cond_b9
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 112
    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    move-object/from16 v3, p1

    invoke-static {v3, v1}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-static {v1, v13, v9, v10, v9}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 116
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v11

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    invoke-static {v3, v4, v7, v10, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_dc

    .line 117
    invoke-static {v1, v11, v9, v10, v9}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    goto :goto_dd

    :cond_dc
    move-object v4, v9

    .line 120
    :goto_dd
    invoke-static {v1, v11, v9, v10, v9}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-nez v4, :cond_1bd

    .line 124
    :try_start_e3
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/api/search?q="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "&page=1"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    .line 125
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v14, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_112} :catch_1af

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v18, 0x0

    move/from16 v9, v18

    move/from16 v10, v18

    const/16 v18, 0x0

    move-object/from16 v23, v11

    move-object/from16 v11, v18

    const-wide/16 v18, 0x0

    move-object/from16 v25, v13

    move-wide/from16 v12, v18

    const/16 v18, 0x0

    move-object/from16 v26, v14

    move-object/from16 v14, v18

    const/16 v16, 0x0

    move-object/from16 v27, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v28, v4

    move-object/from16 v4, v17

    move-object/from16 v29, v5

    move-object/from16 v5, v26

    move-object/from16 v17, v2

    :try_start_143
    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_147
    .catch Ljava/lang/Exception; {:try_start_143 .. :try_end_147} :catch_1a6

    move-object/from16 v15, v29

    if-ne v3, v15, :cond_14c

    return-object v15

    :cond_14c
    move-object v6, v0

    move-object/from16 v4, v28

    move-object/from16 v40, v3

    move-object v3, v1

    move-object/from16 v1, v40

    .line 111
    :goto_154
    :try_start_154
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 126
    iget-object v5, v6, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;
    :try_end_158
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_158} :catch_1a3

    move-object/from16 v14, v27

    :try_start_15a
    invoke-static {v5, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 262
    new-instance v7, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$1;

    invoke-direct {v7}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$1;-><init>()V

    check-cast v7, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 261
    invoke-virtual {v5, v1, v7}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 126
    check-cast v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    .line 127
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->getNovels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_196

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_192

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v5, v9

    check-cast v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getSlug()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17a

    goto :goto_193

    :cond_192
    const/4 v9, 0x0

    :goto_193
    check-cast v9, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    goto :goto_197

    :cond_196
    const/4 v9, 0x0

    :goto_197
    if-eqz v9, :cond_19e

    .line 128
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getId()Ljava/lang/String;

    move-result-object v9
    :try_end_19d
    .catch Ljava/lang/Exception; {:try_start_15a .. :try_end_19d} :catch_1b9

    goto :goto_19f

    :cond_19e
    const/4 v9, 0x0

    :goto_19f
    move-object v1, v3

    move-object v13, v6

    move-object v12, v9

    goto :goto_1c8

    :catch_1a3
    move-object/from16 v14, v27

    goto :goto_1b9

    :catch_1a6
    move-object/from16 v14, v27

    move-object/from16 v15, v29

    move-object v6, v0

    move-object v3, v1

    move-object/from16 v4, v28

    goto :goto_1b9

    :catch_1af
    move-object/from16 v28, v4

    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object v14, v15

    move-object v15, v5

    move-object v6, v0

    move-object v3, v1

    :catch_1b9
    :goto_1b9
    move-object v1, v3

    move-object v12, v4

    move-object v13, v6

    goto :goto_1c8

    :cond_1bd
    move-object/from16 v28, v4

    move-object/from16 v23, v11

    move-object/from16 v25, v13

    move-object v14, v15

    move-object v15, v5

    move-object v13, v0

    move-object/from16 v12, v28

    :goto_1c8
    if-nez v12, :cond_1cc

    const/4 v11, 0x0

    return-object v11

    :cond_1cc
    const/4 v11, 0x0

    .line 136
    invoke-virtual {v13}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v10, v25

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 137
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v13, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    const/4 v9, 0x2

    iput v9, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move/from16 v9, v16

    move-object/from16 v30, v10

    move/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-object/from16 v28, v12

    move-object/from16 v21, v13

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v31, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v32, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v15, v32

    if-ne v3, v15, :cond_22b

    return-object v15

    :cond_22b
    move-object v14, v1

    move-object v1, v3

    move-object/from16 v12, v21

    move-object/from16 v4, v28

    .line 111
    :goto_231
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 138
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 140
    const-string v3, "meta[property=og:title]"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    const-string v5, "content"

    if-eqz v3, :cond_260

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_260

    .line 141
    const-string v6, " - WoopRead"

    const/4 v7, 0x2

    const/4 v13, 0x0

    invoke-static {v3, v6, v13, v7, v13}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_261

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_262

    :cond_260
    const/4 v13, 0x0

    :cond_261
    move-object v9, v13

    :goto_262
    if-nez v9, :cond_267

    move-object/from16 v11, v20

    goto :goto_268

    :cond_267
    move-object v11, v9

    .line 142
    :goto_268
    const-string v3, "meta[property=og:image]"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_276

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v10, v9

    goto :goto_277

    :cond_276
    move-object v10, v13

    .line 143
    :goto_277
    const-string v3, "span:matchesOwn(^Author$) ~ a, span:contains(Author) + a"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_284

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    goto :goto_285

    :cond_284
    move-object v9, v13

    .line 145
    :goto_285
    const-string v3, "a[href*=genres=], a[href*=tags=]"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v5, "select(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 264
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 265
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2a3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2c6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 266
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 146
    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    const-string v7, "text(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 266
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2a3

    .line 267
    :cond_2c6
    check-cast v5, Ljava/util/List;

    .line 264
    check-cast v5, Ljava/lang/Iterable;

    .line 268
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 269
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2d5
    :goto_2d5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2ee

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/String;

    .line 147
    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_2d5

    .line 269
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2d5

    .line 270
    :cond_2ee
    check-cast v3, Ljava/util/List;

    .line 268
    check-cast v3, Ljava/lang/Iterable;

    .line 271
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 272
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 273
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_300
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "toLowerCase(...)"

    if-eqz v7, :cond_327

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 274
    move-object v13, v7

    check-cast v13, Ljava/lang/String;

    .line 148
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 275
    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_321

    .line 276
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_321
    move-object/from16 v0, p0

    const/16 v8, 0xa

    const/4 v13, 0x0

    goto :goto_300

    .line 278
    :cond_327
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 150
    const-string v3, "span:matchesOwn(^Status$) ~ span, span:contains(Status) + span"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_337

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_338

    :cond_337
    const/4 v3, 0x0

    :goto_338
    if-eqz v3, :cond_350

    .line 151
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v3, :cond_350

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_351

    :cond_350
    const/4 v3, 0x0

    :goto_351
    if-eqz v3, :cond_38b

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_580

    goto :goto_38b

    :sswitch_35b
    const-string v5, "dropped"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_364

    goto :goto_38b

    .line 155
    :cond_364
    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_38d

    .line 151
    :sswitch_367
    const-string v5, "hiatus"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_370

    goto :goto_38b

    .line 154
    :cond_370
    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_38d

    .line 151
    :sswitch_373
    const-string v5, "ongoing"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37c

    goto :goto_38b

    .line 152
    :cond_37c
    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_38d

    .line 151
    :sswitch_37f
    const-string v5, "completed"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_388

    goto :goto_38b

    .line 153
    :cond_388
    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_38d

    .line 156
    :cond_38b
    :goto_38b
    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    :goto_38d
    move-object v13, v3

    .line 159
    const-string v3, "span:matchesOwn(^Type$) ~ span, span:contains(Type) + span"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_3a7

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3a7

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3a8

    :cond_3a7
    const/4 v3, 0x0

    .line 160
    :goto_3a8
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 161
    move-object v6, v3

    check-cast v6, Ljava/lang/CharSequence;

    const-string v7, "\n"

    if-eqz v6, :cond_3d1

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_3bb

    goto :goto_3d1

    :cond_3bb
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Type: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    :cond_3d1
    :goto_3d1
    const-string v3, "#novel-description-content"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_3ed

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3ed

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3ee

    :cond_3ed
    const/4 v1, 0x0

    .line 163
    :goto_3ee
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_409

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_3fa

    goto :goto_409

    .line 164
    :cond_3fa
    move-object v3, v5

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_406

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    :cond_406
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_409
    :goto_409
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "toString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 167
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 169
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual {v12}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/api/novels/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/chapters"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v12, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v22, v9

    move/from16 v9, v16

    move-object/from16 v24, v10

    move/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v25, v11

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-object/from16 v26, v12

    move-object/from16 v21, v13

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v27, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v33, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v33

    if-ne v3, v12, :cond_48e

    return-object v12

    :cond_48e
    move-object v7, v0

    move-object v5, v1

    move-object v1, v3

    move-object/from16 v8, v21

    move-object/from16 v6, v22

    move-object/from16 v14, v26

    move-object/from16 v4, v27

    .line 111
    :goto_499
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 170
    iget-object v0, v14, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-object/from16 v3, v31

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 280
    new-instance v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$2;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$2;-><init>()V

    check-cast v3, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 279
    invoke-virtual {v0, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v0

    .line 170
    check-cast v0, Ljava/util/List;

    .line 172
    check-cast v0, Ljava/lang/Iterable;

    .line 281
    new-instance v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 282
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 283
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4d3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_52a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 284
    check-cast v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    .line 173
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->getSlug()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_4e7

    move-object/from16 v9, v20

    .line 174
    :cond_4e7
    move-object/from16 v33, v14

    check-cast v33, Lcom/lagradost/quicknovel/MainAPI;

    .line 175
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4f3

    const-string v3, "Chapter"

    :cond_4f3
    move-object/from16 v34, v3

    .line 176
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v10, v30

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v11, v23

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v35

    const/16 v38, 0xc

    const/16 v39, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    .line 174
    invoke-static/range {v33 .. v39}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v3

    .line 284
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4d3

    :cond_52a
    move-object/from16 v10, v30

    .line 285
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 180
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v10, v14

    check-cast v10, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v11, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;

    const/4 v9, 0x0

    move-object v3, v11

    move-object/from16 v4, v24

    invoke-direct/range {v3 .. v9}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v8, v11

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v3, 0x4

    iput v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v11, 0x8

    const/4 v13, 0x0

    move-object v3, v10

    move-object/from16 v4, v25

    move-object v5, v1

    move-object v6, v0

    move-object v9, v2

    move v10, v11

    move-object v11, v13

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_57e

    return-object v12

    :cond_57e
    :goto_57e
    return-object v1

    nop

    :sswitch_data_580
    .sparse-switch
        -0x539f09b5 -> :sswitch_37f
        -0x4e97b885 -> :sswitch_373
        -0x4892816e -> :sswitch_367
        0x72c867c0 -> :sswitch_35b
    .end sparse-switch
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 189
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_38

    if-ne v3, v15, :cond_30

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v20, v15

    goto :goto_63

    :cond_30
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_38
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 190
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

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

    if-ne v2, v1, :cond_62

    return-object v1

    :cond_62
    move-object v1, v2

    .line 189
    :goto_63
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 191
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 193
    const-string v2, "[data-paragraph-index]"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v3, "select(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 286
    new-instance v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    .line 195
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_a9

    .line 196
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    const-string v1, ""

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    sget-object v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 198
    :cond_a9
    const-string v2, "[id^=chapter-] .space-y-4"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-nez v2, :cond_b7

    const-string v2, "[id^=chapter-]"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    :cond_b7
    if-eqz v2, :cond_be

    .line 199
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    goto :goto_bf

    :cond_be
    const/4 v1, 0x0

    :goto_bf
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

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 54
    iget v6, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    const/4 v9, 0x1

    if-eqz v6, :cond_45

    if-ne v6, v9, :cond_3d

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_15e

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 60
    const-string v4, "All"

    const v6, 0x10181

    const-string v7, "null"

    const-string v8, "none"

    const v10, 0x33c587

    const v11, 0x33af38

    const-string v12, ""

    const-string v13, "Any"

    if-eqz v1, :cond_92

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    move-result v14

    if-eqz v14, :cond_8b

    if-eq v14, v6, :cond_84

    const v9, 0x101cc

    if-eq v14, v9, :cond_7d

    if-eq v14, v11, :cond_76

    if-eq v14, v10, :cond_6f

    goto :goto_93

    :cond_6f
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_92

    goto :goto_93

    :cond_76
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_92

    goto :goto_93

    :cond_7d
    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_93

    goto :goto_92

    :cond_84
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_92

    goto :goto_93

    :cond_8b
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_92

    goto :goto_93

    :cond_92
    :goto_92
    move-object v1, v13

    :cond_93
    :goto_93
    if-eqz v2, :cond_b5

    .line 61
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->hashCode()I

    move-result v9

    if-eqz v9, :cond_ae

    if-eq v9, v11, :cond_a7

    if-eq v9, v10, :cond_a0

    goto :goto_b7

    :cond_a0
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b5

    goto :goto_b7

    :cond_a7
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b7

    goto :goto_b5

    :cond_ae
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b5

    goto :goto_b7

    :cond_b5
    :goto_b5
    const-string v2, "Popular"

    :cond_b7
    :goto_b7
    if-eqz v3, :cond_e2

    .line 62
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->hashCode()I

    move-result v9

    if-eqz v9, :cond_db

    if-eq v9, v6, :cond_d4

    if-eq v9, v11, :cond_cd

    if-eq v9, v10, :cond_c6

    goto :goto_e1

    :cond_c6
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e2

    goto :goto_e1

    :cond_cd
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e1

    goto :goto_e2

    :cond_d4
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e2

    goto :goto_e1

    :cond_db
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e2

    :cond_e1
    :goto_e1
    move-object v12, v3

    .line 64
    :cond_e2
    :goto_e2
    sget-object v3, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/api/novels"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lokhttp3/HttpUrl$Companion;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v3

    if-eqz v3, :cond_1f6

    invoke-virtual {v3}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v3

    if-eqz v3, :cond_1f6

    .line 66
    const-string v4, "page"

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 67
    const-string v4, "sortBy"

    invoke-virtual {v3, v4, v2}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 68
    const-string v2, "chapters"

    invoke-virtual {v3, v2, v13}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 69
    const-string v2, "language"

    invoke-virtual {v3, v2, v13}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 70
    const-string v2, "status"

    invoke-virtual {v3, v2, v1}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 71
    const-string v1, "genres"

    invoke-virtual {v3, v1, v12}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 73
    invoke-virtual {v3}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 74
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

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

    if-ne v2, v4, :cond_15c

    return-object v4

    :cond_15c
    move-object v4, v2

    move-object v2, v0

    .line 54
    :goto_15e
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 75
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v5, "mapper"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    .line 232
    new-instance v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$$inlined$readValue$1;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$$inlined$readValue$1;-><init>()V

    check-cast v5, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 231
    invoke-virtual {v3, v4, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v3

    .line 75
    check-cast v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    .line 77
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->getNovels()Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_182

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :cond_182
    check-cast v3, Ljava/lang/Iterable;

    .line 233
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 242
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_18f
    :goto_18f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1ee

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 241
    check-cast v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    .line 78
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getSlug()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v6, :cond_1a3

    goto :goto_1e8

    .line 79
    :cond_1a3
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getId()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_1aa

    goto :goto_1e8

    .line 80
    :cond_1aa
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1b1

    goto :goto_1e8

    .line 81
    :cond_1b1
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/series/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 82
    move-object v9, v2

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;)V

    move-object v13, v6

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_1e8
    if-eqz v7, :cond_18f

    .line 241
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_18f

    .line 245
    :cond_1ee
    check-cast v4, Ljava/util/List;

    .line 86
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2

    .line 65
    :cond_1f6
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 89
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    const/4 v7, 0x1

    if-eqz v4, :cond_3d

    if-ne v4, v7, :cond_35

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_af

    :cond_35
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 90
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 91
    :cond_4e
    sget-object v2, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/api/search"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lokhttp3/HttpUrl$Companion;->parse(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v2

    if-eqz v2, :cond_142

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;

    move-result-object v2

    if-eqz v2, :cond_142

    .line 93
    const-string v4, "q"

    invoke-virtual {v2, v4, v1}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 94
    const-string v1, "page"

    const-string v4, "1"

    invoke-virtual {v2, v1, v4}, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;

    .line 96
    invoke-virtual {v2}, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v5

    .line 97
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->baseHeaders:Ljava/util/Map;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->L$0:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v1, 0x0

    move-object v2, v15

    move-object v15, v1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_ad

    return-object v2

    :cond_ad
    move-object v2, v1

    move-object v1, v0

    .line 89
    :goto_af
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 98
    iget-object v3, v1, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v4, "mapper"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 247
    new-instance v4, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 246
    invoke-virtual {v3, v2, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v2

    .line 98
    check-cast v2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    .line 100
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->getNovels()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_d3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_d3
    check-cast v2, Ljava/lang/Iterable;

    .line 248
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 257
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e0
    :goto_e0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_13f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 256
    check-cast v4, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    .line 101
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getSlug()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_f4

    goto :goto_139

    .line 102
    :cond_f4
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getId()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_fb

    goto :goto_139

    .line 103
    :cond_fb
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_102

    goto :goto_139

    .line 104
    :cond_102
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/series/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 105
    move-object v8, v1

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;

    invoke-direct {v5, v4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;)V

    move-object v12, v5

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_139
    if-eqz v6, :cond_e0

    .line 256
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e0

    .line 260
    :cond_13f
    check-cast v3, Ljava/util/List;

    return-object v3

    .line 92
    :cond_142
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Invalid URL"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.ChapterDto (com.lagradost.quicknovel.providers.WoopReadProvider$ChapterDto)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;
.super Ljava/lang/Object;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0008J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J>\u0010\u0014\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;",
        "",
        "slug",
        "",
        "title",
        "number",
        "",
        "publishDate",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V",
        "getNumber",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getPublishDate",
        "()Ljava/lang/String;",
        "getSlug",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;",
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
.field private final number:Ljava/lang/Integer;

.field private final publishDate:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 5
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "publishDate"
        .end annotation
    .end param

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 224
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    .line 225
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    .line 226
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    .line 227
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;
    .registers 6
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "publishDate"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getNumber()Ljava/lang/Integer;
    .registers 2

    .line 226
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getPublishDate()Ljava/lang/String;
    .registers 2

    .line 227
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 224
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 225
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->slug:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->number:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->publishDate:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ChapterDto(slug="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", title="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", publishDate="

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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.ListResponse (com.lagradost.quicknovel.providers.WoopReadProvider$ListResponse)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;
.super Ljava/lang/Object;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0011\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000bJ,\u0010\u000f\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0010J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
        "totalCount",
        "",
        "(Ljava/util/List;Ljava/lang/Integer;)V",
        "getNovels",
        "()Ljava/util/List;",
        "getTotalCount",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "copy",
        "(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;",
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
.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
            ">;"
        }
    .end annotation
.end field

.field private final totalCount:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/Integer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
            ">;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    .line 204
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;Ljava/util/List;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->copy(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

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
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
            ">;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;-><init>(Ljava/util/List;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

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
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
            ">;"
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final getTotalCount()Ljava/lang/Integer;
    .registers 2

    .line 204
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->novels:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;->totalCount:Ljava/lang/Integer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ListResponse(novels="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", totalCount="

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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.NovelDto (com.lagradost.quicknovel.providers.WoopReadProvider$NovelDto)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;
.super Ljava/lang/Object;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008 \n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u007f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\u000e\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\u0002\u0010\u0010J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010$\u001a\u0004\u0018\u00010\u000fH\u00c6\u0003\u00a2\u0006\u0002\u0010 J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\'\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0011\u0010*\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nH\u00c6\u0003J\u0011\u0010+\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\nH\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u009e\u0001\u0010-\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\u0010\u0008\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u00c6\u0001\u00a2\u0006\u0002\u0010.J\u0013\u0010/\u001a\u0002002\u0008\u00101\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00102\u001a\u00020\u000fH\u00d6\u0001J\t\u00103\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0017\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00030\n8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0015\u0010\u0016R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0016R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0012R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0012R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0012R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0012R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0012R\u0019\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0016R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0012R\u0015\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\n\n\u0002\u0010!\u001a\u0004\u0008\u001f\u0010 \u00a8\u00064"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
        "",
        "id",
        "",
        "slug",
        "title",
        "cover",
        "rating",
        "author",
        "genres",
        "",
        "tags",
        "status",
        "language",
        "views",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getCover",
        "displayGenres",
        "getDisplayGenres",
        "()Ljava/util/List;",
        "getGenres",
        "getId",
        "getLanguage",
        "getRating",
        "getSlug",
        "getStatus",
        "getTags",
        "getTitle",
        "getViews",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component10",
        "component11",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;",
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

.field private final cover:Ljava/lang/String;

.field private final genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/String;

.field private final language:Ljava/lang/String;

.field private final rating:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final status:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Ljava/lang/String;

.field private final views:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 12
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
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 208
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    .line 209
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    .line 210
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    .line 211
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    .line 212
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    .line 213
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    .line 214
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    .line 215
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    .line 216
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    .line 217
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    .line 218
    iput-object p11, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;
    .registers 26

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    goto :goto_24

    :cond_22
    move-object/from16 v5, p4

    :goto_24
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2b

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    goto :goto_2d

    :cond_2b
    move-object/from16 v6, p5

    :goto_2d
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_34

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    goto :goto_36

    :cond_34
    move-object/from16 v7, p6

    :goto_36
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3d

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    goto :goto_3f

    :cond_3d
    move-object/from16 v8, p7

    :goto_3f
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_46

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    goto :goto_48

    :cond_46
    move-object/from16 v9, p8

    :goto_48
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_58

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    goto :goto_5a

    :cond_58
    move-object/from16 v11, p10

    :goto_5a
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_61

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    goto :goto_63

    :cond_61
    move-object/from16 v1, p11

    :goto_63
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    return-object v0
.end method

.method public final component11()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final component8()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;
    .registers 25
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
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;"
        }
    .end annotation

    new-instance v12, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    move-object v0, v12

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v12
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a

    return v2

    :cond_7a
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_85

    return v2

    :cond_85
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getCover()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final getDisplayGenres()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 220
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    if-nez v0, :cond_8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_8
    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    if-eqz v1, :cond_f

    goto :goto_13

    :cond_f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    :goto_13
    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getGenres()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .registers 2

    .line 208
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getLanguage()Ljava/lang/String;
    .registers 2

    .line 217
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    return-object v0
.end method

.method public final getRating()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()Ljava/lang/String;
    .registers 2

    .line 216
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 215
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 210
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getViews()Ljava/lang/Integer;
    .registers 2

    .line 218
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    if-nez v2, :cond_6e

    move v2, v1

    goto :goto_72

    :cond_6e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_72
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    if-nez v2, :cond_7b

    move v2, v1

    goto :goto_7f

    :cond_7b
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_7f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    if-nez v2, :cond_87

    goto :goto_8b

    :cond_87
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_8b
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->cover:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->rating:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->genres:Ljava/util/List;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->tags:Ljava/util/List;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->status:Ljava/lang/String;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->language:Ljava/lang/String;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->views:Ljava/lang/Integer;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "NovelDto(id="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ", slug="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cover="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", views="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WoopReadProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WoopReadProvider"
    f = "WoopReadProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x7d,
        0x89,
        0xa9,
        0xb4
    }
    m = "load"
    n = {
        "this",
        "id",
        "finalSlug",
        "this",
        "id",
        "finalSlug",
        "this",
        "finalSlug",
        "title",
        "poster",
        "author",
        "genres",
        "status",
        "synopsis"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WoopReadProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WoopReadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WoopReadProvider$load$2"
    f = "WoopReadProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $status:Lcom/lagradost/quicknovel/ReleaseStatus;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$poster:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$author:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$genres:Ljava/util/List;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$poster:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$author:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$genres:Ljava/util/List;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 180
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->label:I

    if-nez v0, :cond_2a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 181
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$poster:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$genres:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 185
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 186
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 180
    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.C02231 (com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WoopReadProvider"
    f = "WoopReadProvider.kt"
    i = {}
    l = {
        0xbe
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.C02242 (com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$2)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;
.super Lkotlin/jvm/internal/Lambda;
.source "WoopReadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;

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
    .registers 4

    .line 196
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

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

    .line 196
    check-cast p1, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$2;->invoke(Lorg/jsoup/nodes/Element;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.C02251 (com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WoopReadProvider"
    f = "WoopReadProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x4a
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider.C02261 (com.lagradost.quicknovel.providers.WoopReadProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WoopReadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WoopReadProvider"
    f = "WoopReadProvider.kt"
    i = {
        0x0
    }
    l = {
        0x61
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WoopReadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;",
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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2 (com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$readValue$2)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$readValue$2;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;",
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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.WoopReadProvider$load$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$load$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 WoopReadProvider.kt\ncom/lagradost/quicknovel/providers/WoopReadProvider\n*L\n1#1,328:1\n172#2:329\n*E\n"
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
    check-cast p1, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->getNumber()Ljava/lang/Integer;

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

    check-cast p2, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$ChapterDto;->getNumber()Ljava/lang/Integer;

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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.WoopReadProvider$loadHtml$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadHtml$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 WoopReadProvider.kt\ncom/lagradost/quicknovel/providers/WoopReadProvider\n*L\n1#1,328:1\n194#2:329\n*E\n"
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
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lorg/jsoup/nodes/Element;

    .line 329
    const-string v0, "data-paragraph-index"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "attr(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1a

    :cond_19
    move p1, v2

    :goto_1a
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lorg/jsoup/nodes/Element;

    .line 329
    invoke-virtual {p2, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_33

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_33
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;",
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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.WoopReadProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WoopReadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 82
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$loadMainPage$list$1$1;->$item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getCover()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$search$$inlined$readValue$1 (com.lagradost.quicknovel.providers.WoopReadProvider$search$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Lcom/lagradost/quicknovel/providers/WoopReadProvider$ListResponse;",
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

###### Class com.lagradost.quicknovel.providers.WoopReadProvider$search$2$1 (com.lagradost.quicknovel.providers.WoopReadProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WoopReadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WoopReadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 105
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WoopReadProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WoopReadProvider$NovelDto;->getCover()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
