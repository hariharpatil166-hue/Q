###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider (com.lagradost.quicknovel.providers.RoyalRoadProvider)
.class public final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRoyalRoadProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RoyalRoadProvider.kt\ncom/lagradost/quicknovel/providers/RoyalRoadProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 NiceResponse.kt\ncom/lagradost/nicehttp/NiceResponse\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 6 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,389:1\n1045#2:390\n1603#2,9:391\n1855#2:400\n1603#2,9:401\n1855#2:410\n1856#2:412\n1612#2:413\n1856#2:416\n1612#2:417\n1603#2,9:432\n1855#2:441\n1856#2:443\n1612#2:444\n1603#2,9:445\n1855#2:454\n1856#2:456\n1612#2:457\n1603#2,9:458\n1855#2:467\n1856#2:469\n1612#2:470\n1855#2:471\n1856#2:473\n1855#2:474\n1856#2:477\n1#3:411\n1#3:414\n1#3:415\n1#3:429\n1#3:442\n1#3:455\n1#3:468\n1#3:472\n47#4:418\n11383#5,9:419\n13309#5:428\n13310#5:430\n11392#5:431\n1313#6,2:475\n*S KotlinDebug\n*F\n+ 1 RoyalRoadProvider.kt\ncom/lagradost/quicknovel/providers/RoyalRoadProvider\n*L\n94#1:390\n107#1:391,9\n107#1:400\n129#1:401,9\n129#1:410\n129#1:412\n129#1:413\n107#1:416\n107#1:417\n217#1:432,9\n217#1:441\n217#1:443\n217#1:444\n247#1:445,9\n247#1:454\n247#1:456\n247#1:457\n272#1:458,9\n272#1:467\n272#1:469\n272#1:470\n326#1:471\n326#1:473\n377#1:474\n377#1:477\n129#1:411\n107#1:415\n188#1:429\n217#1:442\n247#1:455\n272#1:468\n187#1:418\n188#1:419,9\n188#1:428\n188#1:430\n188#1:431\n378#1:475,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0001<B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%H\u0002J\u0016\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010\u00102\u0006\u0010(\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\n2\u0008\u0010.\u001a\u0004\u0018\u00010\u00102\u0008\u0010/\u001a\u0004\u0018\u00010\u00102\u0008\u00100\u001a\u0004\u0018\u00010\u0010H\u0096@\u00a2\u0006\u0002\u00101J \u00102\u001a\n\u0012\u0004\u0012\u000203\u0018\u00010\u00162\u0008\u00104\u001a\u0004\u0018\u00010\nH\u0082@\u00a2\u0006\u0002\u00105J,\u00106\u001a\u0008\u0012\u0004\u0012\u0002070\u00162\u0006\u0010(\u001a\u00020\u00102\u0006\u0010-\u001a\u00020\n2\u0006\u00108\u001a\u00020\u0004H\u0097@\u00a2\u0006\u0002\u00109J\u001c\u0010:\u001a\u0008\u0012\u0004\u0012\u0002030\u00162\u0006\u0010;\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010)R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0012R&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0014\u0010\u001a\u001a\u00020\u001bX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0019\u00a8\u0006="
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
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
        "iconId",
        "getIconId",
        "mainUrl",
        "",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
        "orderBys",
        "",
        "Lkotlin/Pair;",
        "getOrderBys",
        "()Ljava/util/List;",
        "rateLimitTime",
        "",
        "getRateLimitTime",
        "()J",
        "tags",
        "getTags",
        "addAuthorNotes",
        "",
        "chapter",
        "Lorg/jsoup/nodes/Element;",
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
        "loadRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "id",
        "(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadReviews",
        "Lcom/lagradost/quicknovel/UserReview;",
        "showSpoilers",
        "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "query",
        "RelatedData",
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

.field private final iconBackgroundId:I

.field private final iconId:I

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


