###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider (com.lagradost.quicknovel.providers.FenrirRealmProvider)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;,
        Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFenrirRealmProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,272:1\n1549#2:273\n1620#2,3:274\n1549#2:277\n1620#2,3:278\n1549#2:281\n1620#2,3:282\n1549#2:285\n1620#2,3:286\n*S KotlinDebug\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider\n*L\n103#1:273\n103#1:274,3\n119#1:277\n119#1:278,3\n185#1:281\n185#1:282,3\n226#1:285\n226#1:286,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\r\u0018\u00002\u00020\u0001:\u0007@ABCDEFB\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010+\u001a\u0008\u0012\u0004\u0012\u00020,0\u00112\u0006\u0010-\u001a\u00020\u000fH\u0086@\u00a2\u0006\u0002\u0010.J\u0016\u0010/\u001a\u0002002\u0006\u0010-\u001a\u00020\u000fH\u0096@\u00a2\u0006\u0002\u0010.J\u0018\u00101\u001a\u0004\u0018\u00010\u000f2\u0006\u0010-\u001a\u00020\u000fH\u0096@\u00a2\u0006\u0002\u0010.J4\u00102\u001a\u0002032\u0006\u00104\u001a\u00020\n2\u0008\u00105\u001a\u0004\u0018\u00010\u000f2\u0008\u00106\u001a\u0004\u0018\u00010\u000f2\u0008\u00107\u001a\u0004\u0018\u00010\u000fH\u0096@\u00a2\u0006\u0002\u00108J,\u00109\u001a\u0008\u0012\u0004\u0012\u00020:0\u00112\u0006\u0010-\u001a\u00020\u000f2\u0006\u00104\u001a\u00020\n2\u0006\u0010;\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010<J\u001c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020,0\u00112\u0006\u0010>\u001a\u00020\u000fH\u0096@\u00a2\u0006\u0002\u0010.J\n\u0010?\u001a\u00020\u000f*\u00020\u000fR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u0010\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u00020\u000fX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R#\u0010\u0018\u001a\n \u001a*\u0004\u0018\u00010\u00190\u00198BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u000fX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0017R&\u0010!\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u0014R\u0014\u0010#\u001a\u00020$X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R&\u0010\'\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000f0\u00120\u0011X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u0014R\u0014\u0010)\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010\u0006\u00a8\u0006G"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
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
        "libraryIdRequired",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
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
        "orderBys",
        "getOrderBys",
        "rateLimitTime",
        "",
        "getRateLimitTime",
        "()J",
        "tags",
        "getTags",
        "usesCloudFlareKiller",
        "getUsesCloudFlareKiller",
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
        "getSlugFromUrl",
        "ChapterInf",
        "CommentData",
        "CommentUser",
        "CommentsResponse",
        "Daum",
        "FenrirMainPageResponse",
        "Locked",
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

.field private final libraryIdRequired:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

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

