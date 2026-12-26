###### Class com.lagradost.quicknovel.providers.NovelarrowProvider (com.lagradost.quicknovel.providers.NovelarrowProvider)
.class public final Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;,
        Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNovelarrowProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelarrowProvider.kt\ncom/lagradost/quicknovel/providers/NovelarrowProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,329:1\n1603#2,9:330\n1855#2:339\n1856#2:341\n1612#2:342\n1603#2,9:343\n1855#2:352\n1856#2:354\n1612#2:355\n1603#2,9:356\n1855#2:365\n1856#2:367\n1612#2:368\n1603#2,9:369\n1855#2:378\n1856#2:380\n1612#2:381\n1603#2,9:382\n1855#2:391\n1856#2:393\n1612#2:394\n1603#2,9:395\n1855#2:404\n1856#2:406\n1612#2:407\n1#3:340\n1#3:353\n1#3:366\n1#3:379\n1#3:392\n1#3:405\n*S KotlinDebug\n*F\n+ 1 NovelarrowProvider.kt\ncom/lagradost/quicknovel/providers/NovelarrowProvider\n*L\n118#1:330,9\n118#1:339\n118#1:341\n118#1:342\n131#1:343,9\n131#1:352\n131#1:354\n131#1:355\n158#1:356,9\n158#1:365\n158#1:367\n158#1:368\n193#1:369,9\n193#1:378\n193#1:380\n193#1:381\n214#1:382,9\n214#1:391\n214#1:393\n214#1:394\n268#1:395,9\n268#1:404\n268#1:406\n268#1:407\n118#1:340\n131#1:353\n158#1:366\n193#1:379\n214#1:392\n268#1:405\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0018\u00002\u00020\u0001:\n<=>?@ABCDEB\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010#\u001a\u0008\u0012\u0004\u0012\u00020$0\u000e2\u0006\u0010%\u001a\u00020\u0010H\u0082@\u00a2\u0006\u0002\u0010&J\u0016\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020(0\u000e2\u0006\u0010)\u001a\u00020*H\u0002J\u0018\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010-\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010&J\u0018\u0010.\u001a\u0004\u0018\u00010\u00102\u0006\u0010-\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010&J4\u0010/\u001a\u0002002\u0006\u00101\u001a\u00020\n2\u0008\u00102\u001a\u0004\u0018\u00010\u00102\u0008\u00103\u001a\u0004\u0018\u00010\u00102\u0008\u00104\u001a\u0004\u0018\u00010\u0010H\u0096@\u00a2\u0006\u0002\u00105J,\u00106\u001a\u0008\u0012\u0004\u0012\u0002070\u000e2\u0006\u0010-\u001a\u00020\u00102\u0006\u00101\u001a\u00020\n2\u0006\u00108\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00109J\u001c\u0010:\u001a\u0008\u0012\u0004\u0012\u00020(0\u000e2\u0006\u0010;\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010&R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR&\u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\u001c\u001a\u0004\u0008\u0019\u0010\u001aR\u0014\u0010\u001d\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0015R&\u0010\u001f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u000f0\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0012R\u0014\u0010!\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u0006\u00a8\u0006F"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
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
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "",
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
        "tags",
        "getTags",
        "usesCloudFlareKiller",
        "getUsesCloudFlareKiller",
        "getChapters",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "slug",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "dc",
        "Lorg/jsoup/nodes/Document;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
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
        "ChapterInfo",
        "ChapterItemWrapper",
        "ChapterResponse",
        "ChaptersResponse",
        "ChaptersResponseNested",
        "DisqusUser",
        "MainPageResponse",
        "NovelInfo",
        "ReviewItem",
        "ReviewResponse",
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