# direct methods
.method public constructor <init>()V
    .registers 15

    .line 25
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 26
    const-string v0, "Royal Road"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->name:Ljava/lang/String;

    .line 27
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_royalroad:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->iconId:I

    .line 28
    const-string v0, "https://www.royalroad.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->mainUrl:Ljava/lang/String;

    const-wide/16 v0, 0x1f4

    .line 29
    iput-wide v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->rateLimitTime:J

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->hasMainPage:Z

    .line 32
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->royalRoadColor:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->iconBackgroundId:I

    const/16 v1, 0x9

    .line 35
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "Best Rated"

    const-string v4, "best-rated"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 36
    const-string v3, "Ongoing"

    const-string v5, "active-popular"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 37
    const-string v3, "Completed"

    const-string v5, "complete"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 38
    const-string v3, "Popular this week"

    const-string v6, "weekly-popular"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v6, 0x3

    aput-object v3, v2, v6

    .line 39
    const-string v3, "Latest Updates"

    const-string v7, "latest-updates"

    invoke-static {v3, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v7, 0x4

    aput-object v3, v2, v7

    .line 40
    const-string v3, "New Releases"

    const-string v8, "new-releases"

    invoke-static {v3, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v8, 0x5

    aput-object v3, v2, v8

    .line 41
    const-string v3, "Trending"

    const-string v9, "trending"

    invoke-static {v3, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v9, 0x6

    aput-object v3, v2, v9

    .line 42
    const-string v3, "Rising Stars"

    const-string v10, "rising-stars"

    invoke-static {v3, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v10, 0x7

    aput-object v3, v2, v10

    .line 43
    const-string v3, "Writathon"

    const-string v11, "writathon"

    invoke-static {v3, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v11, 0x8

    aput-object v3, v2, v11

    .line 34
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->orderBys:Ljava/util/List;

    .line 47
    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 46
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    const/16 v3, 0x2d

    .line 49
    new-array v3, v3, [Lkotlin/Pair;

    const-string v12, "Wuxia"

    const-string v13, "wuxia"

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    aput-object v12, v3, v4

    .line 50
    const-string v4, "War and Military"

    const-string v12, "war_and_military"

    invoke-static {v4, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v0

    .line 51
    const-string v4, "Low Fantasy"

    const-string v12, "low_fantasy"

    invoke-static {v4, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v5

    .line 52
    const-string v4, "High Fantasy"

    const-string v5, "high_fantasy"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v6

    .line 53
    const-string v4, "Mythos"

    const-string v5, "mythos"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v7

    .line 54
    const-string v4, "Martial Arts"

    const-string v5, "martial_arts"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v8

    .line 55
    const-string v4, "Secret Identity"

    const-string v5, "secret_identity"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v9

    .line 56
    const-string v4, "Cyberpunk"

    const-string v5, "cyberpunk"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v10

    .line 57
    const-string v4, "Virtual Reality"

    const-string v5, "virtual_reality"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v11

    .line 58
    const-string v4, "Time Loop"

    const-string v5, "loop"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v1

    .line 59
    const-string v1, "Space Opera"

    const-string v4, "space_opera"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xa

    aput-object v1, v3, v4

    .line 60
    const-string v1, "First Contact"

    const-string v4, "first_contact"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xb

    aput-object v1, v3, v4

    .line 61
    const-string v1, "Grimdark"

    const-string v4, "grimdark"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xc

    aput-object v1, v3, v4

    .line 62
    const-string v1, "Strong Lead"

    const-string v4, "strong_lead"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xd

    aput-object v1, v3, v4

    .line 63
    const-string v1, "Time Travel"

    const-string v4, "time_travel"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xe

    aput-object v1, v3, v4

    .line 64
    const-string v1, "Ruling Class"

    const-string v4, "ruling_class"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0xf

    aput-object v1, v3, v4

    .line 65
    const-string v1, "Action"

    const-string v4, "action"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x10

    aput-object v1, v3, v4

    .line 66
    const-string v1, "Adventure"

    const-string v4, "adventure"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x11

    aput-object v1, v3, v4

    .line 67
    const-string v1, "Comedy"

    const-string v4, "comedy"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x12

    aput-object v1, v3, v4

    .line 68
    const-string v1, "Contemporary"

    const-string v4, "contemporary"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x13

    aput-object v1, v3, v4

    .line 69
    const-string v1, "Drama"

    const-string v4, "drama"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x14

    aput-object v1, v3, v4

    .line 70
    const-string v1, "Fantasy"

    const-string v4, "fantasy"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x15

    aput-object v1, v3, v4

    .line 71
    const-string v1, "Historical"

    const-string v4, "historical"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x16

    aput-object v1, v3, v4

    .line 72
    const-string v1, "Horror"

    const-string v4, "horror"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x17

    aput-object v1, v3, v4

    .line 73
    const-string v1, "Mystery"

    const-string v4, "mystery"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x18

    aput-object v1, v3, v4

    .line 74
    const-string v1, "Psychological"

    const-string v4, "psychological"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x19

    aput-object v1, v3, v4

    .line 75
    const-string v1, "Romance"

    const-string v4, "romance"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1a

    aput-object v1, v3, v4

    .line 76
    const-string v1, "Satire"

    const-string v4, "satire"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1b

    aput-object v1, v3, v4

    .line 77
    const-string v1, "Sci-fi"

    const-string v4, "sci_fi"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1c

    aput-object v1, v3, v4

    .line 78
    const-string v1, "Hard Sci-fi"

    const-string v4, "hard_sci-fi"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1d

    aput-object v1, v3, v4

    .line 79
    const-string v1, "Soft Sci-fi"

    const-string v4, "soft_sci-fi"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1e

    aput-object v1, v3, v4

    .line 80
    const-string v1, "LitRPG"

    const-string v4, "litrpg"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x1f

    aput-object v1, v3, v4

    .line 81
    const-string v1, "Magic"

    const-string v4, "magic"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x20

    aput-object v1, v3, v4

    .line 82
    const-string v1, "GameLit"

    const-string v4, "gamelit"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x21

    aput-object v1, v3, v4

    .line 83
    const-string v1, "Male Lead"

    const-string v4, "male_lead"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x22

    aput-object v1, v3, v4

    .line 84
    const-string v1, "Female Lead"

    const-string v4, "female_lead"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x23

    aput-object v1, v3, v4

    .line 85
    const-string v1, "Portal Fantasy / Isekai"

    const-string v4, "summoned_hero"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x24

    aput-object v1, v3, v4

    .line 86
    const-string v1, "Reincarnation"

    const-string v4, "reincarnation"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x25

    aput-object v1, v3, v4

    .line 87
    const-string v1, "Harem"

    const-string v4, "harem"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x26

    aput-object v1, v3, v4

    .line 88
    const-string v1, "Gender Bender"

    const-string v4, "gender_bender"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x27

    aput-object v1, v3, v4

    .line 89
    const-string v1, "Anti-Hero Lead"

    const-string v4, "anti-hero_lead"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x28

    aput-object v1, v3, v4

    .line 90
    const-string v1, "Progression"

    const-string v4, "progression"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x29

    aput-object v1, v3, v4

    .line 91
    const-string v1, "Strategy"

    const-string v4, "strategy"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2a

    aput-object v1, v3, v4

    .line 92
    const-string v1, "Short Story"

    const-string v4, "one_shot"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2b

    aput-object v1, v3, v4

    .line 93
    const-string v1, "Tragedy"

    const-string v4, "tragedy"

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2c

    aput-object v1, v3, v4

    .line 48
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 390
    new-instance v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$special$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$special$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 46
    invoke-static {v2, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->tags:Ljava/util/List;

    .line 96
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->hasReviews:Z

    return-void
.end method

.method public static final synthetic access$loadRelated(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadRelated(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final addAuthorNotes(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Document;)V
    .registers 9

    .line 323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    const-string v2, "div.author-note"

    invoke-virtual {p2, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p2

    const-string v2, "select(...)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Iterable;

    .line 471
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1b
    :goto_1b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 327
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-nez v3, :cond_2e

    goto :goto_1b

    :cond_2e
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 328
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-nez v4, :cond_38

    goto :goto_1b

    :cond_38
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 329
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->parent()Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-nez v5, :cond_42

    goto :goto_1b

    :cond_42
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 331
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 332
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->elementSiblingIndex()I

    move-result v3

    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->elementSiblingIndex()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_58

    move v3, v5

    goto :goto_59

    :cond_58
    const/4 v3, 0x0

    .line 333
    :goto_59
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/2addr v4, v5

    if-eqz v4, :cond_6b

    goto :goto_6c

    :cond_6b
    const/4 v2, 0x0

    :goto_6c
    if-nez v2, :cond_6f

    goto :goto_1b

    :cond_6f
    if-eqz v3, :cond_75

    .line 336
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1b

    .line 338
    :cond_75
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1b

    .line 343
    :cond_79
    move-object p2, v0

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const-string v2, "div"

    if-lez p2, :cond_ac

    .line 347
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v3, "\n                <div class=\"qnauthornotecontainer\">\n                    <div class=\"qnauthornote\">"

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "</div>\n                    <div class=\"qnauthornoteseparator\"><p>\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501</p><p>&nbsp;</p></div>\n                </div>\n                "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 349
    invoke-static {p2}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 351
    invoke-static {p2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p2

    invoke-virtual {p2, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p2

    if-eqz p2, :cond_ac

    .line 352
    check-cast p2, Lorg/jsoup/nodes/Node;

    invoke-virtual {p1, p2}, Lorg/jsoup/nodes/Element;->prependChild(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Element;

    .line 356
    :cond_ac
    move-object p2, v1

    check-cast p2, Ljava/lang/CharSequence;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_dd

    .line 360
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\n                <div class=\"qnauthornotecontainer\">\n                    <div class=\"qnauthornoteseparator\"><p>&nbsp;</p><p>\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501\u2501</p></div>\n                    <div class=\"qnauthornote\">"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "</div>\n                </div>\n                "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 362
    invoke-static {p2}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 364
    invoke-static {p2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p2

    invoke-virtual {p2, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p2

    if-eqz p2, :cond_dd

    .line 365
    check-cast p2, Lorg/jsoup/nodes/Node;

    invoke-virtual {p1, p2}, Lorg/jsoup/nodes/Element;->appendChild(Lorg/jsoup/nodes/Node;)Lorg/jsoup/nodes/Element;

    :cond_dd
    return-void
.end method

.method private final loadRelated(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;

    invoke-direct {v3, v1, v2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 184
    iget v4, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    const/4 v6, 0x1

    const/16 v21, 0x0

    if-eqz v4, :cond_3e

    if-ne v4, v6, :cond_36

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    :try_start_32
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_df

    goto :goto_88

    :cond_36
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3e
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    if-nez v0, :cond_44

    return-object v21

    .line 187
    :cond_44
    :try_start_44
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "/fictions/similar?fictionId="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->L$0:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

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

    move-object v2, v5

    move-object v5, v0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_86

    return-object v2

    :cond_86
    move-object v2, v0

    move-object v0, v1

    .line 184
    :goto_88
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 418
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getParser()Lcom/lagradost/nicehttp/ResponseParser;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    const-class v4, [Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    invoke-static {v4}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Lcom/lagradost/nicehttp/ResponseParser;->parse(Ljava/lang/String;Lkotlin/reflect/KClass;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    .line 419
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 428
    array-length v4, v2

    const/4 v5, 0x0

    :goto_aa
    if-ge v5, v4, :cond_da

    aget-object v6, v2, v5

    .line 427
    check-cast v6, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    .line 189
    move-object v7, v0

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    .line 190
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_bc

    :goto_b9
    move-object/from16 v6, v21

    goto :goto_d2

    .line 191
    :cond_bc
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->getUrl()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_c3

    goto :goto_b9

    .line 189
    :cond_c3
    new-instance v10, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;

    invoke-direct {v10, v0, v6}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;)V

    move-object v11, v10

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_d2
    if-eqz v6, :cond_d7

    .line 427
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_d7
    add-int/lit8 v5, v5, 0x1

    goto :goto_aa

    .line 431
    :cond_da
    check-cast v3, Ljava/util/List;
    :try_end_dc
    .catchall {:try_start_44 .. :try_end_dc} :catchall_df

    move-object/from16 v21, v3

    goto :goto_e3

    :catchall_df
    move-exception v0

    .line 197
    invoke-static {v0}, Lcom/lagradost/quicknovel/MainAPIKt;->logError(Ljava/lang/Throwable;)V

    :goto_e3
    return-object v21
.end method

.method private static final loadReviews$lambda$4$parseScore(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 7

    if-eqz p0, :cond_24

    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 111
    const-string v1, "stars"

    const-string v2, ""

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_24

    .line 112
    invoke-static {p0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0

    if-eqz p0, :cond_24

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    const/16 v0, 0xc8

    int-to-float v0, v0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    return-object p0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 30
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 96
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->hasReviews:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 32
    iget v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 27
    iget v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 26
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->name:Ljava/lang/String;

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public getRateLimitTime()J
    .registers 3

    .line 29
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->rateLimitTime:J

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

    .line 46
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->tags:Ljava/util/List;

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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 263
    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    const/4 v5, 0x1

    const/4 v15, 0x2

    if-eqz v3, :cond_4c

    if-eq v3, v5, :cond_3a

    if-ne v3, v15, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_14a

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object/from16 v22, v5

    move-object v5, v3

    move-object/from16 v3, v22

    goto :goto_83

    :cond_4c
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 264
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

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

    move-object/from16 v21, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v21

    if-ne v3, v12, :cond_80

    return-object v12

    :cond_80
    move-object v5, v1

    move-object v1, v3

    move-object v3, v0

    .line 263
    :goto_83
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 265
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 266
    const-string v6, "h1.font-white"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_97

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_98

    :cond_97
    move-object v6, v7

    :goto_98
    if-eqz v6, :cond_14b

    .line 269
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v8, "window.fictionId = "

    const/4 v9, 0x2

    invoke-static {v1, v8, v7, v9, v7}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v8, ";"

    invoke-static {v1, v8, v7, v9, v7}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 271
    const-string v8, "div.portlet-body > table > tbody > tr"

    invoke-virtual {v4, v8}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    .line 272
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v8, Ljava/lang/Iterable;

    .line 458
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .line 467
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_c5
    :goto_c5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_124

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 466
    check-cast v11, Lorg/jsoup/nodes/Element;

    .line 273
    const-string v13, "data-url"

    invoke-virtual {v11, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_db

    :goto_d9
    move-object v11, v7

    goto :goto_11e

    :cond_db
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 274
    const-string v13, "> td"

    invoke-virtual {v11, v13}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    .line 275
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v11

    check-cast v13, Ljava/util/List;

    const/4 v14, 0x0

    invoke-static {v13, v14}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/jsoup/nodes/Element;

    if-eqz v13, :cond_101

    const-string v14, "> a"

    invoke-virtual {v13, v14}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v13

    if-eqz v13, :cond_101

    invoke-virtual {v13}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v13

    move-object v15, v13

    goto :goto_102

    :cond_101
    move-object v15, v7

    :goto_102
    if-nez v15, :cond_105

    goto :goto_d9

    :cond_105
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 277
    move-object v14, v3

    check-cast v14, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v13, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;

    invoke-direct {v13, v11}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;-><init>(Lorg/jsoup/select/Elements;)V

    move-object/from16 v18, v13

    check-cast v18, Lkotlin/jvm/functions/Function1;

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v17, 0x0

    invoke-static/range {v14 .. v20}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v11

    :goto_11e
    if-eqz v11, :cond_c5

    .line 466
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c5

    .line 470
    :cond_124
    move-object v8, v10

    check-cast v8, Ljava/util/List;

    .line 282
    move-object v10, v3

    check-cast v10, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v11, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;

    invoke-direct {v11, v3, v1, v4, v7}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    move-object v1, v11

    check-cast v1, Lkotlin/jvm/functions/Function2;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->L$1:Ljava/lang/Object;

    iput v9, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v11, 0x8

    const/4 v13, 0x0

    move-object v3, v10

    move-object v4, v6

    move-object v6, v8

    move-object v8, v1

    move-object v9, v2

    move v10, v11

    move-object v11, v13

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_14a

    return-object v12

    :cond_14a
    :goto_14a
    return-object v1

    .line 267
    :cond_14b
    new-instance v1, Lcom/lagradost/quicknovel/ErrorLoadingException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Name not found for \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/lagradost/quicknovel/ErrorLoadingException;-><init>(Ljava/lang/String;)V

    throw v1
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

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 370
    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v15, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_67

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 371
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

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

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object v1, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_65

    return-object v1

    :cond_65
    move-object v1, v2

    move-object v2, v0

    :goto_67
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 372
    const-string v3, "style"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    .line 373
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "^\\s*(\\..*)\\s*\\{"

    sget-object v6, Lkotlin/text/RegexOption;->MULTILINE:Lkotlin/text/RegexOption;

    invoke-direct {v4, v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    .line 374
    const-string v5, "div.chapter-content"

    invoke-virtual {v1, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_86

    return-object v6

    .line 375
    :cond_86
    invoke-direct {v2, v5, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->addAuthorNotes(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Document;)V

    .line 377
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 474
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_92
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_db

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 378
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v7, 0x2

    invoke-static {v4, v2, v3, v7, v6}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 475
    invoke-interface {v2}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_b3
    :goto_b3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_92

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/text/MatchResult;

    .line 379
    invoke-interface {v3}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v3

    const/4 v7, 0x1

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 380
    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_b3

    .line 381
    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    goto :goto_b3

    .line 386
    :cond_db
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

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

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 202
    iget v6, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    const/4 v8, 0x1

    if-eqz v6, :cond_49

    if-ne v6, v8, :cond_41

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_de

    :cond_41
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_49
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 209
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    const-string v6, ""

    if-eqz v3, :cond_6a

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b

    goto :goto_6a

    :cond_5b
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "&genre="

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_6a
    :goto_6a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/fictions/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "?page="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-le v1, v8, :cond_b0

    const/4 v1, 0x2

    .line 210
    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v6, "trending"

    aput-object v6, v1, v4

    const-string v4, "rising-stars"

    aput-object v4, v1, v8

    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0

    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    .line 212
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 210
    invoke-direct {v1, v3, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v1

    .line 215
    :cond_b0
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v2, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput-object v3, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    iput v8, v5, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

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

    move-object v1, v7

    move-object v7, v3

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_dc

    return-object v1

    :cond_dc
    move-object v1, v3

    move-object v3, v0

    :goto_de
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 217
    const-string v5, "div.fiction-list-item"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    const-string v5, "select(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 432
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 441
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_fc
    :goto_fc
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 440
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 218
    const-string v7, "> div"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    const/4 v8, 0x0

    if-eqz v7, :cond_118

    .line 219
    const-string v9, "> h2.fiction-title > a"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    goto :goto_119

    :cond_118
    move-object v9, v8

    :goto_119
    if-eqz v9, :cond_121

    .line 221
    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    move-object v12, v10

    goto :goto_122

    :cond_121
    move-object v12, v8

    :goto_122
    if-nez v12, :cond_125

    goto :goto_145

    :cond_125
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 222
    const-string v8, "href"

    invoke-virtual {v9, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 224
    move-object v11, v3

    check-cast v11, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v8, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v8, v2, v7, v6, v3}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;-><init>(Ljava/lang/String;Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;)V

    move-object v15, v8

    check-cast v15, Lkotlin/jvm/functions/Function1;

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v17}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v8

    :goto_145
    if-eqz v8, :cond_fc

    .line 440
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_fc

    .line 444
    :cond_14b
    check-cast v5, Ljava/util/List;

    .line 240
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 99
    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    const/4 v14, 0x1

    if-eqz v3, :cond_42

    if-ne v3, v14, :cond_3a

    iget-boolean v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->Z$0:Z

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v2

    move-object v2, v1

    move v1, v3

    move-object/from16 v3, v22

    goto :goto_93

    :cond_3a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_42
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "?sorting=top&reviews="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 105
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    move/from16 v1, p3

    iput-boolean v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->Z$0:Z

    iput v14, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    const/4 v5, 0x0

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

    move-object/from16 v21, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v21

    if-ne v2, v3, :cond_92

    return-object v3

    :cond_92
    move-object v3, v0

    :goto_93
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 106
    const-string v4, "div.reviews-container > div.review"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 107
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 391
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 400
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_af
    :goto_af
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_227

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 399
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 108
    const-string v6, "> div.review-right-content"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    .line 109
    const-string v7, "> div.review-side"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_d0

    .line 115
    const-string v8, "> div.scores > div"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    goto :goto_d1

    :cond_d0
    const/4 v8, 0x0

    .line 118
    :goto_d1
    const-string v9, "aria-label"

    const-string v10, "> div"

    if-eqz v8, :cond_f3

    const-string v11, "> div.overall-score-container"

    invoke-virtual {v8, v11}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v11

    if-eqz v11, :cond_f3

    .line 119
    invoke-virtual {v11, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    if-eqz v11, :cond_f3

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/jsoup/nodes/Element;

    if-eqz v11, :cond_f4

    invoke-virtual {v11, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_f5

    :cond_f3
    const/4 v12, 0x1

    :cond_f4
    const/4 v11, 0x0

    .line 117
    :goto_f5
    invoke-static {v11}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadReviews$lambda$4$parseScore(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v19

    if-eqz v5, :cond_102

    .line 122
    const-string v11, "> div.avatar-container-general > img"

    invoke-virtual {v5, v11}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    goto :goto_103

    :cond_102
    const/4 v5, 0x0

    :goto_103
    if-eqz v5, :cond_10c

    .line 123
    const-string v11, "src"

    invoke-virtual {v5, v11}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_10d

    :cond_10c
    const/4 v5, 0x0

    :goto_10d
    if-eqz v8, :cond_116

    .line 125
    const-string v11, "> div.advanced-score"

    invoke-virtual {v8, v11}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    goto :goto_117

    :cond_116
    const/4 v8, 0x0

    :goto_117
    const/4 v11, 0x0

    if-eqz v8, :cond_11f

    .line 127
    invoke-virtual {v8}, Lorg/jsoup/select/Elements;->size()I

    move-result v13

    goto :goto_120

    :cond_11f
    move v13, v11

    :goto_120
    if-gtz v13, :cond_12c

    .line 129
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    move-object/from16 v20, v8

    goto :goto_181

    :cond_12c
    if-eqz v8, :cond_17f

    check-cast v8, Ljava/lang/Iterable;

    .line 401
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .line 410
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_13b
    :goto_13b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_17a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 409
    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 130
    invoke-virtual {v14, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v14

    .line 132
    invoke-virtual {v14, v12}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lorg/jsoup/nodes/Element;

    invoke-virtual {v15, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadReviews$lambda$4$parseScore(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    if-eqz v15, :cond_173

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v15

    .line 133
    invoke-virtual {v14, v11}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/jsoup/nodes/Element;

    invoke-virtual {v14}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    .line 131
    new-instance v7, Lkotlin/Pair;

    invoke-direct {v7, v15, v14}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_174

    :cond_173
    const/4 v7, 0x0

    :goto_174
    if-eqz v7, :cond_13b

    .line 409
    invoke-interface {v13, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_13b

    .line 413
    :cond_17a
    check-cast v13, Ljava/util/List;

    move-object/from16 v20, v13

    goto :goto_181

    :cond_17f
    const/16 v20, 0x0

    :goto_181
    if-eqz v6, :cond_18a

    .line 137
    const-string v7, "> div.review-header"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    goto :goto_18b

    :cond_18a
    const/4 v7, 0x0

    :goto_18b
    if-eqz v7, :cond_194

    .line 138
    const-string v8, "> div.review-meta"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    goto :goto_195

    :cond_194
    const/4 v8, 0x0

    :goto_195
    if-eqz v7, :cond_1a5

    .line 140
    const-string v9, "> div > div > h4"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_1a5

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    move-object v15, v7

    goto :goto_1a6

    :cond_1a5
    const/4 v15, 0x0

    :goto_1a6
    if-eqz v8, :cond_1b7

    .line 142
    const-string v7, "> span > a"

    invoke-virtual {v8, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_1b7

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v16, v7

    goto :goto_1b9

    :cond_1b7
    const/16 v16, 0x0

    .line 144
    :goto_1b9
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd"

    invoke-direct {v7, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    if-eqz v8, :cond_1e3

    .line 147
    const-string v9, "> span > a > time"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_1e3

    const-string v9, "unixtime"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1e3

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 148
    new-instance v10, Ljava/util/Date;

    const/16 v11, 0x3e8

    int-to-long v13, v11

    mul-long/2addr v8, v13

    invoke-direct {v10, v8, v9}, Ljava/util/Date;-><init>(J)V

    goto :goto_1e4

    :cond_1e3
    const/4 v10, 0x0

    :goto_1e4
    if-eqz v10, :cond_1f1

    .line 151
    invoke-virtual {v7, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v17, v7

    goto :goto_1f3

    :cond_1f1
    const/16 v17, 0x0

    :goto_1f3
    if-eqz v6, :cond_1fc

    .line 153
    const-string v7, "> div.review-content"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    goto :goto_1fd

    :cond_1fc
    const/4 v6, 0x0

    :goto_1fd
    if-nez v1, :cond_206

    if-eqz v6, :cond_206

    .line 154
    const-string v7, "spoiler"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->removeClass(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    :cond_206
    if-eqz v6, :cond_20e

    .line 155
    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v6

    move-object v14, v6

    goto :goto_20f

    :cond_20e
    const/4 v14, 0x0

    :goto_20f
    if-nez v14, :cond_213

    const/4 v7, 0x0

    goto :goto_220

    .line 162
    :cond_213
    move-object v6, v3

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v6, v5}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 157
    new-instance v7, Lcom/lagradost/quicknovel/UserReview;

    move-object v13, v7

    invoke-direct/range {v13 .. v20}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    :goto_220
    if-eqz v7, :cond_af

    .line 399
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_af

    .line 417
    :cond_227
    check-cast v4, Ljava/util/List;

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 244
    iget v3, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_84

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 245
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/fictions/search?title="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, p1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_83

    return-object v2

    :cond_83
    move-object v2, v0

    :goto_84
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 247
    const-string v3, "div.fiction-list-item"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 445
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 454
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a2
    :goto_a2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ef

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 453
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 248
    const-string v5, "> div.search-content"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_be

    .line 249
    const-string v7, "> h2.fiction-title > a"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    goto :goto_bf

    :cond_be
    move-object v7, v6

    :goto_bf
    if-eqz v7, :cond_c7

    .line 251
    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    move-object v10, v8

    goto :goto_c8

    :cond_c7
    move-object v10, v6

    :goto_c8
    if-nez v10, :cond_cb

    goto :goto_e9

    :cond_cb
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 252
    const-string v6, "href"

    invoke-virtual {v7, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 254
    move-object v9, v2

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v6, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;

    invoke-direct {v6, v2, v4, v5}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)V

    move-object v13, v6

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_e9
    if-eqz v6, :cond_a2

    .line 453
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 457
    :cond_ef
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.RelatedData (com.lagradost.quicknovel.providers.RoyalRoadProvider$RelatedData)
.class public final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;
.super Ljava/lang/Object;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RelatedData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001BM\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0012J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\nH\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJV\u0010\u001d\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001\u00a2\u0006\u0002\u0010\u001eJ\u0013\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020\nH\u00d6\u0001J\t\u0010#\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u0013\u001a\u0004\u0008\u0011\u0010\u0012R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\rR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\r\u00a8\u0006$"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;",
        "",
        "synopsis",
        "",
        "overallScore",
        "",
        "cover",
        "title",
        "url",
        "id",
        "",
        "(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V",
        "getCover",
        "()Ljava/lang/String;",
        "getId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getOverallScore",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getSynopsis",
        "getTitle",
        "getUrl",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;",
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
.field private final cover:Ljava/lang/String;

.field private final id:Ljava/lang/Integer;

.field private final overallScore:Ljava/lang/Double;

.field private final synopsis:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "synopsis"
        .end annotation
    .end param
    .param p2    # Ljava/lang/Double;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "overallScore"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "url"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "id"
        .end annotation
    .end param

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    .line 172
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    .line 174
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    .line 176
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    .line 178
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    .line 180
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    :cond_c
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    :cond_21
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_28

    iget-object p6, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    :cond_28
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->copy(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;
    .registers 15
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "synopsis"
        .end annotation
    .end param
    .param p2    # Ljava/lang/Double;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "overallScore"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "title"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "url"
        .end annotation
    .end param
    .param p6    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "id"
        .end annotation
    .end param

    new-instance v7, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    move-object v0, v7

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;-><init>(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v7
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4e

    return v2

    :cond_4e
    return v0
.end method

.method public final getCover()Ljava/lang/String;
    .registers 2

    .line 175
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/Integer;
    .registers 2

    .line 181
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getOverallScore()Ljava/lang/Double;
    .registers 2

    .line 173
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    return-object v0
.end method

.method public final getSynopsis()Ljava/lang/String;
    .registers 2

    .line 171
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 177
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 179
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    if-nez v2, :cond_46

    goto :goto_4a

    :cond_46
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_4a
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->synopsis:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->overallScore:Ljava/lang/Double;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->cover:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->title:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->url:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->id:Ljava/lang/Integer;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "RelatedData(synopsis="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", overallScore="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cover="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x108,
        0x11a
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.RoyalRoadProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nRoyalRoadProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RoyalRoadProvider.kt\ncom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 MainAPI.kt\ncom/lagradost/quicknovel/MainAPIKt\n*L\n1#1,389:1\n1549#2:390\n1620#2,3:391\n54#3,4:394\n*S KotlinDebug\n*F\n+ 1 RoyalRoadProvider.kt\ncom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2\n*L\n308#1:390\n308#1:391,3\n309#1:394,4\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider$load$2"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0
    }
    l = {
        0x11b
    }
    m = "invokeSuspend"
    n = {
        "$this$newStreamResponse"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field final synthetic $fictionId:Ljava/lang/Integer;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Ljava/lang/Integer;",
            "Lorg/jsoup/nodes/Document;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$fictionId:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$fictionId:Ljava/lang/Integer;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 282
    iget v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1f

    if-ne v1, v2, :cond_17

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/StreamResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/StreamResponse;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3d

    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 283
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$fictionId:Ljava/lang/Integer;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->label:I

    invoke-static {v1, v3, v4}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->access$loadRelated(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3a

    return-object v0

    :cond_3a
    move-object v0, p1

    move-object p1, v1

    move-object v1, v0

    :goto_3d
    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 285
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v0, "div.col-md-8 > div.margin-bottom-10 > span.label"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    .line 286
    invoke-virtual {p1}, Lorg/jsoup/select/Elements;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    .line 287
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->hasText()Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 288
    move-object v3, v1

    check-cast v3, Lcom/lagradost/quicknovel/LoadResponse;

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 292
    :cond_6d
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v0, "ul.list-unstyled"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    invoke-virtual {p1, v2}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jsoup/nodes/Element;

    .line 293
    const-string v0, "> li"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    .line 294
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/util/List;

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/jsoup/nodes/Element;

    const/4 v0, 0x0

    if-eqz p1, :cond_b8

    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b8

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v3, ","

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_b8

    const/4 v12, 0x4

    const/4 v13, 0x0

    const-string v9, "."

    const-string v10, ""

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b8

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_b9

    :cond_b8
    move-object p1, v0

    :goto_b9
    invoke-virtual {v1, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setViews(Ljava/lang/Integer;)V

    .line 296
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.fic-header > div > .cover-art-container > img"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p1

    if-eqz p1, :cond_cd

    .line 297
    const-string v2, "src"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_ce

    :cond_cd
    move-object p1, v0

    .line 295
    :goto_ce
    invoke-virtual {v1, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 299
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.description > div"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    .line 300
    const-string v2, "> p"

    invoke-virtual {p1, v2}, Lorg/jsoup/select/Elements;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 301
    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_100

    invoke-virtual {p1}, Lorg/jsoup/select/Elements;->hasText()Z

    move-result v3

    if-eqz v3, :cond_100

    .line 302
    invoke-virtual {p1}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v4

    const-string p1, "text(...)"

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v5, "\n"

    const-string v6, "\n\n"

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_11a

    .line 304
    :cond_100
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    const-string p1, "\n\n"

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    sget-object p1, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;

    move-object v8, p1

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 301
    :goto_11a
    invoke-virtual {v1, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 306
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "h4.font-white > span > a"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p1

    if-eqz p1, :cond_12c

    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object p1

    goto :goto_12d

    :cond_12c
    move-object p1, v0

    :goto_12d
    invoke-virtual {v1, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 307
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "span.font-red-sunglo"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p1

    if-eqz p1, :cond_141

    const-string v2, "data-content"

    invoke-virtual {p1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_142

    :cond_141
    move-object p1, v0

    .line 308
    :goto_142
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v3, "span.tags > a"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v3, "select(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 390
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 391
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_162
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_176

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 392
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 308
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    .line 392
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_162

    .line 393
    :cond_176
    check-cast v3, Ljava/util/List;

    .line 308
    invoke-virtual {v1, v3}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    if-eqz p1, :cond_1a3

    .line 311
    :try_start_17d
    move-object v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/16 v5, 0x2f

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v2, "substring(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_1a3

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    const/16 v0, 0xc8

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    .line 310
    :cond_1a3
    invoke-virtual {v1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRating(Ljava/lang/Integer;)V

    .line 312
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1a8
    .catch Ljava/lang/Exception; {:try_start_17d .. :try_end_1a8} :catch_1a8

    .line 313
    :catch_1a8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.AnonymousClass2.AnonymousClass1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$load$2$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;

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

    .line 304
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object p1

    const-string v0, "text(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 304
    check-cast p1, Lorg/jsoup/nodes/Element;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$2$1;->invoke(Lorg/jsoup/nodes/Element;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.C01741 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0
    }
    l = {
        0x173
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.C01751 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0xd7
    }
    m = "loadMainPage"
    n = {
        "this",
        "orderBy",
        "url"
    }
    s = {
        "L$0",
        "L$1",
        "L$2"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.C01761 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadRelated$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadRelated(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0
    }
    l = {
        0xbb
    }
    m = "loadRelated"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->access$loadRelated(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.C01771 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x69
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadReviews(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider.C01781 (com.lagradost.quicknovel.providers.RoyalRoadProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "RoyalRoadProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.RoyalRoadProvider"
    f = "RoyalRoadProvider.kt"
    i = {
        0x0
    }
    l = {
        0xf5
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider$load$data$1$1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$load$data$1$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $td:Lorg/jsoup/select/Elements;


# direct methods
.method constructor <init>(Lorg/jsoup/select/Elements;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;->$td:Lorg/jsoup/select/Elements;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 277
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 4

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$load$data$1$1;->$td:Lorg/jsoup/select/Elements;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    const-string v1, "> a > time"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    :goto_1c
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic $head:Lorg/jsoup/nodes/Element;

.field final synthetic $orderBy:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;)V
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$orderBy:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$head:Lorg/jsoup/nodes/Element;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 224
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 6

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 226
    :try_start_6
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$orderBy:Ljava/lang/String;

    const-string v2, "latest-updates"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 227
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$head:Lorg/jsoup/nodes/Element;

    const-string v2, "> ul.list-unstyled > li.list-item > a > span"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_33

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    goto :goto_34

    .line 229
    :cond_1f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "div.stats > div.col-sm-6 > span"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1
    :try_end_32
    .catchall {:try_start_6 .. :try_end_32} :catchall_33

    goto :goto_34

    :catchall_33
    :cond_33
    move-object v1, v0

    .line 225
    :goto_34
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/SearchResponse;->setLatestChapter(Ljava/lang/String;)V

    .line 235
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$head:Lorg/jsoup/nodes/Element;

    const-string v2, "> div.stats"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_76

    const-string v2, "> div"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    if-eqz v1, :cond_76

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_76

    const-string v2, "> span"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_76

    .line 236
    const-string v2, "title"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_76

    invoke-static {v1}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_76

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/16 v2, 0xc8

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_77

    :cond_76
    move-object v1, v0

    .line 234
    :goto_77
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/SearchResponse;->setRating(Ljava/lang/Integer;)V

    .line 237
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v3, "> figure > a > img"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_8e

    const-string v0, "src"

    invoke-virtual {v2, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_8e
    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider$loadRelated$2$1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$loadRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->loadRelated(Ljava/lang/Integer;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $data:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;->$data:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 189
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$loadRelated$2$1;->$data:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$RelatedData;->getCover()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider$search$2$1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RoyalRoadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic $head:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)V
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->$head:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 254
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 6

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "> figure.text-center > a > img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    const-string v3, "src"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1c

    :cond_1b
    move-object v1, v2

    :goto_1c
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 257
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$search$2$1;->$head:Lorg/jsoup/nodes/Element;

    const-string v1, "> div.stats"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_61

    const-string v1, "> div"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    if-eqz v0, :cond_61

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_61

    const-string v1, "> span"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_61

    .line 258
    const-string v1, "title"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-static {v0}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_61

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/16 v1, 0xc8

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 256
    :cond_61
    invoke-virtual {p1, v2}, Lcom/lagradost/quicknovel/SearchResponse;->setRating(Ljava/lang/Integer;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.RoyalRoadProvider$special$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.RoyalRoadProvider$special$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/RoyalRoadProvider$special$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/RoyalRoadProvider;-><init>()V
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 RoyalRoadProvider.kt\ncom/lagradost/quicknovel/providers/RoyalRoadProvider\n*L\n1#1,328:1\n94#2:329\n*E\n"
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
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lkotlin/Pair;

    .line 329
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lkotlin/Pair;

    .line 329
    invoke-virtual {p2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
