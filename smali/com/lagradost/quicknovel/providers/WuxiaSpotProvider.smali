###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider (com.lagradost.quicknovel.providers.WuxiaSpotProvider)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WuxiaSpotProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWuxiaSpotProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaSpotProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaSpotProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,226:1\n1603#2,9:227\n1855#2:236\n1856#2:239\n1612#2:240\n1603#2,9:241\n1855#2:250\n1856#2:252\n1612#2:253\n1855#2,2:254\n1603#2,9:256\n1855#2:265\n1856#2:267\n1612#2:268\n1#3:237\n1#3:238\n1#3:251\n1#3:266\n*S KotlinDebug\n*F\n+ 1 WuxiaSpotProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaSpotProvider\n*L\n108#1:227,9\n108#1:236\n108#1:239\n108#1:240\n154#1:241,9\n154#1:250\n154#1:252\n154#1:253\n177#1:254,2\n202#1:256,9\n202#1:265\n202#1:267\n202#1:268\n108#1:238\n154#1:251\n202#1:266\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!J\u0018\u0010\"\u001a\u0004\u0018\u00010\u00102\u0006\u0010 \u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!J4\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00082\u0008\u0010&\u001a\u0004\u0018\u00010\u00102\u0008\u0010\'\u001a\u0004\u0018\u00010\u00102\u0008\u0010(\u001a\u0004\u0018\u00010\u0010H\u0096@\u00a2\u0006\u0002\u0010)J\u001c\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0\u000e2\u0006\u0010,\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0015R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0012R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0012R\u0014\u0010\u001c\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0006\u00a8\u0006-"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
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
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "",
        "getMainCategories",
        "()Ljava/util/List;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
        "orderBys",
        "getOrderBys",
        "tags",
        "getTags",
        "usesCloudFlareKiller",
        "getUsesCloudFlareKiller",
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
.field private final hasMainPage:Z

.field private final iconBackgroundId:I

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

.field private final usesCloudFlareKiller:Z