.field private final hasReviews:Z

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
    .registers 12

    .line 22
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 23
    const-string v0, "Novel Arrow"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->name:Ljava/lang/String;

    .line 24
    const-string v0, "https://novelarrow.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->hasMainPage:Z

    .line 26
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->usesCloudFlareKiller:Z

    .line 27
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_novelarrow:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->iconId:I

    .line 28
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->hasReviews:Z

    .line 30
    sget-object v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mapper$delegate:Lkotlin/Lazy;

    const/4 v1, 0x6

    .line 36
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "Popular this week"

    const-string v4, "POPULAR"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 37
    const-string v3, "Last updated"

    const-string v5, ""

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 38
    const-string v3, "Recently added"

    const-string v6, "NEW"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    .line 39
    const-string v3, "Top (most viewed)"

    const-string v7, "ALL_TIME"

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v7, 0x3

    aput-object v3, v2, v7

    .line 40
    const-string v3, "Top rated"

    const-string v8, "RATING"

    invoke-static {v3, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v8, 0x4

    aput-object v3, v2, v8

    .line 41
    const-string v3, "Most chapters"

    const-string v9, "CHAPTERS"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v9, 0x5

    aput-object v3, v2, v9

    .line 35
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mainCategories:Ljava/util/List;

    .line 44
    const-string v2, "All"

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    const/16 v3, 0x38

    .line 45
    new-array v3, v3, [Lkotlin/Pair;

    const-string v5, "Action"

    const-string v10, "action"

    invoke-static {v5, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v3, v4

    .line 46
    const-string v4, "Adult"

    const-string v5, "adult"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v0

    .line 47
    const-string v0, "Adventure"

    const-string v4, "adventure"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v3, v6

    .line 48
    const-string v0, "Adventurei"

    const-string v4, "adventurei"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v3, v7

    .line 49
    const-string v0, "Anime & Comics"

    const-string v4, "anime & comics"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v3, v8

    .line 50
    const-string v0, "Comedy"

    const-string v4, "comedy"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v3, v9

    .line 51
    const-string v0, "Drama"

    const-string v4, "drama"

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v3, v1

    .line 52
    const-string v0, "Eastern"

    const-string v1, "eastern"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, v3, v1

    .line 53
    const-string v0, "Ecchi"

    const-string v1, "ecchi"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, v3, v1

    .line 54
    const-string v0, "Fan-fiction"

    const-string v1, "fan-fiction"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x9

    aput-object v0, v3, v1

    .line 55
    const-string v0, "Fantasy"

    const-string v1, "fantasy"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xa

    aput-object v0, v3, v1

    .line 56
    const-string v0, "Game"

    const-string v1, "game"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xb

    aput-object v0, v3, v1

    .line 57
    const-string v0, "Gender Bender"

    const-string v1, "gender bender"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xc

    aput-object v0, v3, v1

    .line 58
    const-string v0, "Harem"

    const-string v1, "harem"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xd

    aput-object v0, v3, v1

    .line 59
    const-string v0, "Historical"

    const-string v1, "historical"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xe

    aput-object v0, v3, v1

    .line 60
    const-string v0, "Horror"

    const-string v1, "horror"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xf

    aput-object v0, v3, v1

    .line 61
    const-string v0, "Isekai"

    const-string v1, "isekai"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x10

    aput-object v0, v3, v1

    .line 62
    const-string v0, "Josei"

    const-string v1, "josei"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x11

    aput-object v0, v3, v1

    .line 63
    const-string v0, "LGBT+"

    const-string v1, "lgbt+"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x12

    aput-object v0, v3, v1

    .line 64
    const-string v0, "LitRPG"

    const-string v1, "litrpg"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x13

    aput-object v0, v3, v1

    .line 65
    const-string v0, "Magic"

    const-string v1, "magic"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x14

    aput-object v0, v3, v1

    .line 66
    const-string v0, "Magical Realism"

    const-string v1, "magical realism"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x15

    aput-object v0, v3, v1

    .line 67
    const-string v0, "Martial Arts"

    const-string v1, "martial arts"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x16

    aput-object v0, v3, v1

    .line 68
    const-string v0, "Mature"

    const-string v1, "mature"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x17

    aput-object v0, v3, v1

    .line 69
    const-string v0, "Mecha"

    const-string v1, "mecha"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x18

    aput-object v0, v3, v1

    .line 70
    const-string v0, "Military"

    const-string v1, "military"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x19

    aput-object v0, v3, v1

    .line 71
    const-string v0, "Modern Life"

    const-string v1, "modern life"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1a

    aput-object v0, v3, v1

    .line 72
    const-string v0, "Mystery"

    const-string v1, "mystery"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1b

    aput-object v0, v3, v1

    .line 73
    const-string v0, "Other"

    const-string v1, "other"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1c

    aput-object v0, v3, v1

    .line 74
    const-string v0, "Psychological"

    const-string v1, "psychological"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1d

    aput-object v0, v3, v1

    .line 75
    const-string v0, "Realistic"

    const-string v1, "realistic"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1e

    aput-object v0, v3, v1

    .line 76
    const-string v0, "Reincarnation"

    const-string v1, "reincarnation"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1f

    aput-object v0, v3, v1

    .line 77
    const-string v0, "Romance"

    const-string v1, "romance"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x20

    aput-object v0, v3, v1

    .line 78
    const-string v0, "Romancel"

    const-string v1, "romancel"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x21

    aput-object v0, v3, v1

    .line 79
    const-string v0, "School Life"

    const-string v1, "school life"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x22

    aput-object v0, v3, v1

    .line 80
    const-string v0, "Sci-Fi"

    const-string v1, "sci-fi"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x23

    aput-object v0, v3, v1

    .line 81
    const-string v0, "Seinen"

    const-string v1, "seinen"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x24

    aput-object v0, v3, v1

    .line 82
    const-string v0, "Shoujo"

    const-string v1, "shoujo"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x25

    aput-object v0, v3, v1

    .line 83
    const-string v0, "Shoujo Ai"

    const-string v1, "shoujo ai"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x26

    aput-object v0, v3, v1

    .line 84
    const-string v0, "Shounen"

    const-string v1, "shounen"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x27

    aput-object v0, v3, v1

    .line 85
    const-string v0, "Shounen Ai"

    const-string v1, "shounen ai"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x28

    aput-object v0, v3, v1

    .line 86
    const-string v0, "Slice of Life"

    const-string v1, "slice of life"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x29

    aput-object v0, v3, v1

    .line 87
    const-string v0, "Smut"

    const-string v1, "smut"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2a

    aput-object v0, v3, v1

    .line 88
    const-string v0, "Sports"

    const-string v1, "sports"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2b

    aput-object v0, v3, v1

    .line 89
    const-string v0, "Supernatural"

    const-string v1, "supernatural"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2c

    aput-object v0, v3, v1

    .line 90
    const-string v0, "System"

    const-string v1, "system"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2d

    aput-object v0, v3, v1

    .line 91
    const-string v0, "Thriller"

    const-string v1, "thriller"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2e

    aput-object v0, v3, v1

    .line 92
    const-string v0, "Tragedy"

    const-string v1, "tragedy"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2f

    aput-object v0, v3, v1

    .line 93
    const-string v0, "Urban"

    const-string v1, "urban"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x30

    aput-object v0, v3, v1

    .line 94
    const-string v0, "Video Games"

    const-string v1, "video games"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x31

    aput-object v0, v3, v1

    .line 95
    const-string v0, "War"

    const-string v1, "war"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x32

    aput-object v0, v3, v1

    .line 96
    const-string v0, "Wuxia"

    const-string v1, "wuxia"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x33

    aput-object v0, v3, v1

    .line 97
    const-string v0, "Xianxia"

    const-string v1, "xianxia"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x34

    aput-object v0, v3, v1

    .line 98
    const-string v0, "Xuanhuan"

    const-string v1, "xuanhuan"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x35

    aput-object v0, v3, v1

    .line 99
    const-string v0, "Yaoi"

    const-string v1, "yaoi"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x36

    aput-object v0, v3, v1

    .line 100
    const-string v0, "Yuri"

    const-string v1, "yuri"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x37

    aput-object v0, v3, v1

    .line 44
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->tags:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getChapters(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getChapters(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getRelated(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 2

    .line 22
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final getChapters(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 143
    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    const/4 v13, 0x1

    if-eqz v4, :cond_40

    if-ne v4, v13, :cond_38

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_94

    :cond_38
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_40
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 144
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/api-web/novels/"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/chapters?sort=asc"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->L$1:Ljava/lang/Object;

    iput v13, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move v2, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object v2, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_92

    return-object v2

    :cond_92
    move-object v2, v3

    move-object v3, v0

    .line 143
    :goto_94
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 147
    :try_start_96
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v5

    const-class v6, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

    invoke-virtual {v4, v5, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

    .line 148
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->getItems()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_d9

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_b0} :catch_b1

    goto :goto_d9

    .line 151
    :catch_b1
    :try_start_b1
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    const-class v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

    invoke-virtual {v4, v2, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

    .line 152
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->getItems()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_cf

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_d8

    :cond_cf
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_d3} :catch_d4

    goto :goto_d8

    .line 154
    :catch_d4
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_d8
    :goto_d8
    move-object v4, v2

    .line 158
    :cond_d9
    :goto_d9
    check-cast v4, Ljava/lang/Iterable;

    .line 356
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 365
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e6
    :goto_e6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_156

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 364
    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    .line 159
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->getPremium()Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const/4 v8, 0x0

    if-nez v6, :cond_150

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->getPlatinum()Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_111

    goto :goto_150

    .line 160
    :cond_111
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->getChapterName()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_118

    goto :goto_150

    .line 161
    :cond_118
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->getChapterId()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_11f

    goto :goto_150

    .line 162
    :cond_11f
    move-object v9, v3

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    .line 164
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/chapter/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 162
    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v8

    :cond_150
    :goto_150
    if-eqz v8, :cond_e6

    .line 364
    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e6

    .line 368
    :cond_156
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 14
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

    .line 193
    const-string v0, "aside.classic-detail-aside > section.mt-5 > div.site-panel > div > a.group"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    const-string v0, "select(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 369
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 378
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 377
    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 194
    const-string v2, "href"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2e

    goto :goto_5c

    :cond_2e
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 195
    const-string v4, "> div.font-extrabold"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_3f

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    move-object v6, v4

    goto :goto_40

    :cond_3f
    move-object v6, v3

    :goto_40
    if-nez v6, :cond_43

    goto :goto_5c

    :cond_43
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 196
    move-object v5, p0

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v5, v2}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;

    invoke-direct {v2, p0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Element;)V

    move-object v9, v2

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v3

    :goto_5c
    if-eqz v3, :cond_18

    .line 377
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 381
    :cond_62
    check-cast v0, Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 25
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 28
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->hasReviews:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 27
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->iconId:I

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->name:Ljava/lang/String;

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

    .line 44
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 26
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->usesCloudFlareKiller:Z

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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 169
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    const/4 v15, 0x3

    const/4 v5, 0x1

    const/4 v14, 0x2

    const/4 v12, 0x0

    if-eqz v3, :cond_70

    if-eq v3, v5, :cond_5d

    if-eq v3, v14, :cond_3e

    if-ne v3, v15, :cond_36

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_146

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lorg/jsoup/nodes/Document;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v21, v5

    move-object v5, v3

    move-object/from16 v3, v21

    move-object/from16 v22, v12

    move-object v12, v4

    move-object/from16 v4, v22

    goto/16 :goto_11e

    :cond_5d
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v7, v5

    move-object/from16 v21, v3

    move-object v3, v1

    move-object/from16 v1, v21

    goto :goto_aa

    :cond_70
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 170
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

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

    move-object/from16 v20, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v20

    if-ne v3, v12, :cond_a9

    return-object v12

    :cond_a9
    move-object v7, v0

    :goto_aa
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v5

    .line 171
    const-string v3, "meta[name=og:novel:novel_name]"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    const-string v4, "content"

    if-eqz v3, :cond_c3

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_c1

    goto :goto_c3

    :cond_c1
    const/4 v4, 0x0

    goto :goto_f5

    .line 172
    :cond_c3
    :goto_c3
    const-string v3, "meta[property=og:novel:novel_name]"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_d0

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_d1

    :cond_d0
    const/4 v3, 0x0

    :goto_d1
    if-nez v3, :cond_c1

    .line 173
    const-string v3, "title"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_e0

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_e1

    :cond_e0
    const/4 v3, 0x0

    :goto_e1
    if-nez v3, :cond_c1

    .line 174
    const-string v3, "h1"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_f0

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_f1

    :cond_f0
    const/4 v3, 0x0

    :goto_f1
    if-nez v3, :cond_c1

    const/4 v4, 0x0

    return-object v4

    .line 177
    :goto_f5
    const-string v6, "/"

    move-object v8, v6

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v1, v8}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-static {v8, v6, v4, v9, v4}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 178
    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$3:Ljava/lang/Object;

    iput v9, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    invoke-direct {v7, v6, v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getChapters(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_114

    return-object v12

    :cond_114
    move-object/from16 v21, v6

    move-object v6, v1

    move-object/from16 v1, v21

    move-object/from16 v22, v5

    move-object v5, v3

    move-object/from16 v3, v22

    .line 169
    :goto_11e
    check-cast v1, Ljava/util/List;

    .line 180
    move-object v8, v7

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v9, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;

    invoke-direct {v9, v7, v3, v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v8

    move-object v4, v5

    move-object v5, v6

    move-object v6, v1

    move-object v8, v9

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_146

    return-object v12

    :cond_146
    :goto_146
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 233
    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    const/4 v5, 0x2

    const/4 v7, 0x1

    const/4 v15, 0x0

    if-eqz v4, :cond_51

    if-eq v4, v7, :cond_3e

    if-ne v4, v5, :cond_36

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v15

    goto/16 :goto_14a

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    :try_start_46
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_49} :catch_4e

    move-object v5, v4

    move-object v4, v2

    move-object v2, v6

    goto/16 :goto_ee

    :catch_4e
    move-object v2, v6

    goto/16 :goto_11f

    :cond_51
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 234
    const-string v2, "/chapter/"

    invoke-static {v1, v2, v15, v5, v15}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v7, [Ljava/lang/String;

    const-string v2, "/"

    const/4 v4, 0x0

    aput-object v2, v9, v4

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 235
    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    const-string v9, ""

    if-nez v8, :cond_77

    move-object v8, v9

    .line 236
    :cond_77
    invoke-static {v2, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_80

    goto :goto_81

    :cond_80
    move-object v9, v2

    .line 238
    :goto_81
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, "/api-web/novels/"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, "/chapters/"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 241
    :try_start_a6
    sget-object v8, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v18

    .line 244
    new-array v8, v5, [Lkotlin/Pair;

    const-string v9, "Accept"

    const-string v10, "application/json"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v4

    .line 245
    const-string v4, "x-track-reading-progress"

    const-string v9, "false"

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v8, v7

    .line 243
    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v21

    .line 241
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_cc} :catch_4e

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v4, 0x0

    move-object v15, v4

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v4, v18

    move-object v5, v2

    move-object v2, v6

    move-object/from16 v6, v21

    move-object/from16 v18, v3

    :try_start_e6
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_ed

    return-object v2

    :cond_ed
    move-object v5, v0

    .line 233
    :goto_ee
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 248
    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    const-class v6, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    invoke-virtual {v5, v4, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    .line 249
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->getItem()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    move-result-object v4

    if-eqz v4, :cond_111

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->getChapterInfo()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    move-result-object v4

    if-eqz v4, :cond_111

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->getChapterContent()Ljava/lang/String;

    move-result-object v15

    goto :goto_112

    :cond_111
    const/4 v15, 0x0

    .line 250
    :goto_112
    move-object v4, v15

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_11f

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_11b
    .catch Ljava/lang/Exception; {:try_start_e6 .. :try_end_11b} :catch_11f

    if-eqz v4, :cond_11e

    goto :goto_11f

    :cond_11e
    return-object v15

    :catch_11f
    :cond_11f
    :goto_11f
    move-object v5, v1

    .line 256
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    const/4 v1, 0x0

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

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

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_149

    return-object v2

    :cond_149
    move-object v2, v3

    .line 233
    :goto_14a
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 257
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 258
    const-string v3, ".site-reading-copy"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_15d

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v15

    goto :goto_15e

    :cond_15d
    move-object v15, v1

    :goto_15e
    return-object v15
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

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 103
    iget v6, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    const/4 v15, 0x2

    const/4 v8, 0x1

    const/4 v14, 0x0

    if-eqz v6, :cond_67

    if-eq v6, v8, :cond_4a

    if-ne v6, v15, :cond_42

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v14

    goto/16 :goto_1d6

    :cond_42
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4a
    iget v1, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->I$0:I

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v6, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    :try_start_58
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5b} :catch_63

    move-object/from16 v23, v6

    move-object v6, v4

    move-object v4, v7

    move-object/from16 v7, v23

    goto/16 :goto_fb

    :catch_63
    move-object v2, v6

    move-object v4, v7

    goto/16 :goto_183

    :cond_67
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "All"

    if-eqz v4, :cond_7e

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_78

    goto :goto_7e

    :cond_78
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_80

    :cond_7e
    :goto_7e
    const-string v3, "ALL"

    .line 110
    :cond_80
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_92

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8c

    goto :goto_92

    :cond_8c
    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_94

    :cond_92
    :goto_92
    const-string v2, "POPULAR"

    .line 112
    :cond_94
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/api-web/novels?limit=20&page="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "&status=all&sort="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "&genre="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 115
    :try_start_c3
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v2, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput-object v3, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    iput v1, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->I$0:I

    iput v8, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_c3 .. :try_end_d3} :catch_180

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v4, 0x0

    move-object v14, v4

    const-wide/16 v16, 0x0

    move v4, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xffe

    const/16 v22, 0x0

    move-object v4, v7

    move-object v7, v3

    move-object/from16 v20, v5

    :try_start_ee
    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_ee .. :try_end_f2} :catch_181

    if-ne v6, v4, :cond_f5

    return-object v4

    :cond_f5
    move-object v7, v0

    move-object/from16 v23, v3

    move-object v3, v2

    move-object/from16 v2, v23

    :goto_fb
    :try_start_fb
    check-cast v6, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v6}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v6

    .line 116
    invoke-direct {v7}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v8

    const-class v9, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    invoke-virtual {v8, v6, v9}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    .line 118
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->getItems()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_173

    check-cast v6, Ljava/lang/Iterable;

    .line 330
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 339
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_120
    :goto_120
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_170

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 338
    check-cast v9, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    .line 119
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->getNovelId()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_134

    :goto_132
    const/4 v14, 0x0

    goto :goto_16a

    .line 120
    :cond_134
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->getNovelName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_13b

    goto :goto_132

    .line 121
    :cond_13b
    move-object v11, v7

    check-cast v11, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, "/novel/"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v9, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;

    invoke-direct {v9, v10}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;-><init>(Ljava/lang/String;)V

    move-object v15, v9

    check-cast v15, Lkotlin/jvm/functions/Function1;

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v17}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v14

    :goto_16a
    if-eqz v14, :cond_120

    .line 338
    invoke-interface {v8, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_120

    .line 342
    :cond_170
    check-cast v8, Ljava/util/List;

    goto :goto_177

    .line 124
    :cond_173
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v8

    .line 126
    :goto_177
    new-instance v6, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v6, v2, v8}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V
    :try_end_17c
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_17c} :catch_17e

    goto/16 :goto_255

    :catch_17e
    move-object v2, v7

    goto :goto_183

    :catch_180
    move-object v4, v7

    :catch_181
    move-object v3, v2

    move-object v2, v0

    .line 129
    :goto_183
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/novels/latest?page="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "&sort="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 130
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iput-object v2, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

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

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_1d5

    return-object v4

    :cond_1d5
    move-object v4, v5

    :goto_1d6
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 131
    const-string v5, "article"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    const-string v5, "select(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 343
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 352
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1f4
    :goto_1f4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_24e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 351
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 132
    const-string v7, "a"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_20f

    const-string v8, "href"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_210

    :cond_20f
    move-object v14, v3

    :goto_210
    if-nez v14, :cond_214

    :goto_212
    move-object v14, v3

    goto :goto_248

    :cond_214
    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 133
    const-string v7, "h2, .title"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_226

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v16, v7

    goto :goto_228

    :cond_226
    move-object/from16 v16, v3

    :goto_228
    if-nez v16, :cond_22b

    goto :goto_212

    :cond_22b
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 135
    move-object v15, v2

    check-cast v15, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v15, v14}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    new-instance v7, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;

    invoke-direct {v7, v2, v6}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Element;)V

    move-object/from16 v19, v7

    check-cast v19, Lkotlin/jvm/functions/Function1;

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v21}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v14

    :goto_248
    if-eqz v14, :cond_1f4

    .line 351
    invoke-interface {v5, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1f4

    .line 355
    :cond_24e
    check-cast v5, Ljava/util/List;

    .line 139
    new-instance v6, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v6, v1, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    :goto_255
    return-object v6
.end method

.method public loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 202
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    const/4 v15, 0x1

    const/4 v14, 0x0

    if-eqz v3, :cond_42

    if-ne v3, v15, :cond_3a

    iget-boolean v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->Z$0:Z

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    :try_start_31
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_155

    move-object/from16 v20, v14

    move/from16 v21, v15

    goto/16 :goto_be

    :cond_3a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_42
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 207
    const-string v1, "/"

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v5, p1

    invoke-static {v5, v3}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    invoke-static {v3, v1, v14, v5, v14}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 208
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/api-web/novels/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/comments?page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&limit=10&sort=most-liked&scope=novel"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 211
    :try_start_82
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    move/from16 v12, p3

    iput-boolean v12, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->Z$0:Z

    iput v15, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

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

    move-object/from16 v20, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v21, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v22, v4

    move-object v4, v1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v22

    if-ne v1, v2, :cond_bb

    return-object v2

    :cond_bb
    move/from16 v3, p3

    move-object v2, v0

    :goto_be
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 212
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-class v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

    invoke-virtual {v4, v1, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

    .line 214
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->getItems()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_150

    check-cast v1, Ljava/lang/Iterable;

    .line 382
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 391
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e3
    :goto_e3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 390
    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;

    if-nez v3, :cond_100

    .line 215
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler()Ljava/lang/Boolean;

    move-result-object v6

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_100

    goto :goto_106

    .line 216
    :cond_100
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->getContent()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_109

    :goto_106
    move-object/from16 v14, v20

    goto :goto_147

    .line 218
    :cond_109
    new-instance v15, Lcom/lagradost/quicknovel/UserReview;

    .line 219
    invoke-static {v6}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jsoup/nodes/Document;->text()Ljava/lang/String;

    move-result-object v8

    const-string v6, "text(...)"

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->getDisqusUser()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    move-result-object v6

    if-eqz v6, :cond_124

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->getName()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_126

    :cond_124
    const-string v6, "User"

    :cond_126
    move-object v10, v6

    .line 222
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->getCreatedDate()Ljava/lang/String;

    move-result-object v11

    .line 223
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->getDisqusUser()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    move-result-object v5

    if-eqz v5, :cond_139

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->getAvatarUrl()Ljava/lang/String;

    move-result-object v14

    goto :goto_13b

    :cond_139
    move-object/from16 v14, v20

    :goto_13b
    invoke-static {v6, v14}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x0

    move-object v7, v15

    .line 218
    invoke-direct/range {v7 .. v14}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    move-object v14, v15

    :goto_147
    if-eqz v14, :cond_e3

    .line 390
    invoke-interface {v4, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e3

    .line 394
    :cond_14d
    check-cast v4, Ljava/util/List;

    goto :goto_159

    .line 227
    :cond_150
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4
    :try_end_154
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_154} :catch_155

    goto :goto_159

    .line 229
    :catch_155
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_159
    return-object v4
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 261
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_11d

    goto :goto_a2

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 262
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "encode(...)"

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, "%20"

    const-string v8, "+"

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "/api-web/novels?limit=10&page=1&status=all&sort=SEARCH_KEYWORD&genre=ALL&keyword="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 265
    :try_start_78
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_a1

    return-object v2

    :cond_a1
    move-object v2, v0

    :goto_a2
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    .line 268
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->getItems()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_118

    check-cast v1, Ljava/lang/Iterable;

    .line 395
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 404
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c7
    :goto_c7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_115

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 403
    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    .line 269
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->getNovelId()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_db

    goto :goto_10f

    .line 270
    :cond_db
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->getNovelName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e2

    goto :goto_10f

    .line 271
    :cond_e2
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/novel/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v4, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;

    invoke-direct {v4, v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;-><init>(Ljava/lang/String;)V

    move-object v11, v4

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_10f
    if-eqz v6, :cond_c7

    .line 403
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c7

    .line 407
    :cond_115
    check-cast v3, Ljava/util/List;

    goto :goto_121

    .line 274
    :cond_118
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_11c} :catch_11d

    goto :goto_121

    .line 276
    :catch_11d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_121
    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ChapterInfo (com.lagradost.quicknovel.providers.NovelarrowProvider$ChapterInfo)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0015\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001BA\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JJ\u0010\u0017\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00062\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0008\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0017\u0010\u0005\u001a\u0004\u0018\u00010\u00068\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0017\u0010\u0007\u001a\u0004\u0018\u00010\u00068\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0011\u0010\u000f\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
        "",
        "chapterId",
        "",
        "chapterName",
        "platinum",
        "",
        "premium",
        "chapterContent",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)V",
        "getChapterContent",
        "()Ljava/lang/String;",
        "getChapterId",
        "getChapterName",
        "getPlatinum",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getPremium",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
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
.field private final chapterContent:Ljava/lang/String;

.field private final chapterId:Ljava/lang/String;

.field private final chapterName:Ljava/lang/String;

.field private final platinum:Ljava/lang/Boolean;

.field private final premium:Ljava/lang/Boolean;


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

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)V
    .registers 6

    .line 305
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 306
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    .line 307
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    .line 308
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    .line 309
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    .line 310
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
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

    const/4 p2, 0x0

    if-eqz p1, :cond_18

    .line 308
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    :cond_18
    move-object v2, p3

    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_21

    .line 309
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    :cond_21
    move-object v3, p4

    and-int/lit8 p1, p6, 0x10

    if-eqz p1, :cond_28

    move-object p6, v0

    goto :goto_29

    :cond_28
    move-object p6, p5

    :goto_29
    move-object p1, p0

    move-object p2, p7

    move-object p3, v1

    move-object p4, v2

    move-object p5, v3

    .line 305
    invoke-direct/range {p1 .. p6}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component4()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;
    .registers 13

    new-instance v6, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getChapterContent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chapter_content"
    .end annotation

    .line 310
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    return-object v0
.end method

.method public final getChapterId()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chapter_id"
    .end annotation

    .line 306
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    return-object v0
.end method

.method public final getChapterName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chapter_name"
    .end annotation

    .line 307
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    return-object v0
.end method

.method public final getPlatinum()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "platinum_content"
    .end annotation

    .line 308
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getPremium()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "premium_content"
    .end annotation

    .line 309
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    if-nez v2, :cond_39

    goto :goto_3d

    :cond_39
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_3d
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterId:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterName:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->platinum:Ljava/lang/Boolean;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->premium:Ljava/lang/Boolean;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->chapterContent:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ChapterInfo(chapterId="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", chapterName="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", platinum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", premium="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapterContent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ChapterItemWrapper (com.lagradost.quicknovel.providers.NovelarrowProvider$ChapterItemWrapper)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterItemWrapper"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;",
        "",
        "chapterInfo",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
        "(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)V",
        "getChapterInfo",
        "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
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
.field private final chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)V
    .registers 2

    .line 301
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 302
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 301
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->copy(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getChapterInfo()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "chapterInfo"
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->chapterInfo:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChapterItemWrapper(chapterInfo="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ChapterResponse (com.lagradost.quicknovel.providers.NovelarrowProvider$ChapterResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;",
        "",
        "item",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;",
        "(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)V",
        "getItem",
        "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;",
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
.field private final item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)V
    .registers 2

    .line 297
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 298
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 297
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->copy(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItem()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "item"
    .end annotation

    .line 298
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterResponse;->item:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterItemWrapper;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChapterResponse(item="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ChaptersResponse (com.lagradost.quicknovel.providers.NovelarrowProvider$ChaptersResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChaptersResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
        "(Ljava/util/List;)V",
        "getItems",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;)V"
        }
    .end annotation

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 289
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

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
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "items"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;"
        }
    .end annotation

    .line 290
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponse;->items:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChaptersResponse(items="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ChaptersResponseNested (com.lagradost.quicknovel.providers.NovelarrowProvider$ChaptersResponseNested)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChaptersResponseNested"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0016\u0008\u0002\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0017\u0010\u0008\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003H\u00c6\u0003J!\u0010\t\u001a\u00020\u00002\u0016\u0008\u0002\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R!\u0010\u0002\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
        "(Ljava/util/List;)V",
        "getItems",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 293
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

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
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;>;)",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "items"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChapterInfo;",
            ">;>;"
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ChaptersResponseNested;->items:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ChaptersResponseNested(items="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.DisqusUser (com.lagradost.quicknovel.providers.NovelarrowProvider$DisqusUser)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DisqusUser"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;",
        "",
        "name",
        "",
        "avatarUrl",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getAvatarUrl",
        "()Ljava/lang/String;",
        "getName",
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
.field private final avatarUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 325
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    .line 326
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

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

    .line 324
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getAvatarUrl()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "avatarUrl"
    .end annotation

    .line 326
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "name"
    .end annotation

    .line 325
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->avatarUrl:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DisqusUser(name="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", avatarUrl="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.MainPageResponse (com.lagradost.quicknovel.providers.NovelarrowProvider$MainPageResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MainPageResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
        "(Ljava/util/List;)V",
        "getItems",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
            ">;)V"
        }
    .end annotation

    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 281
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 280
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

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
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "items"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
            ">;"
        }
    .end annotation

    .line 281
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$MainPageResponse;->items:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "MainPageResponse(items="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.NovelInfo (com.lagradost.quicknovel.providers.NovelarrowProvider$NovelInfo)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;",
        "",
        "novelName",
        "",
        "novelId",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getNovelId",
        "()Ljava/lang/String;",
        "getNovelName",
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
.field private final novelId:Ljava/lang/String;

.field private final novelName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    .line 286
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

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

    .line 284
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getNovelId()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "novel_id"
    .end annotation

    .line 286
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    return-object v0
.end method

.method public final getNovelName()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "novel_name"
    .end annotation

    .line 285
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelName:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$NovelInfo;->novelId:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NovelInfo(novelName="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", novelId="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ReviewItem (com.lagradost.quicknovel.providers.NovelarrowProvider$ReviewItem)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReviewItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J>\u0010\u0015\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00052\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0015\u0010\u0008\u001a\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00078\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0017\u0010\u0004\u001a\u0004\u0018\u00010\u00058\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u0004\u0010\u000f\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
        "",
        "content",
        "",
        "isSpoiler",
        "",
        "disqusUser",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;",
        "createdDate",
        "(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)V",
        "getContent",
        "()Ljava/lang/String;",
        "getCreatedDate",
        "getDisqusUser",
        "()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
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

.field private final createdDate:Ljava/lang/String;

.field private final disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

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

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)V
    .registers 5

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 318
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    .line 319
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    .line 320
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    .line 321
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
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

    .line 317
    :cond_15
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->copy(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;
    .registers 6

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "content"
    .end annotation

    .line 318
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedDate()Ljava/lang/String;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "created_date"
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    return-object v0
.end method

.method public final getDisqusUser()Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "disqusUser"
    .end annotation

    .line 320
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public final isSpoiler()Ljava/lang/Boolean;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "isSpoiler"
    .end annotation

    .line 319
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->content:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->isSpoiler:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->disqusUser:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$DisqusUser;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;->createdDate:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ReviewItem(content="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", isSpoiler="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", disqusUser="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdDate="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.ReviewResponse (com.lagradost.quicknovel.providers.NovelarrowProvider$ReviewResponse)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;
.super Ljava/lang/Object;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ReviewResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u0011\u0010\u0008\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001b\u0010\t\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u001b\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00038\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
        "(Ljava/util/List;)V",
        "getItems",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
            ">;)V"
        }
    .end annotation

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 313
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;-><init>(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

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
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
        value = "items"
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewItem;",
            ">;"
        }
    .end annotation

    .line 314
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$ReviewResponse;->items:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ReviewResponse(items="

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

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.NovelarrowProvider$getChapters$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getChapters(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x90
    }
    m = "getChapters"
    n = {
        "this",
        "slug"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->access$getChapters(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.C01501 (com.lagradost.quicknovel.providers.NovelarrowProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xaa,
        0xb2,
        0xb4
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "document",
        "title"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.NovelarrowProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nNovelarrowProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelarrowProvider.kt\ncom/lagradost/quicknovel/providers/NovelarrowProvider$load$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,329:1\n1#2:330\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider$load$2"
    f = "NovelarrowProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lorg/jsoup/nodes/Document;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 180
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->label:I

    if-nez v0, :cond_e0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 181
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "meta[property=og:image]"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const-string v2, "content"

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_25

    :cond_24
    move-object v1, v3

    :goto_25
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "meta[name=description]"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3c

    :cond_3b
    move-object v0, v3

    :goto_3c
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "meta[name=author]"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_4e

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4f

    :cond_4e
    move-object v0, v3

    :goto_4f
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 184
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "meta[name=category]"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_ba

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ba

    .line 185
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_b5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-char v4, v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type java.lang.String"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toUpperCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "substring(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_b5
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_bb

    :cond_ba
    move-object v0, v3

    .line 184
    :goto_bb
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 187
    move-object v0, p1

    check-cast v0, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v4, "meta[name=og:novel:status]"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_cf

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_cf
    invoke-static {v0, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 188
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->access$getRelated(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 189
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 180
    :cond_e0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.C01511 (com.lagradost.quicknovel.providers.NovelarrowProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xf1,
        0x100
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.C01521 (com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x73,
        0x82
    }
    m = "loadMainPage"
    n = {
        "this",
        "cleanCategory",
        "apiUrl",
        "page",
        "this",
        "url"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.C01531 (com.lagradost.quicknovel.providers.NovelarrowProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xd3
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider.C01541 (com.lagradost.quicknovel.providers.NovelarrowProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelarrowProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelarrowProvider"
    f = "NovelarrowProvider.kt"
    i = {
        0x0
    }
    l = {
        0x109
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider$getRelated$1$1 (com.lagradost.quicknovel.providers.NovelarrowProvider$getRelated$1$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 196
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 197
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novelId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;->$novelId:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 121
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$1$1;->$novelId:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://images.novelarrow.com/novel_164_245/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1 (com.lagradost.quicknovel.providers.NovelarrowProvider$loadMainPage$list$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelarrowProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;->$card:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 135
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelarrowProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$loadMainPage$list$2$1;->$card:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider$mapper$2 (com.lagradost.quicknovel.providers.NovelarrowProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;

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

    .line 31
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 32
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 30
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelarrowProvider$search$2$1 (com.lagradost.quicknovel.providers.NovelarrowProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelarrowProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelarrowProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novelId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;->$novelId:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 271
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 272
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelarrowProvider$search$2$1;->$novelId:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://images.novelarrow.com/novel_164_245/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".jpg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
