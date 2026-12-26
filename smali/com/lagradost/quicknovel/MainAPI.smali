###### Class com.lagradost.quicknovel.MainAPI (com.lagradost.quicknovel.MainAPI)
.class public abstract Lcom/lagradost/quicknovel/MainAPI;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010/\u001a\u0004\u0018\u0001002\u0006\u00101\u001a\u00020\u0015H\u0096@\u00a2\u0006\u0002\u00102J\u0018\u00103\u001a\u0004\u0018\u00010\u00152\u0006\u00101\u001a\u00020\u0015H\u0096@\u00a2\u0006\u0002\u00102J4\u00104\u001a\u0002052\u0006\u00106\u001a\u00020\u000c2\u0008\u00107\u001a\u0004\u0018\u00010\u00152\u0008\u00108\u001a\u0004\u0018\u00010\u00152\u0008\u00109\u001a\u0004\u0018\u00010\u0015H\u0096@\u00a2\u0006\u0002\u0010:J.\u0010;\u001a\u0008\u0012\u0004\u0012\u00020<0\u00192\u0006\u00101\u001a\u00020\u00152\u0006\u00106\u001a\u00020\u000c2\u0008\u0008\u0002\u0010=\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010>J\u001e\u0010?\u001a\n\u0012\u0004\u0012\u00020@\u0018\u00010\u00192\u0006\u0010A\u001a\u00020\u0015H\u0096@\u00a2\u0006\u0002\u00102R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0011\u0010\u0007\u001a\u00020\u00048F\u00a2\u0006\u0006\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0006R\u0018\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u0010\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0006R\u0018\u0010\u0012\u001a\u0004\u0018\u00010\u000cX\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u0013\u0010\u000eR\u0014\u0010\u0014\u001a\u00020\u0015X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001cR\u0014\u0010\u001d\u001a\u00020\u0015X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0017R\u0014\u0010\u001f\u001a\u00020\u0015X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0017R&\u0010!\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u001cR\u0011\u0010#\u001a\u00020$\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u0014\u0010\'\u001a\u00020(X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010*R&\u0010+\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00150\u001a0\u0019X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008,\u0010\u001cR\u0014\u0010-\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008.\u0010\u0006\u00a8\u0006B"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/MainAPI;",
        "",
        "()V",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "hasRateLimit",
        "getHasRateLimit",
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
        "lang",
        "",
        "getLang",
        "()Ljava/lang/String;",
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "getMainCategories",
        "()Ljava/util/List;",
        "mainUrl",
        "getMainUrl",
        "name",
        "getName",
        "orderBys",
        "getOrderBys",
        "rateLimitMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "getRateLimitMutex",
        "()Lkotlinx/coroutines/sync/Mutex;",
        "rateLimitTime",
        "",
        "getRateLimitTime",
        "()J",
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
        "loadReviews",
        "Lcom/lagradost/quicknovel/UserReview;",
        "showSpoilers",
        "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "common_release"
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

.field private final iconBackgroundId:Ljava/lang/Integer;

.field private final iconFullScreen:Z

.field private final iconId:Ljava/lang/Integer;

.field private final lang:Ljava/lang/String;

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

.field private final rateLimitMutex:Lkotlinx/coroutines/sync/Mutex;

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
    .registers 4

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const-string v0, "NONE"

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->name:Ljava/lang/String;

    .line 83
    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->mainUrl:Ljava/lang/String;

    .line 84
    const-string v0, "en"

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->lang:Ljava/lang/String;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 87
    invoke-static {v2, v0, v1}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->rateLimitMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 90
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->mainCategories:Ljava/util/List;

    .line 91
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->orderBys:Ljava/util/List;

    .line 92
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->tags:Ljava/util/List;

    return-void
.end method

.method static synthetic load$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/MainAPI;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/LoadResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 120
    new-instance p0, Lkotlin/NotImplementedError;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p1}, Lkotlin/NotImplementedError;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
.end method

.method static synthetic loadHtml$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/MainAPI;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 124
    new-instance p0, Lkotlin/NotImplementedError;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p1}, Lkotlin/NotImplementedError;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
.end method

.method static synthetic loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/MainAPI;",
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

    .line 103
    new-instance p0, Lkotlin/NotImplementedError;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p1}, Lkotlin/NotImplementedError;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
.end method

.method public static synthetic loadReviews$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;IZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    if-nez p6, :cond_c

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_7

    const/4 p3, 0x0

    .line 107
    :cond_7
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/MainAPI;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_c
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: loadReviews"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic loadReviews$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/MainAPI;",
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

    .line 112
    new-instance p0, Lkotlin/NotImplementedError;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p1}, Lkotlin/NotImplementedError;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
.end method

.method static synthetic search$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/MainAPI;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 116
    new-instance p0, Lkotlin/NotImplementedError;

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2, p1}, Lkotlin/NotImplementedError;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    throw p0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 89
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/MainAPI;->hasMainPage:Z

    return v0
.end method

.method public final getHasRateLimit()Z
    .registers 5

    .line 86
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/MainAPI;->getRateLimitTime()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 106
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/MainAPI;->hasReviews:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 95
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/MainAPI;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->iconId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getLang()Ljava/lang/String;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->lang:Ljava/lang/String;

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

    .line 90
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 82
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->name:Ljava/lang/String;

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public final getRateLimitMutex()Lkotlinx/coroutines/sync/Mutex;
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->rateLimitMutex:Lkotlinx/coroutines/sync/Mutex;

    return-object v0
.end method

.method public getRateLimitTime()J
    .registers 3

    .line 85
    iget-wide v0, p0, Lcom/lagradost/quicknovel/MainAPI;->rateLimitTime:J

    return-wide v0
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

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/MainAPI;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 88
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/MainAPI;->usesCloudFlareKiller:Z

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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/MainAPI;->load$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/MainAPI;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static/range {p0 .. p5}, Lcom/lagradost/quicknovel/MainAPI;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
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

    invoke-static {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/MainAPI;->loadReviews$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/MainAPI;->search$suspendImpl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