# direct methods
.method public constructor <init>()V
    .registers 9

    .line 17
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 18
    const-string v0, "WuxiaSpot"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->name:Ljava/lang/String;

    .line 19
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_wuxiabox:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->iconId:I

    .line 20
    const-string v0, "https://www.wuxiaspot.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->mainUrl:Ljava/lang/String;

    .line 21
    sget v0, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->iconBackgroundId:I

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->usesCloudFlareKiller:Z

    .line 24
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->hasMainPage:Z

    const/4 v1, 0x3

    .line 27
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "All"

    const-string v4, "all"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v2, v6

    .line 28
    const-string v5, "Completed"

    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v2, v0

    .line 29
    const-string v5, "Ongoing"

    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v7, 0x2

    aput-object v5, v2, v7

    .line 26
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->mainCategories:Ljava/util/List;

    const/16 v2, 0x39

    .line 32
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v6

    .line 33
    const-string v3, "Fan-Fic"

    const-string v4, "fan-fiction"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 34
    const-string v3, "Faloo"

    const-string v4, "faloo"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v7

    .line 35
    const-string v3, "Action"

    const-string v4, "action"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v1

    .line 36
    const-string v3, "Adventure"

    const-string v4, "adventure"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    .line 37
    const-string v3, "Comedy"

    const-string v4, "comedy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    .line 38
    const-string v3, "CRomance"

    const-string v4, "contemporary-romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x6

    aput-object v3, v2, v4

    .line 39
    const-string v3, "Drama"

    const-string v4, "drama"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x7

    aput-object v3, v2, v4

    .line 40
    const-string v3, "Eastern Fantasy"

    const-string v4, "eastern-fantasy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v2, v4

    .line 41
    const-string v3, "Fantasy"

    const-string v4, "fantasy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x9

    aput-object v3, v2, v4

    .line 42
    const-string v3, "Fantasy Romance"

    const-string v4, "fantasy-romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xa

    aput-object v3, v2, v4

    .line 43
    const-string v3, "Gender Bender"

    const-string v4, "gender-bender"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xb

    aput-object v3, v2, v4

    .line 44
    const-string v3, "Harem"

    const-string v4, "harem"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xc

    aput-object v3, v2, v4

    .line 45
    const-string v3, "Historical"

    const-string v4, "historical"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xd

    aput-object v3, v2, v4

    .line 46
    const-string v3, "Horror"

    const-string v4, "horror"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xe

    aput-object v3, v2, v4

    .line 47
    const-string v3, "Josei"

    const-string v4, "josei"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xf

    aput-object v3, v2, v4

    .line 48
    const-string v3, "Lolicon"

    const-string v4, "lolicon"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x10

    aput-object v3, v2, v4

    .line 49
    const-string v3, "Magical Realism"

    const-string v4, "magical-realism"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x11

    aput-object v3, v2, v4

    .line 50
    const-string v3, "Martial Arts"

    const-string v4, "martial-arts"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x12

    aput-object v3, v2, v4

    .line 51
    const-string v3, "Mecha"

    const-string v4, "mecha"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x13

    aput-object v3, v2, v4

    .line 52
    const-string v3, "Mystery"

    const-string v4, "mystery"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x14

    aput-object v3, v2, v4

    .line 53
    const-string v3, "Psychological"

    const-string v4, "psychological"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x15

    aput-object v3, v2, v4

    .line 54
    const-string v3, "Romance"

    const-string v4, "romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x16

    aput-object v3, v2, v4

    .line 55
    const-string v3, "School Life"

    const-string v4, "school-life"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x17

    aput-object v3, v2, v4

    .line 56
    const-string v3, "sci-fi"

    const-string v4, "Sci-fi"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x18

    aput-object v3, v2, v5

    .line 57
    const-string v3, "Seinen"

    const-string v5, "seinen"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x19

    aput-object v3, v2, v5

    .line 58
    const-string v3, "Shoujo"

    const-string v5, "shoujo"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1a

    aput-object v3, v2, v5

    .line 59
    const-string v3, "Shounen"

    const-string v5, "shounen"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1b

    aput-object v3, v2, v5

    .line 60
    const-string v3, "Shounen Ai"

    const-string v5, "shounen-ai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1c

    aput-object v3, v2, v5

    .line 61
    const-string v3, "Slice of Life"

    const-string v5, "slice-of-life"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1d

    aput-object v3, v2, v5

    .line 62
    const-string v3, "Sports"

    const-string v5, "sports"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1e

    aput-object v3, v2, v5

    .line 63
    const-string v3, "Supernatural"

    const-string v5, "supernatural"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1f

    aput-object v3, v2, v5

    .line 64
    const-string v3, "Tragedy"

    const-string v5, "tragedy"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x20

    aput-object v3, v2, v5

    .line 65
    const-string v3, "Video Games"

    const-string v5, "video-games"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x21

    aput-object v3, v2, v5

    .line 66
    const-string v3, "Wuxia"

    const-string v5, "wuxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x22

    aput-object v3, v2, v5

    .line 67
    const-string v3, "Xianxia"

    const-string v5, "xianxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x23

    aput-object v3, v2, v5

    .line 68
    const-string v3, "Xuanhuan"

    const-string v5, "xuanhuan"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x24

    aput-object v3, v2, v5

    .line 69
    const-string v3, "Yaoi"

    const-string v5, "yaoi"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x25

    aput-object v3, v2, v5

    .line 70
    const-string v3, "Two-D"

    const-string v5, "two-dimensional"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x26

    aput-object v3, v2, v5

    .line 71
    const-string v3, "Erciyuan"

    const-string v5, "erciyuan"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x27

    aput-object v3, v2, v5

    .line 72
    const-string v3, "Game"

    const-string v5, "game"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x28

    aput-object v3, v2, v5

    .line 73
    const-string v3, "Military"

    const-string v5, "military"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x29

    aput-object v3, v2, v5

    .line 74
    const-string v3, "Urban Life"

    const-string v5, "urban-life"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2a

    aput-object v3, v2, v5

    .line 75
    const-string v3, "Yuri"

    const-string v5, "yuri"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2b

    aput-object v3, v2, v5

    .line 76
    const-string v3, "Chinese"

    const-string v5, "chinese"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2c

    aput-object v3, v2, v5

    .line 77
    const-string v3, "Japanese"

    const-string v5, "japanese"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2d

    aput-object v3, v2, v5

    .line 78
    const-string v3, "Hentai"

    const-string v5, "hentai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2e

    aput-object v3, v2, v5

    .line 79
    const-string v3, "Isekai"

    const-string v5, "isekai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2f

    aput-object v3, v2, v5

    .line 80
    const-string v3, "Magic"

    const-string v5, "magic"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x30

    aput-object v3, v2, v5

    .line 81
    const-string v3, "Shoujo Ai"

    const-string v5, "shoujo-ai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x31

    aput-object v3, v2, v5

    .line 82
    const-string v3, "Urban"

    const-string v5, "urban"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x32

    aput-object v3, v2, v5

    .line 83
    const-string v3, "VR"

    const-string v5, "virtual-reality"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x33

    aput-object v3, v2, v5

    .line 84
    const-string v3, "Wuxia Xianxia"

    const-string v5, "wuxia_xianxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x34

    aput-object v3, v2, v5

    .line 85
    const-string v3, "Official"

    const-string v5, "official_circles"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x35

    aput-object v3, v2, v5

    .line 86
    const-string v3, "science_fiction"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x36

    aput-object v3, v2, v4

    .line 87
    const-string v3, "Thriller"

    const-string v4, "suspense_thriller"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x37

    aput-object v3, v2, v4

    .line 88
    const-string v3, "Travel Through Time"

    const-string v4, "travel_through_time"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x38

    aput-object v3, v2, v4

    .line 31
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->tags:Ljava/util/List;

    .line 91
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "New"

    const-string v3, "newstime"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v6

    const-string v2, "Popular"

    const-string v3, "onclick"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v0, "Updates"

    const-string v2, "lastdotime"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v7

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->orderBys:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 24
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 19
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->iconId:I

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

    .line 26
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->name:Ljava/lang/String;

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

    .line 91
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->orderBys:Ljava/util/List;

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

    .line 31
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->usesCloudFlareKiller:Z

    return v0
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 125
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const-string v20, ""

    const/4 v15, 0x3

    const/4 v14, 0x1

    const/4 v12, 0x2

    if-eqz v3, :cond_8a

    if-eq v3, v14, :cond_77

    if-eq v3, v12, :cond_3f

    if-ne v3, v15, :cond_37

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2ce

    :cond_37
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->I$0:I

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$8:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v13, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v5

    move-object v5, v11

    move/from16 v21, v14

    move-object v14, v7

    move-object v11, v8

    const/4 v7, 0x2

    move-object/from16 v39, v13

    move-object v13, v9

    move-object v9, v10

    :goto_73
    move-object/from16 v10, v39

    goto/16 :goto_1e2

    :cond_77
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v14

    move-object/from16 v39, v3

    move-object v3, v1

    move-object/from16 v1, v39

    goto :goto_c4

    :cond_8a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 127
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$1:Ljava/lang/Object;

    iput v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/16 v16, 0x0

    move/from16 v21, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v22, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v22

    if-ne v3, v4, :cond_c3

    return-object v4

    :cond_c3
    move-object v5, v0

    :goto_c4
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 129
    const-string v6, "h1.novel-title"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_d7

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v13

    goto :goto_d8

    :cond_d7
    const/4 v13, 0x0

    :goto_d8
    if-nez v13, :cond_dc

    const/4 v6, 0x0

    return-object v6

    :cond_dc
    const/4 v6, 0x0

    .line 130
    const-string v7, "div.author [itemprop=author]"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_ea

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    goto :goto_eb

    :cond_ea
    move-object v7, v6

    .line 131
    :goto_eb
    const-string v8, "meta[itemprop=description]"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_fb

    const-string v9, "content"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_10d

    .line 132
    :cond_fb
    const-string v8, "div.summary, div.desc, #intro"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_108

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    goto :goto_109

    :cond_108
    move-object v8, v6

    :goto_109
    if-nez v8, :cond_10d

    move-object/from16 v8, v20

    .line 135
    :cond_10d
    const-string v9, "div.fixed-img img"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_12d

    .line 136
    const-string v10, "data-src"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_129

    const-string v10, "src"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_129
    move-object v9, v10

    check-cast v9, Ljava/lang/String;

    goto :goto_12e

    :cond_12d
    move-object v9, v6

    .line 139
    :goto_12e
    const-string v10, "div.header-stats strong:matches(Ongoing|Completed)"

    invoke-virtual {v3, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_13b

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_13c

    :cond_13b
    move-object v3, v6

    .line 141
    :goto_13c
    const-string v10, "/"

    const/4 v11, 0x2

    invoke-static {v1, v10, v6, v11, v6}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v12, ".html"

    invoke-static {v10, v12, v6, v11, v6}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 143
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    move-object/from16 v39, v12

    move-object v12, v1

    move-object v1, v7

    move-object v7, v3

    move v3, v14

    move-object v14, v5

    move-object/from16 v5, v39

    move-object/from16 v40, v9

    move-object v9, v8

    move-object/from16 v8, v40

    .line 147
    :goto_15f
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "/e/extend/fy.php?page="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "&wjm="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "&X-Requested-With=XMLHttpRequest&_="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 149
    sget-object v6, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v22

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$5:Ljava/lang/Object;

    move-object/from16 v6, v16

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$8:Ljava/lang/Object;

    iput v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->I$0:I

    const/4 v7, 0x2

    iput v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const-wide/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v37, 0xffe

    const/16 v38, 0x0

    move-object/from16 v36, v2

    invoke-static/range {v22 .. v38}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v4, :cond_1d6

    return-object v4

    :cond_1d6
    move-object v15, v5

    move-object v5, v13

    move-object v13, v9

    move-object v9, v1

    move-object v1, v11

    move-object v11, v8

    move-object/from16 v39, v14

    move-object v14, v6

    move-object v6, v10

    goto/16 :goto_73

    :goto_1e2
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 150
    const-string v8, "ul.chapter-list li"

    invoke-virtual {v1, v8}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    .line 152
    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_292

    .line 154
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 241
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 250
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_204
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_278

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 249
    move-object/from16 v7, v16

    check-cast v7, Lorg/jsoup/nodes/Element;

    .line 155
    const-string v0, "a"

    invoke-virtual {v7, v0}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-nez v0, :cond_220

    move-object/from16 p1, v1

    move-object/from16 p2, v6

    const/4 v0, 0x0

    goto :goto_26b

    :cond_220
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 156
    move-object v7, v10

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    move-object/from16 p1, v1

    const-string v1, "href"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 p2, v6

    const-string v6, "attr(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    .line 157
    const-string v1, "strong.chapter-title"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_255

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_255

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_256

    :cond_255
    const/4 v0, 0x0

    :goto_256
    if-nez v0, :cond_25b

    move-object/from16 v23, v20

    goto :goto_25d

    :cond_25b
    move-object/from16 v23, v0

    :goto_25d
    const/16 v27, 0xc

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v22, v7

    .line 158
    invoke-static/range {v22 .. v28}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v0

    :goto_26b
    if-eqz v0, :cond_270

    .line 249
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_270
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    const/4 v7, 0x2

    goto :goto_204

    :cond_278
    move-object/from16 p2, v6

    .line 253
    check-cast v8, Ljava/util/List;

    .line 161
    check-cast v8, Ljava/util/Collection;

    invoke-interface {v15, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    move-object v1, v9

    move-object v8, v11

    move-object v9, v13

    move-object v7, v14

    const/4 v6, 0x0

    const/4 v11, 0x2

    move-object v13, v5

    move-object v14, v10

    move-object v5, v15

    move-object/from16 v10, p2

    goto/16 :goto_15f

    .line 165
    :cond_292
    move-object v0, v10

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v0, v12}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;

    const/4 v6, 0x0

    move-object v8, v3

    move-object v12, v13

    move-object v13, v14

    move-object v14, v6

    invoke-direct/range {v8 .. v14}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x0

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->L$8:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const/4 v14, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object v10, v0

    move-object v11, v5

    move-object v12, v1

    move-object v13, v15

    move-object v15, v3

    move-object/from16 v16, v2

    invoke-static/range {v10 .. v18}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_2ce

    return-object v4

    :cond_2ce
    :goto_2ce
    return-object v1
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 173
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_36

    if-ne v3, v5, :cond_2e

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_69

    :cond_2e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_36
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 174
    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    move-object/from16 v3, p1

    invoke-static {v1, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 175
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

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

    if-ne v1, v2, :cond_69

    return-object v2

    :cond_69
    :goto_69
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 176
    const-string v2, "div.chapter-content"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_79

    const/4 v1, 0x0

    return-object v1

    .line 177
    :cond_79
    const-string v2, "img[src*=disable-blocker.jpg], script, div[align=center]"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v3, "select(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 254
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 177
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->remove()V

    goto :goto_8a

    .line 178
    :cond_9a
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

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 93
    iget v6, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    const/4 v14, 0x1

    if-eqz v6, :cond_46

    if-ne v6, v14, :cond_3e

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v3, v14

    goto/16 :goto_f5

    :cond_3e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_46
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 100
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "all"

    const-string v7, "null"

    if-eqz v4, :cond_5f

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_59

    goto :goto_5f

    :cond_59
    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    :cond_5f
    :goto_5f
    move-object v3, v6

    .line 101
    :cond_60
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_72

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_6c

    goto :goto_72

    :cond_6c
    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_73

    :cond_72
    :goto_72
    move-object v1, v6

    .line 102
    :cond_73
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_85

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_7f

    goto :goto_85

    :cond_7f
    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_87

    :cond_85
    :goto_85
    const-string v2, "newstime"

    .line 104
    :cond_87
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/list/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "-"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".html"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 105
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v14, v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v2, 0x0

    move v3, v14

    move-object v14, v2

    const-wide/16 v16, 0x3c

    move-object v2, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xefe

    const/16 v22, 0x0

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_f4

    return-object v2

    :cond_f4
    move-object v2, v0

    .line 93
    :goto_f5
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 106
    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 108
    const-string v5, "li.novel-item, div.novel-item, .novel-item"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    const-string v5, "select(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 227
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 236
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_113
    :goto_113
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_177

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 235
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 109
    const-string v7, "a[title], a[href*=\'/novel/\']"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    const/4 v8, 0x0

    if-nez v7, :cond_129

    goto :goto_171

    :cond_129
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 110
    const-string v9, "title"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    xor-int/2addr v10, v3

    if-eqz v10, :cond_140

    goto :goto_141

    :cond_140
    move-object v9, v8

    :goto_141
    if-nez v9, :cond_154

    .line 111
    const-string v9, "h4, .novel-title, .title"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_150

    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    goto :goto_151

    :cond_150
    move-object v9, v8

    :goto_151
    if-nez v9, :cond_154

    goto :goto_171

    :cond_154
    move-object v11, v9

    .line 114
    const-string v8, "href"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 116
    move-object v10, v2

    check-cast v10, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v7, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v7, v2, v6}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lorg/jsoup/nodes/Element;)V

    move-object v14, v7

    check-cast v14, Lkotlin/jvm/functions/Function1;

    const/4 v15, 0x4

    const/16 v16, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v16}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v8

    :goto_171
    if-eqz v8, :cond_113

    .line 235
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_113

    .line 240
    :cond_177
    check-cast v5, Ljava/util/List;

    .line 122
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 46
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 181
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    const-string v14, "title"

    const/4 v13, 0x0

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    if-eqz v3, :cond_6b

    if-eq v3, v11, :cond_57

    if-ne v3, v12, :cond_4f

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->I$0:I

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v5

    move-object v9, v10

    move v8, v12

    move-object/from16 v24, v14

    move v5, v3

    move-object v10, v4

    move-object v4, v15

    move-object v3, v2

    move-object v2, v6

    move v6, v11

    goto/16 :goto_193

    :cond_4f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_57
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->I$0:I

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v13, v3

    move-object v3, v4

    move-object/from16 v24, v14

    move-object v4, v15

    goto/16 :goto_107

    :cond_6b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 183
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 184
    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 186
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    .line 187
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/e/search/index.php"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    .line 189
    new-array v6, v6, [Lkotlin/Pair;

    const-string v7, "show"

    invoke-static {v7, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v13

    .line 190
    const-string v7, "tempid"

    const-string v8, "1"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v11

    .line 191
    const-string v7, "tbname"

    const-string v8, "news"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v12

    .line 192
    const-string v7, "keyboard"

    invoke-static {v7, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v7, 0x3

    aput-object v5, v6, v7

    .line 188
    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v9

    .line 186
    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$1:Ljava/lang/Object;

    iput v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->I$0:I

    iput v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v10, v16

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    const/16 v16, 0x0

    move/from16 v13, v16

    move-object/from16 v24, v14

    move/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v25, v15

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v22, 0xffde

    const/16 v23, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v3 .. v23}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v25

    if-ne v3, v4, :cond_100

    return-object v4

    :cond_100
    move-object v5, v0

    const/4 v13, 0x0

    move-object/from16 v42, v3

    move-object v3, v1

    move-object/from16 v1, v42

    .line 181
    :goto_107
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 195
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 196
    new-instance v6, Lkotlin/text/Regex;

    const-string v7, "searchid=(\\d+)"

    invoke-direct {v6, v7}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {v6, v1, v7, v8, v9}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    if-eqz v1, :cond_12e

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_12e

    const/4 v6, 0x1

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    goto :goto_130

    :cond_12e
    const/4 v6, 0x1

    move-object v10, v9

    :goto_130
    move-object v1, v5

    move-object v5, v3

    move v3, v13

    .line 199
    :goto_133
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "/e/search/result/index.php?page="

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "&searchid="

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 200
    sget-object v7, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v25

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$1:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->L$2:Ljava/lang/Object;

    iput v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->I$0:I

    iput v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const-wide/16 v34, 0x3c

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v40, 0xefe

    const/16 v41, 0x0

    move-object/from16 v39, v2

    invoke-static/range {v25 .. v41}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_18b

    return-object v4

    :cond_18b
    move-object/from16 v42, v2

    move-object v2, v1

    move-object v1, v7

    move-object v7, v5

    move v5, v3

    move-object/from16 v3, v42

    :goto_193
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 202
    const-string v11, "li.novel-item"

    invoke-virtual {v1, v11}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v11, "select(...)"

    invoke-static {v1, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 256
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .line 265
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_243

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 264
    check-cast v12, Lorg/jsoup/nodes/Element;

    .line 203
    const-string v13, "a[title]"

    invoke-virtual {v12, v13}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v13

    if-nez v13, :cond_1ca

    move-object v12, v9

    move-object/from16 v8, v24

    goto/16 :goto_239

    :cond_1ca
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 204
    move-object v14, v2

    check-cast v14, Lcom/lagradost/quicknovel/MainAPI;

    const-string v15, "href"

    invoke-virtual {v13, v15}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v8, "attr(...)"

    invoke-static {v15, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14, v15}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v8, v24

    .line 205
    invoke-virtual {v13, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    .line 206
    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_1fb

    const-string v13, "h4.novel-title"

    invoke-virtual {v12, v13}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v13

    if-eqz v13, :cond_1fa

    invoke-virtual {v13}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v13

    goto :goto_1fb

    :cond_1fa
    move-object v13, v9

    :cond_1fb
    :goto_1fb
    move-object v15, v13

    check-cast v15, Ljava/lang/String;

    if-nez v15, :cond_202

    move-object v12, v9

    goto :goto_239

    .line 209
    :cond_202
    const-string v13, "img"

    invoke-virtual {v12, v13}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v12

    if-eqz v12, :cond_225

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 210
    const-string v13, "data-src"

    invoke-virtual {v12, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v17

    if-eqz v17, :cond_221

    const-string v13, "src"

    invoke-virtual {v12, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :cond_221
    move-object v12, v13

    check-cast v12, Ljava/lang/String;

    goto :goto_226

    :cond_225
    move-object v12, v9

    .line 213
    :goto_226
    new-instance v13, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;

    invoke-direct {v13, v2, v12}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Ljava/lang/String;)V

    move-object/from16 v18, v13

    check-cast v18, Lkotlin/jvm/functions/Function1;

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v17, 0x0

    invoke-static/range {v14 .. v20}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v12

    :goto_239
    if-eqz v12, :cond_23e

    .line 264
    invoke-interface {v11, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_23e
    move-object/from16 v24, v8

    const/4 v8, 0x2

    goto/16 :goto_1b1

    :cond_243
    move-object/from16 v8, v24

    .line 268
    check-cast v11, Ljava/util/List;

    .line 218
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_260

    .line 220
    check-cast v11, Ljava/util/Collection;

    invoke-interface {v7, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v5, 0x1

    move-object v5, v7

    move-object/from16 v24, v8

    const/4 v8, 0x2

    move-object/from16 v42, v3

    move v3, v1

    move-object v1, v2

    move-object/from16 v2, v42

    goto/16 :goto_133

    :cond_260
    return-object v7
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaSpotProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider"
    f = "WuxiaSpotProvider.kt"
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
        0x1,
        0x1,
        0x1
    }
    l = {
        0x7f,
        0x95,
        0xa5
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "title",
        "author",
        "synopsis",
        "cover",
        "status",
        "bookId",
        "chapters",
        "currentPage"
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
        "L$7",
        "L$8",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WuxiaSpotProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider$load$2"
    f = "WuxiaSpotProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $status:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$author:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$cover:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$status:Ljava/lang/String;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$author:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$cover:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$status:Ljava/lang/String;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 165
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->label:I

    if-nez v0, :cond_2f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 166
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 169
    check-cast p1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$load$2;->$status:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 170
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 165
    :cond_2f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider.C02501 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaSpotProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider"
    f = "WuxiaSpotProvider.kt"
    i = {}
    l = {
        0xaf
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider.C02511 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaSpotProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider"
    f = "WuxiaSpotProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x69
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider.C02521 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaSpotProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaSpotProvider"
    f = "WuxiaSpotProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xba,
        0xc8
    }
    m = "search"
    n = {
        "this",
        "results",
        "currentPage",
        "this",
        "results",
        "searchId",
        "currentPage"
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaSpotProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nWuxiaSpotProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaSpotProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,226:1\n1#2:227\n*E\n"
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
.field final synthetic $select:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;->$select:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 116
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 6

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$loadMainPage$returnValue$1$1;->$select:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 118
    const-string v2, "data-src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_27

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_27
    check-cast v2, Ljava/lang/String;

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    .line 117
    :goto_2b
    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaSpotProvider$search$pageResults$1$1 (com.lagradost.quicknovel.providers.WuxiaSpotProvider$search$pageResults$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaSpotProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;->$cover:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 213
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaSpotProvider$search$pageResults$1$1;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
