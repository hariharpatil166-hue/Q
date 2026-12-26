###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider (com.lagradost.quicknovel.providers.NovelsOnlineProvider)
.class public final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "NovelsOnlineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNovelsOnlineProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelsOnlineProvider.kt\ncom/lagradost/quicknovel/providers/NovelsOnlineProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,138:1\n1549#2:139\n1620#2,3:140\n1603#2,9:143\n1855#2:152\n1856#2:154\n1612#2:155\n1549#2:156\n1620#2,3:157\n1#3:153\n*S KotlinDebug\n*F\n+ 1 NovelsOnlineProvider.kt\ncom/lagradost/quicknovel/providers/NovelsOnlineProvider\n*L\n76#1:139\n76#1:140,3\n101#1:143,9\n101#1:152\n101#1:154\n101#1:155\n115#1:156\n115#1:157,3\n101#1:153\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00082\u0008\u0010\"\u001a\u0004\u0018\u00010\u000e2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0008\u0010$\u001a\u0004\u0018\u00010\u000eH\u0096@\u00a2\u0006\u0002\u0010%J\u001c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\'0\u00142\u0006\u0010(\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0014\u0010\u0018\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0006\u00a8\u0006)"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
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
        "mainUrl",
        "",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
        "tags",
        "",
        "Lkotlin/Pair;",
        "getTags",
        "()Ljava/util/List;",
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

