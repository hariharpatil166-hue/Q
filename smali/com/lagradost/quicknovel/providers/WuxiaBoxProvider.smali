###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider (com.lagradost.quicknovel.providers.WuxiaBoxProvider)
.class public Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WuxiaBoxProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWuxiaBoxProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaBoxProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaBoxProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,247:1\n1603#2,9:248\n1855#2:257\n1856#2:260\n1612#2:261\n1655#2,8:262\n1603#2,9:270\n1855#2:279\n1856#2:281\n1612#2:282\n1603#2,9:283\n1855#2:292\n1856#2:294\n1612#2:295\n1855#2,2:296\n1603#2,9:298\n1855#2:307\n1856#2:309\n1612#2:310\n1#3:258\n1#3:259\n1#3:280\n1#3:293\n1#3:308\n*S KotlinDebug\n*F\n+ 1 WuxiaBoxProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaBoxProvider\n*L\n113#1:248,9\n113#1:257\n113#1:260\n113#1:261\n126#1:262,8\n159#1:270,9\n159#1:279\n159#1:281\n159#1:282\n180#1:283,9\n180#1:292\n180#1:294\n180#1:295\n198#1:296,2\n223#1:298,9\n223#1:307\n223#1:309\n223#1:310\n113#1:259\n159#1:280\n180#1:293\n223#1:308\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u000e2\u0006\u0010 \u001a\u00020!H\u0002J\u0018\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010%J\u0018\u0010&\u001a\u0004\u0018\u00010\u00102\u0006\u0010$\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010%J4\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u00082\u0008\u0010*\u001a\u0004\u0018\u00010\u00102\u0008\u0010+\u001a\u0004\u0018\u00010\u00102\u0008\u0010,\u001a\u0004\u0018\u00010\u0010H\u0096@\u00a2\u0006\u0002\u0010-J\u001c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u000e2\u0006\u0010/\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010%R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0015R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0012R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0012R\u0014\u0010\u001c\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0006\u00a8\u00060"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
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
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "document",
        "Lorg/jsoup/nodes/Document;",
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

    .line 18
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 19
    const-string v0, "WuxiaBox"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->name:Ljava/lang/String;

    .line 20
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_wuxiabox:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->iconId:I

    .line 21
    const-string v0, "https://www.wuxiabox.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->mainUrl:Ljava/lang/String;

    .line 22
    sget v0, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->iconBackgroundId:I

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->usesCloudFlareKiller:Z

    .line 24
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->hasMainPage:Z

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

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->mainCategories:Ljava/util/List;

    const/16 v2, 0x39

    .line 33
    new-array v2, v2, [Lkotlin/Pair;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v6

    .line 34
    const-string v3, "Fan-Fic"

    const-string v4, "fan-fiction"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 35
    const-string v3, "Faloo"

    const-string v4, "faloo"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v7

    .line 36
    const-string v3, "Action"

    const-string v4, "action"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v1

    .line 37
    const-string v3, "Adventure"

    const-string v4, "adventure"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    .line 38
    const-string v3, "Comedy"

    const-string v4, "comedy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    .line 39
    const-string v3, "CRomance"

    const-string v4, "contemporary-romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x6

    aput-object v3, v2, v4

    .line 40
    const-string v3, "Drama"

    const-string v4, "drama"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x7

    aput-object v3, v2, v4

    .line 41
    const-string v3, "Eastern Fantasy"

    const-string v4, "eastern-fantasy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v2, v4

    .line 42
    const-string v3, "Fantasy"

    const-string v4, "fantasy"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x9

    aput-object v3, v2, v4

    .line 43
    const-string v3, "Fantasy Romance"

    const-string v4, "fantasy-romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xa

    aput-object v3, v2, v4

    .line 44
    const-string v3, "Gender Bender"

    const-string v4, "gender-bender"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xb

    aput-object v3, v2, v4

    .line 45
    const-string v3, "Harem"

    const-string v4, "harem"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xc

    aput-object v3, v2, v4

    .line 46
    const-string v3, "Historical"

    const-string v4, "historical"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xd

    aput-object v3, v2, v4

    .line 47
    const-string v3, "Horror"

    const-string v4, "horror"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xe

    aput-object v3, v2, v4

    .line 48
    const-string v3, "Josei"

    const-string v4, "josei"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xf

    aput-object v3, v2, v4

    .line 49
    const-string v3, "Lolicon"

    const-string v4, "lolicon"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x10

    aput-object v3, v2, v4

    .line 50
    const-string v3, "Magical Realism"

    const-string v4, "magical-realism"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x11

    aput-object v3, v2, v4

    .line 51
    const-string v3, "Martial Arts"

    const-string v4, "martial-arts"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x12

    aput-object v3, v2, v4

    .line 52
    const-string v3, "Mecha"

    const-string v4, "mecha"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x13

    aput-object v3, v2, v4

    .line 53
    const-string v3, "Mystery"

    const-string v4, "mystery"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x14

    aput-object v3, v2, v4

    .line 54
    const-string v3, "Psychological"

    const-string v4, "psychological"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x15

    aput-object v3, v2, v4

    .line 55
    const-string v3, "Romance"

    const-string v4, "romance"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x16

    aput-object v3, v2, v4

    .line 56
    const-string v3, "School Life"

    const-string v4, "school-life"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x17

    aput-object v3, v2, v4

    .line 57
    const-string v3, "sci-fi"

    const-string v4, "Sci-fi"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x18

    aput-object v3, v2, v5

    .line 58
    const-string v3, "Seinen"

    const-string v5, "seinen"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x19

    aput-object v3, v2, v5

    .line 59
    const-string v3, "Shoujo"

    const-string v5, "shoujo"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1a

    aput-object v3, v2, v5

    .line 60
    const-string v3, "Shounen"

    const-string v5, "shounen"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1b

    aput-object v3, v2, v5

    .line 61
    const-string v3, "Shounen Ai"

    const-string v5, "shounen-ai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1c

    aput-object v3, v2, v5

    .line 62
    const-string v3, "Slice of Life"

    const-string v5, "slice-of-life"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1d

    aput-object v3, v2, v5

    .line 63
    const-string v3, "Sports"

    const-string v5, "sports"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1e

    aput-object v3, v2, v5

    .line 64
    const-string v3, "Supernatural"

    const-string v5, "supernatural"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x1f

    aput-object v3, v2, v5

    .line 65
    const-string v3, "Tragedy"

    const-string v5, "tragedy"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x20

    aput-object v3, v2, v5

    .line 66
    const-string v3, "Video Games"

    const-string v5, "video-games"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x21

    aput-object v3, v2, v5

    .line 67
    const-string v3, "Wuxia"

    const-string v5, "wuxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x22

    aput-object v3, v2, v5

    .line 68
    const-string v3, "Xianxia"

    const-string v5, "xianxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x23

    aput-object v3, v2, v5

    .line 69
    const-string v3, "Xuanhuan"

    const-string v5, "xuanhuan"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x24

    aput-object v3, v2, v5

    .line 70
    const-string v3, "Yaoi"

    const-string v5, "yaoi"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x25

    aput-object v3, v2, v5

    .line 71
    const-string v3, "Two-D"

    const-string v5, "two-dimensional"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x26

    aput-object v3, v2, v5

    .line 72
    const-string v3, "Erciyuan"

    const-string v5, "erciyuan"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x27

    aput-object v3, v2, v5

    .line 73
    const-string v3, "Game"

    const-string v5, "game"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x28

    aput-object v3, v2, v5

    .line 74
    const-string v3, "Military"

    const-string v5, "military"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x29

    aput-object v3, v2, v5

    .line 75
    const-string v3, "Urban Life"

    const-string v5, "urban-life"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2a

    aput-object v3, v2, v5

    .line 76
    const-string v3, "Yuri"

    const-string v5, "yuri"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2b

    aput-object v3, v2, v5

    .line 77
    const-string v3, "Chinese"

    const-string v5, "chinese"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2c

    aput-object v3, v2, v5

    .line 78
    const-string v3, "Japanese"

    const-string v5, "japanese"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2d

    aput-object v3, v2, v5

    .line 79
    const-string v3, "Hentai"

    const-string v5, "hentai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2e

    aput-object v3, v2, v5

    .line 80
    const-string v3, "Isekai"

    const-string v5, "isekai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x2f

    aput-object v3, v2, v5

    .line 81
    const-string v3, "Magic"

    const-string v5, "magic"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x30

    aput-object v3, v2, v5

    .line 82
    const-string v3, "Shoujo Ai"

    const-string v5, "shoujo-ai"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x31

    aput-object v3, v2, v5

    .line 83
    const-string v3, "Urban"

    const-string v5, "urban"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x32

    aput-object v3, v2, v5

    .line 84
    const-string v3, "VR"

    const-string v5, "virtual-reality"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x33

    aput-object v3, v2, v5

    .line 85
    const-string v3, "Wuxia Xianxia"

    const-string v5, "wuxia_xianxia"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x34

    aput-object v3, v2, v5

    .line 86
    const-string v3, "Official"

    const-string v5, "official_circles"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v5, 0x35

    aput-object v3, v2, v5

    .line 87
    const-string v3, "science_fiction"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x36

    aput-object v3, v2, v4

    .line 88
    const-string v3, "Thriller"

    const-string v4, "suspense_thriller"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x37

    aput-object v3, v2, v4

    .line 89
    const-string v3, "Travel Through Time"

    const-string v4, "travel_through_time"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x38

    aput-object v3, v2, v4

    .line 32
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->tags:Ljava/util/List;

    .line 92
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

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getRelated(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            ")",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;"
        }
    .end annotation

    .line 180
    const-string v0, "div.section-body > ul.novel-list > li"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    const-string v0, "select(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 283
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 292
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 291
    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 181
    const-string v2, "a"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    const-string v4, "href"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    goto :goto_36

    :cond_35
    move-object v6, v3

    :goto_36
    if-nez v6, :cond_39

    goto :goto_63

    :cond_39
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 182
    const-string v2, "h5"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_4a

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    goto :goto_4b

    :cond_4a
    move-object v5, v3

    :goto_4b
    if-nez v5, :cond_4e

    goto :goto_63

    :cond_4e
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 183
    move-object v4, p0

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;

    invoke-direct {v2, p0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Element;)V

    move-object v8, v2

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v10}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v3

    :goto_63
    if-eqz v3, :cond_18

    .line 291
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 295
    :cond_69
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method static synthetic load$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 46
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 131
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    const-string v20, ""

    const/4 v15, 0x3

    const/4 v14, 0x1

    const/4 v12, 0x2

    if-eqz v3, :cond_91

    if-eq v3, v14, :cond_7d

    if-eq v3, v12, :cond_3f

    if-ne v3, v15, :cond_37

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2da

    :cond_37
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    iget v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->I$0:I

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$9:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$8:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v11, Lorg/jsoup/nodes/Document;

    iget-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v13, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v3

    move-object v3, v6

    move-object/from16 v23, v10

    move/from16 v21, v14

    const/4 v6, 0x2

    move-object v10, v7

    move-object/from16 v39, v11

    move-object v11, v8

    move-object v8, v9

    move-object v9, v13

    move-object/from16 v13, v39

    goto/16 :goto_1f0

    :cond_7d
    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v14

    move-object/from16 v39, v1

    move-object v1, v0

    move-object v0, v3

    move-object/from16 v3, v39

    goto :goto_ca

    :cond_91
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 132
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$1:Ljava/lang/Object;

    iput v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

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

    if-ne v3, v4, :cond_ca

    return-object v4

    :cond_ca
    :goto_ca
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 134
    const-string v5, "h1.novel-title"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_dd

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v13

    goto :goto_de

    :cond_dd
    const/4 v13, 0x0

    :goto_de
    if-nez v13, :cond_e2

    const/4 v5, 0x0

    return-object v5

    :cond_e2
    const/4 v5, 0x0

    .line 135
    const-string v6, "div.author [itemprop=author]"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_f0

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_f1

    :cond_f0
    move-object v6, v5

    .line 136
    :goto_f1
    const-string v7, "meta[itemprop=description]"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_101

    const-string v8, "content"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_113

    .line 137
    :cond_101
    const-string v7, "div.summary, div.desc, #intro"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_10e

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    goto :goto_10f

    :cond_10e
    move-object v7, v5

    :goto_10f
    if-nez v7, :cond_113

    move-object/from16 v7, v20

    .line 140
    :cond_113
    const-string v8, "div.fixed-img img"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_133

    .line 141
    const-string v9, "data-src"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_12f

    const-string v9, "src"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_12f
    move-object v8, v9

    check-cast v8, Ljava/lang/String;

    goto :goto_134

    :cond_133
    move-object v8, v5

    .line 144
    :goto_134
    const-string v9, "div.header-stats strong:matches(Ongoing|Completed)"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_141

    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    goto :goto_142

    :cond_141
    move-object v9, v5

    .line 146
    :goto_142
    const-string v10, "/"

    const/4 v11, 0x2

    invoke-static {v1, v10, v5, v11, v5}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v12, ".html"

    invoke-static {v10, v12, v5, v11, v5}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 148
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    move/from16 v39, v14

    move-object v14, v0

    move/from16 v0, v39

    move-object/from16 v40, v12

    move-object v12, v1

    move-object v1, v3

    move-object/from16 v3, v40

    move-object/from16 v41, v9

    move-object v9, v6

    move-object/from16 v6, v41

    move-object/from16 v42, v8

    move-object v8, v7

    move-object/from16 v7, v42

    .line 152
    :goto_16c
    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "/e/extend/fy.php?page="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "&wjm="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "&X-Requested-With=XMLHttpRequest&_="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 154
    sget-object v5, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v22

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$6:Ljava/lang/Object;

    move-object/from16 v5, v16

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$9:Ljava/lang/Object;

    iput v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->I$0:I

    const/4 v6, 0x2

    iput v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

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

    if-ne v11, v4, :cond_1e5

    return-object v4

    :cond_1e5
    move-object v15, v3

    move-object v3, v5

    move-object v5, v10

    move-object/from16 v23, v13

    move-object v13, v1

    move-object v10, v7

    move-object v1, v11

    move-object v11, v8

    move-object v8, v9

    move-object v9, v14

    :goto_1f0
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 155
    const-string v7, "ul.chapter-list li"

    invoke-virtual {v1, v7}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    .line 157
    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_29c

    .line 159
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 270
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 279
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_212
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_282

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 278
    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 160
    const-string v6, "a"

    invoke-virtual {v14, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-nez v6, :cond_22c

    move-object/from16 p0, v1

    move-object/from16 p1, v5

    const/4 v1, 0x0

    goto :goto_277

    :cond_22c
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 161
    move-object v14, v9

    check-cast v14, Lcom/lagradost/quicknovel/MainAPI;

    move-object/from16 p0, v1

    const-string v1, "href"

    invoke-virtual {v6, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 p1, v5

    const-string v5, "attr(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    .line 162
    const-string v1, "strong.chapter-title"

    invoke-virtual {v6, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_261

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_261

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_262

    :cond_261
    const/4 v1, 0x0

    :goto_262
    if-nez v1, :cond_267

    move-object/from16 v25, v20

    goto :goto_269

    :cond_267
    move-object/from16 v25, v1

    :goto_269
    const/16 v29, 0xc

    const/16 v30, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v14

    .line 163
    invoke-static/range {v24 .. v30}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v1

    :goto_277
    if-eqz v1, :cond_27c

    .line 278
    invoke-interface {v7, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_27c
    move-object/from16 v1, p0

    move-object/from16 v5, p1

    const/4 v6, 0x2

    goto :goto_212

    :cond_282
    move-object/from16 p1, v5

    .line 282
    check-cast v7, Ljava/util/List;

    .line 166
    check-cast v7, Ljava/util/Collection;

    invoke-interface {v15, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v0, v0, 0x1

    move-object v6, v3

    move-object v14, v9

    move-object v7, v10

    move-object v1, v13

    move-object v3, v15

    move-object/from16 v13, v23

    const/4 v5, 0x0

    move-object/from16 v10, p1

    move-object v9, v8

    move-object v8, v11

    const/4 v11, 0x2

    goto/16 :goto_16c

    .line 170
    :cond_29c
    move-object v0, v9

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v0, v12}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    new-instance v1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;

    const/4 v14, 0x0

    move-object v7, v1

    move-object v12, v3

    invoke-direct/range {v7 .. v14}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v27, v1

    check-cast v27, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->L$9:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    const/16 v26, 0x0

    const/16 v29, 0x8

    const/16 v30, 0x0

    move-object/from16 v22, v0

    move-object/from16 v25, v15

    move-object/from16 v28, v2

    invoke-static/range {v22 .. v30}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_2da

    return-object v4

    :cond_2da
    :goto_2da
    return-object v1
.end method

.method static synthetic loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 194
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_36

    if-ne v3, v5, :cond_2e

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_66

    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_36
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 195
    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    move-object/from16 v1, p1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 196
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v1, v15

    move v15, v0

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_65

    return-object v1

    :cond_65
    move-object v1, v0

    :goto_66
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 197
    const-string v1, "div.chapter-content"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-nez v0, :cond_76

    const/4 v0, 0x0

    return-object v0

    .line 198
    :cond_76
    const-string v1, "img[src*=disable-blocker.jpg], script, div[align=center]"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v2, "select(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 296
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_87
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_97

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 198
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->remove()V

    goto :goto_87

    .line 199
    :cond_97
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "I",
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

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    instance-of v6, v5, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;

    if-eqz v6, :cond_20

    move-object v6, v5

    check-cast v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;

    iget v7, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    const/high16 v8, -0x80000000

    and-int/2addr v7, v8

    if-eqz v7, :cond_20

    iget v5, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    sub-int/2addr v5, v8

    iput v5, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    goto :goto_25

    :cond_20
    new-instance v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;

    invoke-direct {v6, v0, v5}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V

    :goto_25
    iget-object v5, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 94
    iget v7, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    const/4 v15, 0x1

    if-eqz v7, :cond_4d

    if-ne v7, v15, :cond_45

    iget-object v0, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v3, v15

    move-object/from16 v24, v1

    move-object v1, v0

    move-object/from16 v0, v24

    goto/16 :goto_138

    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 100
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    const-string v7, "All"

    const-string v9, "null"

    const-string v10, "all"

    if-eqz v5, :cond_6e

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_62

    goto :goto_6e

    :cond_62
    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6e

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    :cond_6e
    :goto_6e
    move-object v4, v10

    .line 101
    :cond_6f
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_87

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_7b

    goto :goto_87

    :cond_7b
    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_87

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_88

    :cond_87
    :goto_87
    move-object v2, v10

    .line 102
    :cond_88
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    const-string v7, "newstime"

    if-eqz v5, :cond_9c

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_96

    goto :goto_9c

    :cond_96
    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9d

    :cond_9c
    :goto_9c
    move-object v3, v7

    .line 104
    :cond_9d
    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v9, ".html"

    if-eqz v5, :cond_d1

    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d1

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d1

    .line 105
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/list/all/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_10c

    .line 107
    :cond_d1
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/list/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "-"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 110
    :goto_10c
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v7

    iput-object v0, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v15, v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v2, 0x0

    move v3, v15

    move-object v15, v2

    const-wide/16 v16, 0x3c

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0xefe

    const/16 v23, 0x0

    move-object v2, v8

    move-object v8, v1

    move-object/from16 v21, v6

    invoke-static/range {v7 .. v23}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v2, :cond_138

    return-object v2

    .line 94
    :cond_138
    :goto_138
    check-cast v5, Lcom/lagradost/nicehttp/NiceResponse;

    .line 111
    invoke-virtual {v5}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 113
    const-string v4, "li.novel-item, div.novel-item, .novel-item, ul.novel-list > li"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v4, "select(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 248
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 257
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_156
    :goto_156
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 256
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 114
    const-string v6, "a[title], a[href*=\'/novel/\']"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v6, :cond_16c

    goto :goto_1b3

    :cond_16c
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 115
    const-string v8, "title"

    invoke-virtual {v6, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    xor-int/2addr v9, v3

    if-eqz v9, :cond_183

    goto :goto_184

    :cond_183
    move-object v8, v7

    :goto_184
    if-nez v8, :cond_197

    .line 116
    const-string v8, "h4, .novel-title, .title, h5"

    invoke-virtual {v6, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_193

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    goto :goto_194

    :cond_193
    move-object v8, v7

    :goto_194
    if-nez v8, :cond_197

    goto :goto_1b3

    :cond_197
    move-object v10, v8

    .line 119
    const-string v7, "href"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 121
    move-object v9, v0

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v6, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v6, v0, v5}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Element;)V

    move-object v13, v6

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_1b3
    if-eqz v7, :cond_156

    .line 256
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_156

    .line 261
    :cond_1b9
    check-cast v4, Ljava/util/List;

    .line 248
    check-cast v4, Ljava/lang/Iterable;

    .line 262
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 263
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 264
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1cb
    :goto_1cb
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1e6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 265
    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/SearchResponse;

    .line 126
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v5

    .line 266
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1cb

    .line 267
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1cb

    .line 269
    :cond_1e6
    check-cast v2, Ljava/util/List;

    .line 128
    new-instance v0, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v0, v1, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method static synthetic search$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 202
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    const-string v14, "title"

    const/4 v13, 0x0

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    if-eqz v3, :cond_6a

    if-eq v3, v11, :cond_56

    if-ne v3, v12, :cond_4e

    iget v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->I$0:I

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v3

    move-object v9, v5

    move-object v8, v10

    move v5, v11

    move v7, v12

    move-object/from16 v26, v14

    move-object v3, v2

    move-object v2, v4

    move-object v4, v15

    goto/16 :goto_18d

    :cond_4e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_56
    iget v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->I$0:I

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v13, v0

    move-object v0, v4

    move-object/from16 v26, v14

    move-object v4, v15

    goto/16 :goto_105

    :cond_6a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 204
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 205
    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 207
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    .line 208
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getMainUrl()Ljava/lang/String;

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

    .line 210
    new-array v6, v6, [Lkotlin/Pair;

    const-string v7, "show"

    invoke-static {v7, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v13

    .line 211
    const-string v7, "tempid"

    const-string v8, "1"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v11

    .line 212
    const-string v7, "tbname"

    const-string v8, "news"

    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v12

    .line 213
    const-string v7, "keyboard"

    invoke-static {v7, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v7, 0x3

    aput-object v5, v6, v7

    .line 209
    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v9

    .line 207
    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$1:Ljava/lang/Object;

    iput v13, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->I$0:I

    iput v11, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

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

    move-object/from16 v26, v14

    move/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v27, v15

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

    move-object/from16 v4, v27

    if-ne v3, v4, :cond_ff

    return-object v4

    :cond_ff
    const/4 v13, 0x0

    move-object/from16 v28, v3

    move-object v3, v1

    move-object/from16 v1, v28

    .line 202
    :goto_105
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 216
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getUrl()Ljava/lang/String;

    move-result-object v1

    .line 217
    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "searchid=(\\d+)"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v5, v1, v6, v7, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v1

    if-eqz v1, :cond_12c

    invoke-interface {v1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_12c

    const/4 v5, 0x1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/String;

    goto :goto_12e

    :cond_12c
    const/4 v5, 0x1

    move-object v10, v8

    :goto_12e
    move-object v6, v0

    move-object v1, v3

    move-object v3, v10

    move v0, v13

    .line 220
    :goto_132
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/e/search/result/index.php?page="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "&searchid="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 221
    sget-object v9, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v9}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v9

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->L$2:Ljava/lang/Object;

    iput v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->I$0:I

    iput v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x3c

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0xefe

    const/16 v25, 0x0

    move-object/from16 v23, v2

    invoke-static/range {v9 .. v25}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_185

    return-object v4

    :cond_185
    move-object/from16 v28, v2

    move-object v2, v1

    move-object v1, v9

    move-object v9, v6

    move-object v6, v3

    move-object/from16 v3, v28

    :goto_18d
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 223
    const-string v10, "li.novel-item"

    invoke-virtual {v1, v10}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v10, "select(...)"

    invoke-static {v1, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 298
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .line 307
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1ab
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_23f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 306
    check-cast v11, Lorg/jsoup/nodes/Element;

    .line 224
    const-string v12, "a[title]"

    invoke-virtual {v11, v12}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v12

    if-nez v12, :cond_1c4

    move-object v11, v8

    move-object/from16 v7, v26

    goto/16 :goto_235

    :cond_1c4
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 225
    move-object v13, v9

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    const-string v14, "href"

    invoke-virtual {v12, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "attr(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13, v14}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v14, v26

    .line 226
    invoke-virtual {v12, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    .line 227
    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_1f5

    const-string v12, "h4.novel-title"

    invoke-virtual {v11, v12}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v12

    if-eqz v12, :cond_1f4

    invoke-virtual {v12}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v12

    goto :goto_1f5

    :cond_1f4
    move-object v12, v8

    :cond_1f5
    :goto_1f5
    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_1fc

    move-object v11, v8

    move-object v7, v14

    goto :goto_235

    .line 230
    :cond_1fc
    const-string v7, "img"

    invoke-virtual {v11, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_21f

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 231
    const-string v11, "data-src"

    invoke-virtual {v7, v11}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_21b

    const-string v11, "src"

    invoke-virtual {v7, v11}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_21b
    move-object v7, v11

    check-cast v7, Ljava/lang/String;

    goto :goto_220

    :cond_21f
    move-object v7, v8

    .line 234
    :goto_220
    new-instance v11, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;

    invoke-direct {v11, v9, v7}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;)V

    move-object/from16 v17, v11

    check-cast v17, Lkotlin/jvm/functions/Function1;

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v16, 0x0

    move-object v7, v14

    move-object v14, v12

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v11

    :goto_235
    if-eqz v11, :cond_23a

    .line 306
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_23a
    move-object/from16 v26, v7

    const/4 v7, 0x2

    goto/16 :goto_1ab

    :cond_23f
    move-object/from16 v7, v26

    .line 310
    check-cast v10, Ljava/util/List;

    .line 239
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_258

    .line 241
    check-cast v10, Ljava/util/Collection;

    invoke-interface {v2, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/2addr v0, v5

    move-object v1, v2

    move-object v2, v3

    move-object v3, v6

    move-object/from16 v26, v7

    move-object v6, v9

    const/4 v7, 0x2

    goto/16 :goto_132

    :cond_258
    return-object v2
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 24
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 22
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 20
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->iconId:I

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->name:Ljava/lang/String;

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

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->orderBys:Ljava/util/List;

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

    .line 32
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->usesCloudFlareKiller:Z

    return v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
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

    invoke-static/range {p0 .. p5}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaBoxProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaBoxProvider"
    f = "WuxiaBoxProvider.kt"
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
        0x1,
        0x1
    }
    l = {
        0x84,
        0x9a,
        0xaa
    }
    m = "load$suspendImpl"
    n = {
        "$this",
        "url",
        "$this",
        "url",
        "document",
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
        "L$9",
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

.field L$9:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WuxiaBoxProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaBoxProvider$load$2"
    f = "WuxiaBoxProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field final synthetic $status:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/jsoup/nodes/Document;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$author:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$cover:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$status:Ljava/lang/String;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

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

    new-instance v8, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$author:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$cover:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$status:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 170
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->label:I

    if-nez v0, :cond_3b

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 171
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 174
    move-object v0, p1

    check-cast v0, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$status:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 175
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->access$getRelated(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 176
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 170
    :cond_3b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider.C02381 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaBoxProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaBoxProvider"
    f = "WuxiaBoxProvider.kt"
    i = {}
    l = {
        0xc4
    }
    m = "loadHtml$suspendImpl"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider.C02391 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaBoxProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaBoxProvider"
    f = "WuxiaBoxProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x6e
    }
    m = "loadMainPage$suspendImpl"
    n = {
        "$this",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider.C02401 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaBoxProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaBoxProvider"
    f = "WuxiaBoxProvider.kt"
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
        0xcf,
        0xdd
    }
    m = "search$suspendImpl"
    n = {
        "$this",
        "results",
        "currentPage",
        "$this",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider$getRelated$1$1 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$getRelated$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaBoxProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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
.field final synthetic $element:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 183
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    .line 188
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "data-src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 187
    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaBoxProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nWuxiaBoxProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaBoxProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,247:1\n1#2:248\n*E\n"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;->$select:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 121
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 6

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$loadMainPage$returnValue$1$1;->$select:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 123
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

    .line 122
    :goto_2b
    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaBoxProvider$search$pageResults$1$1 (com.lagradost.quicknovel.providers.WuxiaBoxProvider$search$pageResults$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaBoxProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;->$cover:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 234
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider$search$pageResults$1$1;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