.field private final rateLimitTime:J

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

    .line 25
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 26
    const-string v0, "FenrirRealm"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->name:Ljava/lang/String;

    .line 27
    const-string v0, "https://fenrirealm.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mainUrl:Ljava/lang/String;

    .line 28
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->fenrirrealm:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->iconId:I

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->hasMainPage:Z

    const-wide/16 v1, 0x1f4

    .line 30
    iput-wide v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->rateLimitTime:J

    .line 31
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->hasReviews:Z

    .line 32
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->usesCloudFlareKiller:Z

    .line 33
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->libraryIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    .line 35
    sget-object v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mapper$delegate:Lkotlin/Lazy;

    const/4 v1, 0x3

    .line 40
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "any"

    const-string v4, "All"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    .line 41
    const-string v3, "Completed"

    const-string v6, "completed"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 42
    const-string v3, "Ongoing"

    const-string v6, "on-going"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x2

    aput-object v3, v2, v6

    .line 39
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mainCategories:Ljava/util/List;

    .line 45
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "Popular"

    const-string v7, "popular"

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v5

    .line 46
    const-string v3, "Latest"

    const-string v7, "latest"

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 47
    const-string v3, "Updated"

    const-string v7, "updated"

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v6

    .line 44
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->orderBys:Ljava/util/List;

    const/16 v2, 0x24

    .line 50
    new-array v2, v2, [Lkotlin/Pair;

    const-string v3, "0"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v5

    .line 51
    const-string v3, "Action"

    const-string v4, "1"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 52
    const-string v0, "Adult"

    const-string v3, "2"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v6

    .line 53
    const-string v0, "Adventure"

    const-string v3, "3"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v1

    .line 54
    const-string v0, "Comedy"

    const-string v1, "4"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v2, v1

    .line 55
    const-string v0, "Drama"

    const-string v1, "5"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v2, v1

    .line 56
    const-string v0, "Ecchi"

    const-string v1, "6"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v2, v1

    .line 57
    const-string v0, "Fantasy"

    const-string v1, "7"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, v2, v1

    .line 58
    const-string v0, "Gender Bender"

    const-string v1, "8"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, v2, v1

    .line 59
    const-string v0, "Harem"

    const-string v1, "9"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x9

    aput-object v0, v2, v1

    .line 60
    const-string v0, "Historical"

    const-string v1, "10"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xa

    aput-object v0, v2, v1

    .line 61
    const-string v0, "Horror"

    const-string v1, "11"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xb

    aput-object v0, v2, v1

    .line 62
    const-string v0, "Josei"

    const-string v1, "12"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xc

    aput-object v0, v2, v1

    .line 63
    const-string v0, "Martial Arts"

    const-string v1, "13"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xd

    aput-object v0, v2, v1

    .line 64
    const-string v0, "Mature"

    const-string v1, "14"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xe

    aput-object v0, v2, v1

    .line 65
    const-string v0, "Mecha"

    const-string v1, "15"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0xf

    aput-object v0, v2, v1

    .line 66
    const-string v0, "Mystery"

    const-string v1, "16"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x10

    aput-object v0, v2, v1

    .line 67
    const-string v0, "Psychological"

    const-string v1, "17"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x11

    aput-object v0, v2, v1

    .line 68
    const-string v0, "Romance"

    const-string v1, "18"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x12

    aput-object v0, v2, v1

    .line 69
    const-string v0, "School Life"

    const-string v1, "19"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x13

    aput-object v0, v2, v1

    .line 70
    const-string v0, "Sci-fi"

    const-string v1, "20"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x14

    aput-object v0, v2, v1

    .line 71
    const-string v0, "Seinen"

    const-string v1, "21"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x15

    aput-object v0, v2, v1

    .line 72
    const-string v0, "Shoujo"

    const-string v1, "22"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x16

    aput-object v0, v2, v1

    .line 73
    const-string v0, "Shoujo Ai"

    const-string v1, "23"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x17

    aput-object v0, v2, v1

    .line 74
    const-string v0, "Shounen"

    const-string v1, "24"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x18

    aput-object v0, v2, v1

    .line 75
    const-string v0, "Shounen Ai"

    const-string v1, "25"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x19

    aput-object v0, v2, v1

    .line 76
    const-string v0, "Slice of Life"

    const-string v1, "26"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1a

    aput-object v0, v2, v1

    .line 77
    const-string v0, "Smut"

    const-string v1, "27"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1b

    aput-object v0, v2, v1

    .line 78
    const-string v0, "Sports"

    const-string v1, "28"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1c

    aput-object v0, v2, v1

    .line 79
    const-string v0, "Supernatural"

    const-string v1, "29"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1d

    aput-object v0, v2, v1

    .line 80
    const-string v0, "Tragedy"

    const-string v1, "30"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1e

    aput-object v0, v2, v1

    .line 81
    const-string v0, "Wuxia"

    const-string v1, "31"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x1f

    aput-object v0, v2, v1

    .line 82
    const-string v0, "Xianxia"

    const-string v1, "32"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x20

    aput-object v0, v2, v1

    .line 83
    const-string v0, "Xuanhuan"

    const-string v1, "33"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x21

    aput-object v0, v2, v1

    .line 84
    const-string v0, "Yaoi"

    const-string v1, "34"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x22

    aput-object v0, v2, v1

    .line 85
    const-string v0, "Yuri"

    const-string v1, "35"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x23

    aput-object v0, v2, v1

    .line 49
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->tags:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getLibraryIdRequired$p(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 25
    iget-object p0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->libraryIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method public static final synthetic access$getMapper(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 1

    .line 25
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object p0

    return-object p0
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 29
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 31
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->hasReviews:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 28
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->iconId:I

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

    .line 39
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 26
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->name:Ljava/lang/String;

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

    .line 44
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public getRateLimitTime()J
    .registers 3

    .line 30
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->rateLimitTime:J

    return-wide v0
.end method

.method public final getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 114
    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    const-string v14, "/series/"

    const/4 v5, 0x1

    if-eqz v3, :cond_3e

    if-ne v3, v5, :cond_36

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v20, v14

    goto :goto_9f

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 v1, 0x2

    const/4 v3, 0x0

    move-object/from16 v4, p1

    .line 115
    invoke-static {v4, v14, v3, v1, v3}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/api/new/v2/series/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/recommendations?limit=10"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 117
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v1, 0x0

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

    if-ne v1, v2, :cond_9e

    return-object v2

    :cond_9e
    move-object v2, v0

    :goto_9f
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 118
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    .line 119
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->getData()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 277
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 278
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 279
    check-cast v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    .line 120
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getSlug()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v7, v20

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 121
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getTitle()Ljava/lang/String;

    move-result-object v9

    .line 122
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V

    move-object v12, v5

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 279
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c8

    .line 280
    :cond_10d
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

.method public final getSlugFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/series/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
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

    .line 49
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 32
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->usesCloudFlareKiller:Z

    return v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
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

    .line 131
    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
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

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 200
    iget v3, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_38

    if-ne v3, v5, :cond_30

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_61

    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 201
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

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

    move-object v0, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v1

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_60

    return-object v0

    :cond_60
    move-object v0, v1

    :goto_61
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 202
    const-string v1, "script, style, iframe, svg, noscript"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 204
    const-string v1, "div.reader-area[role=region]"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_8e

    .line 205
    const-string v1, "div.main-area div.chapter-view div.content-area"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_8e

    .line 206
    const-string v1, "div.chapter-view"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_8e

    .line 207
    const-string v1, ".reader-area"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    :cond_8e
    if-nez v1, :cond_92

    const/4 v0, 0x0

    return-object v0

    .line 211
    :cond_92
    const-string v3, "[aria-hidden=true], [style*=display:none], [style*=clip:rect], [style*=width:1px], [style*=height:1px], .reader-attribution"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 214
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "[\u200b-\u200d\ufeff\u200e\u200f\u202a-\u202e\u2060-\u206f]"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v4, ""

    invoke-virtual {v3, v1, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-virtual {v0}, Lorg/jsoup/nodes/Document;->empty()Lorg/jsoup/nodes/Element;

    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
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

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 90
    iget v5, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    if-eqz v5, :cond_43

    if-ne v5, v7, :cond_3b

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_102

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 96
    const-string v3, "0"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "popular"

    const-string v8, "&sort="

    const-string v9, "/api/new/v2/series?page="

    const-string v10, "any"

    if-nez v3, :cond_a2

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_a2

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_62

    goto :goto_a2

    .line 97
    :cond_62
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    if-nez p2, :cond_69

    goto :goto_6b

    :cond_69
    move-object/from16 v10, p2

    :goto_6b
    if-nez p3, :cond_6e

    goto :goto_70

    :cond_6e
    move-object/from16 v5, p3

    :goto_70
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&per_page=12&status="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&tags%5B%5D="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_d7

    .line 99
    :cond_a2
    :goto_a2
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    if-nez p2, :cond_a9

    goto :goto_ab

    :cond_a9
    move-object/from16 v10, p2

    :goto_ab
    if-nez p3, :cond_ae

    goto :goto_b0

    :cond_ae
    move-object/from16 v5, p3

    :goto_b0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&per_page=24&status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 101
    :goto_d7
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0xffe

    const/16 v21, 0x0

    move-object v2, v6

    move-object v6, v1

    move-object/from16 v19, v4

    invoke-static/range {v5 .. v21}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_101

    return-object v2

    :cond_101
    move-object v2, v0

    :goto_102
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 102
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    const-class v5, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    invoke-virtual {v4, v3, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    .line 103
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->getData()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 273
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 274
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_12b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_170

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 275
    check-cast v5, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    .line 104
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    .line 105
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getTitle()Ljava/lang/String;

    move-result-object v7

    .line 106
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getSlug()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "/series/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 104
    new-instance v9, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v9, v2, v5}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V

    move-object v10, v9

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    .line 275
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_12b

    .line 276
    :cond_170
    check-cast v4, Ljava/util/List;

    .line 111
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 175
    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    const/4 v14, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v14, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a7

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 180
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->libraryIdRequired:Ljava/util/concurrent/ConcurrentHashMap;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_4f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 182
    :cond_4f
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/api/new/v2/comments/series/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "?page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&sort=latest"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 183
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    iput v14, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v1, 0x0

    move-object v14, v1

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

    if-ne v1, v2, :cond_a6

    return-object v2

    :cond_a6
    move-object v2, v0

    :goto_a7
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

    .line 185
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->getData()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 281
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 282
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_121

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 283
    check-cast v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;

    .line 186
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->getCreatedAt()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    new-array v7, v5, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v9, "T"

    aput-object v9, v7, v8

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Ljava/lang/String;

    .line 188
    new-instance v6, Lcom/lagradost/quicknovel/UserReview;

    .line 189
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->getContent()Ljava/lang/String;

    move-result-object v8

    .line 191
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->getUser()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->getUsername()Ljava/lang/String;

    move-result-object v10

    .line 193
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->getUser()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    move-result-object v4

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->getAvatar()Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x0

    move-object v7, v6

    .line 188
    invoke-direct/range {v7 .. v14}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    .line 283
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d0

    .line 284
    :cond_121
    check-cast v3, Ljava/util/List;

    return-object v3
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 221
    iget v3, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_8a

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 222
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/api/new/v2/series?page=1&per_page=5&search="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 223
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_89

    return-object v2

    :cond_89
    move-object v2, v0

    :goto_8a
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    .line 226
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->getData()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 285
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 286
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 287
    check-cast v4, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    .line 227
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 228
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getSlug()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/series/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 229
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v8, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;

    invoke-direct {v8, v2, v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 287
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b3

    .line 288
    :cond_f8
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.ChapterInf (com.lagradost.quicknovel.providers.FenrirRealmProvider$ChapterInf)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ChapterInf"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B9\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003J=\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0003\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\r\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;",
        "",
        "slug",
        "",
        "name",
        "title",
        "updatedAt",
        "locked",
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)V",
        "getLocked",
        "()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;",
        "getName",
        "()Ljava/lang/String;",
        "getSlug",
        "getTitle",
        "getUpdatedAt",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

.field private final name:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final updatedAt:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "name"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "updated_at"
        .end annotation
    .end param
    .param p5    # Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "locked"
        .end annotation
    .end param

    const-string v0, "slug"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updatedAt"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "locked"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    .line 247
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    .line 248
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    .line 249
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    .line 250
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;
    .registers 13
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "name"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "updated_at"
        .end annotation
    .end param
    .param p5    # Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "locked"
        .end annotation
    .end param

    const-string v0, "slug"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updatedAt"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "locked"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getLocked()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
    .registers 2

    .line 250
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 247
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 246
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 248
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUpdatedAt()Ljava/lang/String;
    .registers 2

    .line 249
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    if-nez v1, :cond_17

    const/4 v1, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1b
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->slug:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->title:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->updatedAt:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->locked:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ChapterInf(slug="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", name="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", updatedAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", locked="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.CommentData (com.lagradost.quicknovel.providers.FenrirRealmProvider$CommentData)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CommentData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0011\u001a\u00020\u00122\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
        "",
        "content",
        "",
        "createdAt",
        "user",
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)V",
        "getContent",
        "()Ljava/lang/String;",
        "getCreatedAt",
        "getUser",
        "()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;",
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
.field private final content:Ljava/lang/String;

.field private final createdAt:Ljava/lang/String;

.field private final user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "content"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user"
        .end annotation
    .end param

    const-string v0, "content"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createdAt"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    .line 263
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    .line 264
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "content"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "created_at"
        .end annotation
    .end param
    .param p3    # Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "user"
        .end annotation
    .end param

    const-string v0, "content"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "createdAt"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2

    .line 262
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedAt()Ljava/lang/String;
    .registers 2

    .line 263
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getUser()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
    .registers 2

    .line 264
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->content:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->createdAt:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;->user:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "CommentData(content="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", createdAt="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", user="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.CommentUser (com.lagradost.quicknovel.providers.FenrirRealmProvider$CommentUser)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CommentUser"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001b\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u001f\u0010\u000b\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;",
        "",
        "username",
        "",
        "avatar",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getAvatar",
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
.field private final avatar:Ljava/lang/String;

.field private final username:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "username"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "avatar"
        .end annotation
    .end param

    const-string v0, "username"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 268
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    .line 269
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "username"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "avatar"
        .end annotation
    .end param

    const-string v0, "username"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getAvatar()Ljava/lang/String;
    .registers 2

    .line 269
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    return-object v0
.end method

.method public final getUsername()Ljava/lang/String;
    .registers 2

    .line 268
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    if-nez v1, :cond_e

    const/4 v1, 0x0

    goto :goto_12

    :cond_e
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_12
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->username:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentUser;->avatar:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CommentUser(username="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", avatar="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.CommentsResponse (com.lagradost.quicknovel.providers.FenrirRealmProvider$CommentsResponse)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CommentsResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0008\u0001\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0003\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
            ">;)V"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentData;",
            ">;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$CommentsResponse;->data:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CommentsResponse(data="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.Daum (com.lagradost.quicknovel.providers.FenrirRealmProvider$Daum)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Daum"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B#\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
        "",
        "title",
        "",
        "slug",
        "cover",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getCover",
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
.field private final cover:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover"
        .end annotation
    .end param

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cover"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    .line 241
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    .line 242
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover"
        .end annotation
    .end param

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cover"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getCover()Ljava/lang/String;
    .registers 2

    .line 242
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 241
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 240
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->cover:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Daum(title="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cover="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.FenrirMainPageResponse (com.lagradost.quicknovel.providers.FenrirRealmProvider$FenrirMainPageResponse)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FenrirMainPageResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0008\u0001\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0003\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;",
        "",
        "data",
        "",
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
            ">;)V"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;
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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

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
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;",
            ">;"
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$FenrirMainPageResponse;->data:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FenrirMainPageResponse(data="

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

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.Locked (com.lagradost.quicknovel.providers.FenrirRealmProvider$Locked)
.class public final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
.super Ljava/lang/Object;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Locked"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0007\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\u0008\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;",
        "",
        "price",
        "",
        "(I)V",
        "getPrice",
        "()I",
        "component1",
        "copy",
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
.field private final price:I


# direct methods
.method public constructor <init>(I)V
    .registers 2
    .param p1    # I
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "price"
        .end annotation
    .end param

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;IILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->copy(I)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    return v0
.end method

.method public final copy(I)Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;
    .registers 3
    .param p1    # I
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "price"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;-><init>(I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    iget p1, p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    if-eq v1, p1, :cond_13

    return v2

    :cond_13
    return v0
.end method

.method public final getPrice()I
    .registers 2

    .line 254
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    return v0
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->price:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Locked(price="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.FenrirRealmProvider$getRelated$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider"
    f = "FenrirRealmProvider.kt"
    i = {
        0x0
    }
    l = {
        0x75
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/StreamResponse;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFenrirRealmProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,272:1\n11383#2,9:273\n13309#2:282\n13310#2:284\n11392#2:285\n1#3:283\n1#3:286\n*S KotlinDebug\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2\n*L\n146#1:273,9\n146#1:282\n146#1:284\n146#1:285\n146#1:283\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lcom/lagradost/quicknovel/StreamResponse;",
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2"
    f = "FenrirRealmProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x8b,
        0x8f,
        0x9d,
        0x9f
    }
    m = "invokeSuspend"
    n = {
        "chaptersDeferred",
        "relatedDeferred",
        "relatedDeferred",
        "document",
        "infoDiv",
        "document",
        "infoDiv",
        "chapters",
        "title"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
.end annotation


# instance fields
.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/StreamResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 131
    iget v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->label:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_62

    if-eq v2, v6, :cond_51

    if-eq v2, v5, :cond_3e

    if-eq v2, v4, :cond_26

    if-ne v2, v3, :cond_1e

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_290

    :cond_1e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_26
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$3:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    check-cast v5, Lorg/jsoup/nodes/Element;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lorg/jsoup/nodes/Document;

    :try_start_36
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_39} :catch_25c

    move-object v3, v5

    move-object/from16 v5, p1

    goto/16 :goto_252

    :cond_3e
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lorg/jsoup/nodes/Element;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    check-cast v8, Lorg/jsoup/nodes/Document;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v9, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v10, p1

    goto/16 :goto_fb

    :cond_51
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/Deferred;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v2

    move-object v14, v8

    move-object/from16 v8, p1

    goto/16 :goto_d8

    :cond_62
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 132
    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    invoke-virtual {v8, v9}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getSlugFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 133
    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/api/new/v2/series/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/chapters"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 135
    new-instance v8, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$docDeferred$1;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    invoke-direct {v8, v9, v7}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$docDeferred$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v11, v8

    check-cast v11, Lkotlin/jvm/functions/Function2;

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v2

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v15

    .line 136
    new-instance v8, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chaptersDeferred$1;

    invoke-direct {v8, v14, v7}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chaptersDeferred$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v11, v8

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v8, v2

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v14

    .line 137
    new-instance v8, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$relatedDeferred$1;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    invoke-direct {v8, v9, v10, v7}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$relatedDeferred$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v11, v8

    check-cast v11, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v2

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v2

    .line 139
    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v14, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    iput v6, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->label:I

    invoke-interface {v15, v8}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_d7

    return-object v1

    :cond_d7
    move-object v9, v2

    .line 131
    :goto_d8
    check-cast v8, Lorg/jsoup/nodes/Document;

    .line 140
    const-string v2, "style, iframe, svg, noscript"

    invoke-virtual {v8, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 141
    const-string v2, "div.flex.flex-col.items-center.gap-5 div.flex-1"

    invoke-virtual {v8, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    .line 143
    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$2:Ljava/lang/Object;

    iput v5, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->label:I

    invoke-interface {v14, v10}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_fb

    return-object v1

    .line 131
    :cond_fb
    :goto_fb
    check-cast v10, Ljava/lang/String;

    .line 144
    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-static {v11}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->access$getMapper(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v11

    const-class v12, [Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    invoke-virtual {v11, v10, v12}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    .line 146
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    .line 273
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .line 282
    array-length v14, v10

    const/4 v3, 0x0

    :goto_11b
    const-string v16, ""

    if-ge v3, v14, :cond_1ab

    aget-object v4, v10, v3

    .line 147
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getLocked()Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Locked;->getPrice()I

    move-result v17

    if-lez v17, :cond_12d

    move-object v4, v7

    goto :goto_19e

    .line 148
    :cond_12d
    move-object/from16 v18, v11

    check-cast v18, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getTitle()Ljava/lang/String;

    move-result-object v19

    check-cast v19, Ljava/lang/CharSequence;

    if-eqz v19, :cond_157

    invoke-interface/range {v19 .. v19}, Ljava/lang/CharSequence;->length()I

    move-result v19

    if-nez v19, :cond_144

    goto :goto_157

    :cond_144
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getTitle()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v15, "- "

    invoke-direct {v7, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    :cond_157
    :goto_157
    move-object/from16 v5, v16

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getSlug()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    new-instance v5, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;

    invoke-direct {v5, v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;)V

    move-object/from16 v22, v5

    check-cast v22, Lkotlin/jvm/functions/Function1;

    const/16 v23, 0x4

    const/16 v24, 0x0

    const/16 v21, 0x0

    invoke-static/range {v18 .. v24}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v4

    :goto_19e
    if-eqz v4, :cond_1a3

    .line 281
    invoke-interface {v13, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1a3
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    goto/16 :goto_11b

    .line 285
    :cond_1ab
    move-object v4, v13

    check-cast v4, Ljava/util/List;

    if-eqz v2, :cond_1bd

    .line 153
    const-string v3, "h1"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1bd

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_1be

    :cond_1bd
    const/4 v3, 0x0

    :goto_1be
    if-eqz v3, :cond_291

    .line 154
    const-string v5, "script"

    invoke-virtual {v8, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v5

    const-string v6, "select(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1d1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1f7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lorg/jsoup/nodes/Element;

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v7

    const-string v10, "html(...)"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    const-string v10, "seriesData"

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v7, v10, v11, v12, v13}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1d1

    goto :goto_1f8

    :cond_1f7
    const/4 v6, 0x0

    :goto_1f8
    check-cast v6, Lorg/jsoup/nodes/Element;

    if-eqz v6, :cond_201

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v5

    goto :goto_202

    :cond_201
    const/4 v5, 0x0

    :goto_202
    if-nez v5, :cond_205

    goto :goto_207

    :cond_205
    move-object/from16 v16, v5

    .line 155
    :goto_207
    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "seriesData:\\{id:(\\d+)"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object/from16 v6, v16

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static {v5, v6, v7, v10, v11}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_237

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_237

    const/4 v6, 0x1

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_237

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    invoke-static {v6}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->access$getLibraryIdRequired$p(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    :cond_237
    :try_start_237
    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v8, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$3:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->label:I

    invoke-interface {v9, v5}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5
    :try_end_249
    .catch Ljava/lang/Exception; {:try_start_237 .. :try_end_249} :catch_259

    if-ne v5, v1, :cond_24c

    return-object v1

    :cond_24c
    move-object v6, v8

    move-object/from16 v25, v3

    move-object v3, v2

    move-object/from16 v2, v25

    :goto_252
    :try_start_252
    check-cast v5, Ljava/util/List;
    :try_end_254
    .catch Ljava/lang/Exception; {:try_start_252 .. :try_end_254} :catch_257

    move-object v8, v2

    move-object v10, v4

    goto :goto_267

    :catch_257
    move-object v5, v3

    goto :goto_25c

    :catch_259
    move-object v5, v2

    move-object v2, v3

    move-object v6, v8

    :catch_25c
    :goto_25c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    move-object v8, v2

    move-object v10, v4

    move-object/from16 v25, v5

    move-object v5, v3

    move-object/from16 v3, v25

    .line 159
    :goto_267
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->$url:Ljava/lang/String;

    new-instance v2, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v6, v5, v4}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;-><init>(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object v12, v2

    check-cast v12, Lkotlin/jvm/functions/Function2;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$2:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->L$3:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->label:I

    const/4 v11, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x0

    invoke-static/range {v7 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_290

    return-object v1

    :cond_290
    :goto_290
    return-object v2

    .line 153
    :cond_291
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Title not found"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.AnonymousClass2.C00042 (com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$2)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nFenrirRealmProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,272:1\n1864#2,2:273\n1603#2,9:275\n1855#2:284\n1856#2:287\n1612#2:288\n1866#2:289\n1#3:285\n1#3:286\n*S KotlinDebug\n*F\n+ 1 FenrirRealmProvider.kt\ncom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2\n*L\n160#1:273,2\n164#1:275,9\n164#1:284\n164#1:287\n164#1:288\n160#1:289\n164#1:286\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$2"
    f = "FenrirRealmProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field final synthetic $infoDiv:Lorg/jsoup/nodes/Element;

.field final synthetic $relatedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Element;",
            "Lorg/jsoup/nodes/Document;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$document:Lorg/jsoup/nodes/Document;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$relatedList:Ljava/util/List;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$document:Lorg/jsoup/nodes/Document;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$relatedList:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;-><init>(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 159
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->label:I

    if-nez v0, :cond_e5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 160
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    const/4 v1, 0x0

    if-eqz v0, :cond_b7

    const-string v2, " > div"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    if-eqz v0, :cond_b7

    check-cast v0, Ljava/lang/Iterable;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$infoDiv:Lorg/jsoup/nodes/Element;

    .line 274
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    if-gez v3, :cond_35

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_35
    check-cast v4, Lorg/jsoup/nodes/Element;

    const/4 v6, 0x1

    if-eq v3, v6, :cond_a0

    const/4 v6, 0x2

    .line 161
    const-string v7, "a"

    if-eq v3, v6, :cond_90

    const/4 v4, 0x3

    if-eq v3, v4, :cond_44

    goto/16 :goto_b4

    .line 164
    :cond_44
    invoke-virtual {v2, v7}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v4, "select(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 275
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 284
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5a
    :goto_5a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 283
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 165
    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    const-string v7, "text(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_83

    goto :goto_84

    :cond_83
    move-object v6, v1

    :goto_84
    if-eqz v6, :cond_5a

    .line 283
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 288
    :cond_8a
    check-cast v4, Ljava/util/List;

    .line 164
    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    goto :goto_b4

    .line 163
    :cond_90
    invoke-virtual {v4, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_9b

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_9c

    :cond_9b
    move-object v3, v1

    :goto_9c
    invoke-virtual {p1, v3}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    goto :goto_b4

    .line 162
    :cond_a0
    move-object v3, p1

    check-cast v3, Lcom/lagradost/quicknovel/LoadResponse;

    const-string v6, "span"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_b0

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_b1

    :cond_b0
    move-object v4, v1

    :goto_b1
    invoke-static {v3, v4}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    :goto_b4
    move v3, v5

    goto/16 :goto_24

    .line 169
    :cond_b7
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.synopsis"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_c6

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_c7

    :cond_c6
    move-object v0, v1

    :goto_c7
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 170
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "meta[property=og:image]"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_da

    const-string v1, "content"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_da
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$2;->$relatedList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 172
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 159
    :cond_e5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$chapters$1$1 (com.lagradost.quicknovel.providers.FenrirRealmProvider$load$2$chapters$1$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic $ch:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;->$ch:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 148
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 10

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 149
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$load$2$chapters$1$1;->$ch:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$ChapterInf;->getUpdatedAt()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "T"

    const/4 v7, 0x0

    aput-object v0, v2, v7

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.C00601 (com.lagradost.quicknovel.providers.FenrirRealmProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider"
    f = "FenrirRealmProvider.kt"
    i = {}
    l = {
        0xc9
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.C00611 (com.lagradost.quicknovel.providers.FenrirRealmProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider"
    f = "FenrirRealmProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x65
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.C00621 (com.lagradost.quicknovel.providers.FenrirRealmProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider"
    f = "FenrirRealmProvider.kt"
    i = {
        0x0
    }
    l = {
        0xb7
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider.C00631 (com.lagradost.quicknovel.providers.FenrirRealmProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FenrirRealmProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FenrirRealmProvider"
    f = "FenrirRealmProvider.kt"
    i = {
        0x0
    }
    l = {
        0xdf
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider$getRelated$2$1 (com.lagradost.quicknovel.providers.FenrirRealmProvider$getRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $element:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;->$element:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 122
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 126
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$getRelated$2$1;->$element:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getCover()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.FenrirRealmProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;->$novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 104
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$loadMainPage$returnValue$1$1;->$novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getCover()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider$mapper$2 (com.lagradost.quicknovel.providers.FenrirRealmProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;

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

    .line 36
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

    .line 35
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FenrirRealmProvider$search$2$1 (com.lagradost.quicknovel.providers.FenrirRealmProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FenrirRealmProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 229
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FenrirRealmProvider$Daum;->getCover()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