.field private final mainUrl:Ljava/lang/String;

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
    .registers 5

    .line 16
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 17
    const-string v0, "NovelsOnline"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->name:Ljava/lang/String;

    .line 18
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_novelsonline:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->iconId:I

    .line 19
    const-string v0, "https://novelsonline.org"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->hasMainPage:Z

    .line 21
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->iconBackgroundId:I

    .line 22
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->usesCloudFlareKiller:Z

    const/16 v1, 0x24

    .line 25
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 26
    const-string v2, "Action"

    const-string v3, "action"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 27
    const-string v0, "Adventure"

    const-string v2, "adventure"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 28
    const-string v0, "Celebrity"

    const-string v2, "celebrity"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    .line 29
    const-string v0, "Comedy"

    const-string v2, "comedy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 30
    const-string v0, "Drama"

    const-string v2, "drama"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v1, v2

    .line 31
    const-string v0, "Ecchi"

    const-string v2, "ecchi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    .line 32
    const-string v0, "Fantasy"

    const-string v2, "fantasy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x7

    aput-object v0, v1, v2

    .line 33
    const-string v0, "Gender Bender"

    const-string v2, "gender-bender"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x8

    aput-object v0, v1, v2

    .line 34
    const-string v0, "Harem"

    const-string v2, "harem"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x9

    aput-object v0, v1, v2

    .line 35
    const-string v0, "Historical"

    const-string v2, "historical"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xa

    aput-object v0, v1, v2

    .line 36
    const-string v0, "Horror"

    const-string v2, "horror"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xb

    aput-object v0, v1, v2

    .line 37
    const-string v0, "Josei"

    const-string v2, "josei"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xc

    aput-object v0, v1, v2

    .line 38
    const-string v0, "Martial Arts"

    const-string v2, "martial-arts"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xd

    aput-object v0, v1, v2

    .line 39
    const-string v0, "Mature"

    const-string v2, "mature"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xe

    aput-object v0, v1, v2

    .line 40
    const-string v0, "Mecha"

    const-string v2, "mecha"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xf

    aput-object v0, v1, v2

    .line 41
    const-string v0, "Mystery"

    const-string v2, "mystery"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x10

    aput-object v0, v1, v2

    .line 42
    const-string v0, "Psychological"

    const-string v2, "psychological"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x11

    aput-object v0, v1, v2

    .line 43
    const-string v0, "Romance"

    const-string v2, "romance"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x12

    aput-object v0, v1, v2

    .line 44
    const-string v0, "School Life"

    const-string v2, "school-life"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x13

    aput-object v0, v1, v2

    .line 45
    const-string v0, "Sci-fi"

    const-string v2, "sci-fi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x14

    aput-object v0, v1, v2

    .line 46
    const-string v0, "Seinen"

    const-string v2, "seinen"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x15

    aput-object v0, v1, v2

    .line 47
    const-string v0, "Shotacon"

    const-string v2, "shotacon"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x16

    aput-object v0, v1, v2

    .line 48
    const-string v0, "Shoujo"

    const-string v2, "shoujo"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x17

    aput-object v0, v1, v2

    .line 49
    const-string v0, "Shoujo Ai"

    const-string v2, "shoujo-ai"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x18

    aput-object v0, v1, v2

    .line 50
    const-string v0, "Shounen"

    const-string v2, "shounen"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x19

    aput-object v0, v1, v2

    .line 51
    const-string v0, "Shounen Ai"

    const-string v2, "shounen-ai"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1a

    aput-object v0, v1, v2

    .line 52
    const-string v0, "Slice of Life"

    const-string v2, "slice-of-life"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1b

    aput-object v0, v1, v2

    .line 53
    const-string v0, "Sports"

    const-string v2, "sports"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1c

    aput-object v0, v1, v2

    .line 54
    const-string v0, "Supernatural"

    const-string v2, "supernatural"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1d

    aput-object v0, v1, v2

    .line 55
    const-string v0, "Tragedy"

    const-string v2, "tragedy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1e

    aput-object v0, v1, v2

    .line 56
    const-string v0, "Wuxia"

    const-string v2, "wuxia"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1f

    aput-object v0, v1, v2

    .line 57
    const-string v0, "Xianxia"

    const-string v2, "xianxia"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x20

    aput-object v0, v1, v2

    .line 58
    const-string v0, "Xuanhuan"

    const-string v2, "xuanhuan"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x21

    aput-object v0, v1, v2

    .line 59
    const-string v0, "Yaoi"

    const-string v2, "yaoi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x22

    aput-object v0, v1, v2

    .line 60
    const-string v0, "Yuri"

    const-string v2, "yuri"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x23

    aput-object v0, v1, v2

    .line 24
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->tags:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 18
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->name:Ljava/lang/String;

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

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->usesCloudFlareKiller:Z

    return v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 111
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    const/4 v15, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_48

    if-eq v3, v5, :cond_3a

    if-ne v3, v15, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_109

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v3

    move-object v12, v4

    goto :goto_7f

    :cond_48
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 112
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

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

    if-ne v3, v12, :cond_7c

    return-object v12

    :cond_7c
    move-object v5, v0

    move-object v6, v1

    move-object v1, v3

    :goto_7f
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 113
    const-string v3, "h1"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    .line 115
    const-string v3, "ul.chapter-chs > li > a"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v7, "select(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 156
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 157
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 158
    check-cast v8, Lorg/jsoup/nodes/Element;

    .line 116
    move-object v13, v5

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    const-string v9, "text(...)"

    invoke-static {v14, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "href"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v8, "attr(...)"

    invoke-static {v15, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v8

    .line 158
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b0

    .line 159
    :cond_e3
    check-cast v7, Ljava/util/List;

    .line 119
    move-object v3, v5

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v8, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;

    const/4 v9, 0x0

    invoke-direct {v8, v1, v5, v9}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    const/4 v1, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v5, v6

    move-object v6, v7

    move v7, v1

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_109

    return-object v12

    :cond_109
    :goto_109
    return-object v1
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

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 89
    iget v3, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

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

    .line 90
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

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

    .line 89
    :goto_61
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    .line 92
    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, "Your browser does not support JavaScript!"

    const-string v5, ""

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 93
    const-string v1, "#contentall"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

    return-object v0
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

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 63
    iget v5, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    if-eqz v5, :cond_43

    if-ne v5, v7, :cond_3b

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b3

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 70
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_78

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_52

    goto :goto_78

    :cond_52
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/category/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    :goto_6b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_88

    :cond_78
    :goto_78
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/top-novel/"

    goto :goto_6b

    .line 72
    :goto_88
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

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

    if-ne v3, v2, :cond_b2

    return-object v2

    :cond_b2
    move-object v2, v0

    :goto_b3
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 74
    const-string v4, "div.top-novel-block"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    .line 76
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 139
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 140
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_114

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 141
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 77
    const-string v6, "div.top-novel-header > h2 > a"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    .line 78
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    .line 79
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v9, "text(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    const-string v9, "href"

    invoke-virtual {v6, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v6, "attr(...)"

    invoke-static {v9, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    new-instance v6, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;-><init>(Lorg/jsoup/nodes/Element;)V

    move-object v11, v6

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    .line 141
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d5

    .line 142
    :cond_114
    check-cast v4, Ljava/util/List;

    .line 86
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 96
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_90

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 97
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    .line 98
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/sResults.php"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 99
    const-string v1, "q"

    move-object/from16 v6, p1

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v9

    .line 97
    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object/from16 v24, v15

    move-object v15, v1

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v22, 0xffde

    const/16 v23, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v3 .. v23}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v24

    if-ne v1, v2, :cond_8f

    return-object v2

    :cond_8f
    move-object v2, v0

    .line 96
    :goto_90
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 100
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 101
    const-string v3, "li"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 143
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 152
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_ae
    :goto_ae
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 151
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 102
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    .line 103
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    const-string v7, "text(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    const-string v7, "a"

    invoke-virtual {v4, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    const/4 v8, 0x0

    if-eqz v7, :cond_d6

    const-string v9, "href"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_d7

    :cond_d6
    move-object v7, v8

    :goto_d7
    if-nez v7, :cond_da

    goto :goto_ec

    :cond_da
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 102
    new-instance v8, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;

    invoke-direct {v8, v4}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;-><init>(Lorg/jsoup/nodes/Element;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v8

    :goto_ec
    if-eqz v8, :cond_ae

    .line 151
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ae

    .line 155
    :cond_f2
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelsOnlineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider"
    f = "NovelsOnlineProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x70,
        0x77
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NovelsOnlineProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nNovelsOnlineProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelsOnlineProvider.kt\ncom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,138:1\n1549#2:139\n1620#2,3:140\n*S KotlinDebug\n*F\n+ 1 NovelsOnlineProvider.kt\ncom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2\n*L\n125#1:139\n125#1:140,3\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$2"
    f = "NovelsOnlineProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 119
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->label:I

    if-nez v0, :cond_d0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 121
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "div.novel-details > div:nth-child(5) > div.novel-detail-body"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    .line 122
    const-string v1, "li"

    const/4 v2, 0x0

    if-eqz v0, :cond_36

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    if-eqz v0, :cond_36

    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    sget-object v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/16 v10, 0x1f

    const/4 v11, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_37

    :cond_36
    move-object v0, v2

    .line 120
    :goto_37
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 124
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v3, "div.novel-details > div:nth-child(2) > div.novel-detail-body"

    invoke-virtual {v0, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_74

    .line 125
    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    if-eqz v0, :cond_74

    check-cast v0, Ljava/lang/Iterable;

    .line 139
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 140
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_71

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 141
    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 125
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5d

    .line 142
    :cond_71
    check-cast v1, Ljava/util/List;

    goto :goto_75

    :cond_74
    move-object v1, v2

    .line 123
    :goto_75
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 127
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "div.novel-right > div > div:nth-child(6) > div.novel-detail-body"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_9f

    .line 128
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9f

    invoke-static {v0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_9f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/16 v1, 0x64

    int-to-float v1, v1

    mul-float/2addr v0, v1

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a0

    :cond_9f
    move-object v0, v2

    .line 126
    :goto_a0
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRating(Ljava/lang/Integer;)V

    .line 130
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "div.novel-right > div > div:nth-child(1) > div.novel-detail-body"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_b1

    .line 131
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    .line 129
    :cond_b1
    invoke-virtual {p1, v2}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    .line 133
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.novel-left > div.novel-cover > a > img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 132
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 135
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 119
    :cond_d0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.AnonymousClass2.AnonymousClass1 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$load$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelsOnlineProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;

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

    .line 122
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object p1

    const-string v0, "text(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 122
    check-cast p1, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$load$2$1;->invoke(Lorg/jsoup/nodes/Element;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.C01551 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelsOnlineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider"
    f = "NovelsOnlineProvider.kt"
    i = {}
    l = {
        0x5a
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.C01561 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelsOnlineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider"
    f = "NovelsOnlineProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x48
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider.C01571 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelsOnlineProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelsOnlineProvider"
    f = "NovelsOnlineProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelsOnlineProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $h:Lorg/jsoup/nodes/Element;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Element;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 78
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$loadMainPage$list$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v1, "div.top-novel-content > div.top-novel-cover > a > img"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 83
    const-string v1, "src"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelsOnlineProvider$search$2$1 (com.lagradost.quicknovel.providers.NovelsOnlineProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelsOnlineProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $h:Lorg/jsoup/nodes/Element;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Element;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 102
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelsOnlineProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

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
