###### Class com.lagradost.quicknovel.providers.SyosetuProvider (com.lagradost.quicknovel.providers.SyosetuProvider)
.class public final Lcom/lagradost/quicknovel/providers/SyosetuProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSyosetuProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SyosetuProvider.kt\ncom/lagradost/quicknovel/providers/SyosetuProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,223:1\n1#2:224\n1#2:239\n1#2:276\n1549#3:225\n1620#3,3:226\n1603#3,9:229\n1855#3:238\n1856#3:240\n1612#3:241\n1549#3:242\n1620#3,3:243\n1559#3:246\n1590#3,4:247\n1549#3:251\n1620#3,3:252\n533#3,4:255\n538#3:261\n1549#3:262\n1620#3,3:263\n1603#3,9:266\n1855#3:275\n1856#3:277\n1612#3:278\n1549#3:279\n1620#3,3:280\n1559#3:283\n1590#3,4:284\n1064#4,2:259\n*S KotlinDebug\n*F\n+ 1 SyosetuProvider.kt\ncom/lagradost/quicknovel/providers/SyosetuProvider\n*L\n125#1:239\n207#1:276\n97#1:225\n97#1:226,3\n125#1:229,9\n125#1:238\n125#1:240\n125#1:241\n130#1:242\n130#1:243,3\n133#1:246\n133#1:247,4\n150#1:251\n150#1:252,3\n187#1:255,4\n187#1:261\n190#1:262\n190#1:263,3\n207#1:266,9\n207#1:275\n207#1:277\n207#1:278\n212#1:279\n212#1:280,3\n215#1:283\n215#1:284,4\n187#1:259,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001:\u0001?B\u0005\u00a2\u0006\u0002\u0010\u0002J$\u0010%\u001a\u0008\u0012\u0004\u0012\u00020&0\u00122\u0006\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000eH\u0082@\u00a2\u0006\u0002\u0010*J\u0016\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010.J\u0018\u0010/\u001a\u0004\u0018\u00010\u000e2\u0006\u0010-\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010.J4\u00100\u001a\u0002012\u0006\u00102\u001a\u00020\u00082\u0008\u00103\u001a\u0004\u0018\u00010\u000e2\u0008\u00104\u001a\u0004\u0018\u00010\u000e2\u0008\u00105\u001a\u0004\u0018\u00010\u000eH\u0096@\u00a2\u0006\u0002\u00106J\u001c\u00107\u001a\u0008\u0012\u0004\u0012\u0002080\u00122\u0006\u00109\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010.J\u001a\u0010:\u001a\u0004\u0018\u00010\u000e2\u0008\u0010;\u001a\u0004\u0018\u00010\u000eH\u0082@\u00a2\u0006\u0002\u0010.J\"\u0010<\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00122\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0012H\u0082@\u00a2\u0006\u0002\u0010>R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R&\u0010\u0011\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00130\u0012X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0016\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0010R#\u0010\u0018\u001a\n \u001a*\u0004\u0018\u00010\u00190\u00198BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u001e\u001a\u0004\u0008\u001b\u0010\u001cR\u0014\u0010\u001f\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0010R\u000e\u0010!\u001a\u00020\u000eX\u0082D\u00a2\u0006\u0002\n\u0000R&\u0010\"\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00130\u0012X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010\u0015R\u000e\u0010$\u001a\u00020\u000eX\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006@"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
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
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "getMapper",
        "()Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "mapper$delegate",
        "Lkotlin/Lazy;",
        "name",
        "getName",
        "ncodeUrl",
        "orderBys",
        "getOrderBys",
        "translateUrl",
        "getChapters",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "baseUrl",
        "(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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
        "translateToEn",
        "text",
        "translateToEnBulk",
        "texts",
        "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "RawNovelItem",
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

.field private final mapper$delegate:Lkotlin/Lazy;

.field private final name:Ljava/lang/String;

.field private final ncodeUrl:Ljava/lang/String;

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

.field private final translateUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 11

    .line 14
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 15
    const-string v0, "Syosetu"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->name:Ljava/lang/String;

    .line 16
    const-string v0, "https://yomou.syosetu.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mainUrl:Ljava/lang/String;

    .line 17
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_syosetu:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->iconId:I

    .line 18
    sget v0, Lcom/lagradost/quicknovel/common/R$color;->white:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->iconBackgroundId:I

    .line 19
    const-string v0, "en"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->lang:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->hasMainPage:Z

    .line 21
    const-string v1, "https://ncode.syosetu.com"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->ncodeUrl:Ljava/lang/String;

    .line 22
    const-string v1, "https://translate.googleapis.com/translate_a/single"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateUrl:Ljava/lang/String;

    .line 24
    sget-object v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mapper$delegate:Lkotlin/Lazy;

    const/16 v1, 0x16

    .line 29
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Isekai Fantasy"

    const-string v3, "i2"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 30
    const-string v2, "Isekai Romance"

    const-string v4, "i1"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 31
    const-string v2, "Isekai Lit/SF/Other"

    const-string v4, "io"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 32
    const-string v2, "High Fantasy"

    const-string v5, "201"

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v1, v5

    .line 33
    const-string v2, "Low Fantasy"

    const-string v6, "202"

    invoke-static {v2, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v6, 0x4

    aput-object v2, v1, v6

    .line 34
    const-string v2, "Romance (Fantasy World)"

    const-string v7, "101"

    invoke-static {v2, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v7, 0x5

    aput-object v2, v1, v7

    .line 35
    const-string v2, "Romance (Real World)"

    const-string v8, "102"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v8, 0x6

    aput-object v2, v1, v8

    .line 36
    const-string v2, "Action"

    const-string v9, "306"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v9, 0x7

    aput-object v2, v1, v9

    .line 37
    const-string v2, "Comedy"

    const-string v9, "307"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x8

    aput-object v2, v1, v9

    .line 38
    const-string v2, "Mystery"

    const-string v9, "304"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x9

    aput-object v2, v1, v9

    .line 39
    const-string v2, "Horror"

    const-string v9, "305"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xa

    aput-object v2, v1, v9

    .line 40
    const-string v2, "Historical"

    const-string v9, "303"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xb

    aput-object v2, v1, v9

    .line 41
    const-string v2, "Human Drama"

    const-string v9, "302"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xc

    aput-object v2, v1, v9

    .line 42
    const-string v2, "Literary Fiction"

    const-string v9, "301"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xd

    aput-object v2, v1, v9

    .line 43
    const-string v2, "VR Game"

    const-string v9, "401"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xe

    aput-object v2, v1, v9

    .line 44
    const-string v2, "Science Fiction"

    const-string v9, "403"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xf

    aput-object v2, v1, v9

    .line 45
    const-string v2, "Space"

    const-string v9, "402"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x10

    aput-object v2, v1, v9

    .line 46
    const-string v2, "Panic/Disaster"

    const-string v9, "404"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x11

    aput-object v2, v1, v9

    .line 47
    const-string v2, "Fairy Tale"

    const-string v9, "9901"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x12

    aput-object v2, v1, v9

    .line 48
    const-string v2, "Poetry"

    const-string v9, "9902"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x13

    aput-object v2, v1, v9

    .line 49
    const-string v2, "Essay"

    const-string v9, "9903"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x14

    aput-object v2, v1, v9

    .line 50
    const-string v2, "Other"

    const-string v9, "9999"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x15

    aput-object v2, v1, v9

    .line 28
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mainCategories:Ljava/util/List;

    .line 54
    new-array v1, v8, [Lkotlin/Pair;

    const-string v2, "All Time"

    const-string v8, "total"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 55
    const-string v2, "Daily"

    const-string v3, "daily"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 56
    const-string v0, "Weekly"

    const-string v2, "weekly"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v4

    .line 57
    const-string v0, "Monthly"

    const-string v2, "monthly"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v5

    .line 58
    const-string v0, "Quarterly"

    const-string v2, "quarter"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v6

    .line 59
    const-string v0, "Yearly"

    const-string v2, "yearly"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v7

    .line 53
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getChapters(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 4

    .line 14
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getChapters(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$translateToEn(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 14
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$translateToEnBulk(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 14
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final getChapters(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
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

    move-object/from16 v1, p3

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 171
    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    const/4 v15, 0x0

    const-string v14, "href"

    const/4 v12, 0x0

    const-string v13, "/"

    const/4 v11, 0x1

    if-eqz v3, :cond_4d

    if-ne v3, v11, :cond_45

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v20, v12

    move-object/from16 v21, v13

    move-object/from16 v22, v14

    move-object/from16 v23, v15

    goto/16 :goto_d9

    :cond_45
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4d
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 172
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->ncodeUrl:Ljava/lang/String;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object/from16 v5, p2

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v13

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 174
    const-string v3, ".c-pager__item--last"

    move-object/from16 v5, p1

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_e0

    .line 176
    invoke-virtual {v3, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 177
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v5, "http"

    const/4 v6, 0x2

    invoke-static {v3, v5, v12, v6, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_81

    goto :goto_94

    :cond_81
    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->ncodeUrl:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_94
    move-object/from16 v17, v3

    .line 178
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->L$1:Ljava/lang/Object;

    iput v11, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    move-object/from16 v11, v16

    const-wide/16 v18, 0x0

    move/from16 v20, v12

    move-object/from16 v21, v13

    move-wide/from16 v12, v18

    move-object/from16 v22, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v23, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v24, v4

    move-object/from16 v4, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v24

    if-ne v2, v3, :cond_d6

    return-object v3

    :cond_d6
    move-object v3, v1

    move-object v1, v2

    move-object v2, v0

    :goto_d9
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    goto :goto_eb

    :cond_e0
    move/from16 v20, v12

    move-object/from16 v21, v13

    move-object/from16 v22, v14

    move-object/from16 v23, v15

    move-object v2, v0

    move-object v3, v1

    move-object v1, v5

    .line 183
    :goto_eb
    const-string v4, ".p-eplist__sublist a, .novel_sublist2 a"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v4, "select(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/util/List;

    .line 184
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_162

    move-object/from16 v4, v22

    .line 185
    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_162

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 186
    new-array v5, v1, [Ljava/lang/String;

    move-object/from16 v10, v21

    aput-object v10, v5, v20

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_165

    .line 255
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v4

    .line 256
    :cond_124
    :goto_124
    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_151

    .line 257
    invoke-interface {v4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v15

    .line 258
    move-object v5, v15

    check-cast v5, Ljava/lang/String;

    .line 187
    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_124

    move/from16 v12, v20

    .line 259
    :goto_13b
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v12, v6, :cond_153

    invoke-interface {v5, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    int-to-char v6, v6

    int-to-char v6, v6

    .line 187
    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-nez v6, :cond_14e

    goto :goto_124

    :cond_14e
    add-int/lit8 v12, v12, 0x1

    goto :goto_13b

    :cond_151
    move-object/from16 v15, v23

    :cond_153
    check-cast v15, Ljava/lang/String;

    if-eqz v15, :cond_165

    .line 188
    invoke-static {v15}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_165

    .line 183
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_167

    :cond_162
    move-object/from16 v10, v21

    const/4 v1, 0x1

    :cond_165
    move/from16 v12, v20

    .line 190
    :goto_167
    new-instance v4, Lkotlin/ranges/IntRange;

    invoke-direct {v4, v1, v12}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v4, Ljava/lang/Iterable;

    .line 262
    new-instance v1, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 263
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_17f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c5

    move-object v5, v4

    check-cast v5, Lkotlin/collections/IntIterator;

    invoke-virtual {v5}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v5

    .line 191
    move-object v11, v2

    check-cast v11, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Episode "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0xc

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v11 .. v17}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v5

    .line 264
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_17f

    .line 265
    :cond_1c5
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 62
    iget v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    const/4 v5, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_42

    if-ne v4, v7, :cond_3a

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    :try_start_35
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_38} :catch_123

    goto/16 :goto_b6

    :cond_3a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_42
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 63
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_125

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_52

    goto/16 :goto_125

    .line 65
    :cond_52
    :try_start_52
    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 66
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateUrl:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "?client=gtx&sl=ja&tl=en&dt=t&q="

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 67
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    const/4 v8, 0x2

    .line 68
    new-array v8, v8, [Lkotlin/Pair;

    const-string v9, "User-Agent"

    const-string v10, "Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.93 Safari/537.36"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v5

    .line 69
    const-string v9, "Accept"

    const-string v10, "application/json"

    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v7

    .line 67
    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v18

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->L$1:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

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

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object v5, v2

    move-object v2, v6

    move-object/from16 v6, v18

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_b4

    return-object v2

    :cond_b4
    move-object v2, v3

    move-object v3, v0

    .line 62
    :goto_b6
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 70
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 72
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 73
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    .line 74
    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_104

    .line 75
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v5

    if-eqz v5, :cond_104

    .line 76
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_da
    :goto_da
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_104

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fasterxml/jackson/databind/JsonNode;

    if-eqz v5, :cond_f3

    .line 77
    invoke-virtual {v5, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_f3

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    goto :goto_f4

    :cond_f3
    const/4 v5, 0x0

    .line 78
    :goto_f4
    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_da

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_100

    goto :goto_da

    :cond_100
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_da

    .line 81
    :cond_104
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 82
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_120

    move-object v2, v1

    :cond_120
    check-cast v2, Ljava/lang/String;
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_122} :catch_123

    goto :goto_124

    :catch_123
    move-object v2, v1

    :goto_124
    return-object v2

    :cond_125
    :goto_125
    return-object v1
.end method

.method private final translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 88
    iget v5, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_48

    if-eq v5, v7, :cond_3c

    if-ne v5, v6, :cond_34

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_da

    :cond_34
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3c
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_79

    :cond_48
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 89
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 91
    :cond_56
    move-object v8, v1

    check-cast v8, Ljava/lang/Iterable;

    const-string v2, "\n---LN---\n"

    move-object v9, v2

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 92
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$1:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    invoke-direct {v0, v2, v3}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_78

    return-object v4

    :cond_78
    move-object v5, v0

    .line 88
    :goto_79
    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_c5

    .line 95
    check-cast v2, Ljava/lang/CharSequence;

    new-instance v7, Lkotlin/text/Regex;

    const-string v8, "\\n\\s*---LN---\\s*\\n"

    invoke-direct {v7, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v2, v8}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v2

    .line 96
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_c5

    .line 97
    check-cast v2, Ljava/lang/Iterable;

    .line 225
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 226
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 227
    check-cast v3, Ljava/lang/String;

    .line 97
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 227
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a8

    .line 228
    :cond_c2
    check-cast v1, Ljava/util/List;

    return-object v1

    .line 101
    :cond_c5
    new-instance v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;

    const/4 v7, 0x0

    invoke-direct {v2, v1, v5, v7}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$0:Ljava/lang/Object;

    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->L$1:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    invoke-static {v2, v3}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_da

    return-object v4

    :cond_da
    :goto_da
    return-object v2
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 18
    iget v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 17
    iget v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getLang()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->lang:Ljava/lang/String;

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

    .line 28
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->name:Ljava/lang/String;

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

    .line 53
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->orderBys:Ljava/util/List;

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 141
    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    const/4 v14, 0x0

    packed-switch v3, :pswitch_data_24c

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_31
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_243

    :pswitch_36
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v7, Lorg/jsoup/nodes/Document;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v1

    move-object v11, v8

    move-object v8, v9

    move-object v1, v14

    move-object v12, v15

    move-object v9, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v3

    goto/16 :goto_211

    :pswitch_60
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/jsoup/nodes/Document;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v7

    move-object v12, v15

    move-object v7, v6

    move-object v6, v5

    move-object v5, v3

    move-object v3, v4

    move-object v4, v1

    move-object v1, v14

    goto/16 :goto_1ee

    :pswitch_85
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/jsoup/nodes/Document;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v7

    move-object v12, v15

    move-object v7, v6

    move-object v6, v5

    move-object v5, v1

    move-object v1, v14

    goto/16 :goto_1d6

    :pswitch_a8
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v7, Lorg/jsoup/nodes/Document;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v15

    move-object/from16 v21, v4

    move-object v4, v3

    move-object/from16 v3, v21

    move-object/from16 v22, v9

    move-object v9, v8

    move-object/from16 v8, v22

    goto/16 :goto_1b2

    :pswitch_d4
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v3

    move-object v12, v15

    goto :goto_129

    :pswitch_e2
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 142
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->ncodeUrl:Ljava/lang/String;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    move-object/from16 v5, p1

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    .line 143
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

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

    move-object/from16 v20, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v20

    if-ne v3, v12, :cond_126

    return-object v12

    :cond_126
    move-object v4, v0

    move-object v8, v1

    move-object v1, v3

    :goto_129
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 145
    const-string v3, ".p-novel__title, .novel_title"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_13c

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    goto :goto_13d

    :cond_13c
    const/4 v14, 0x0

    :goto_13d
    if-eqz v14, :cond_244

    .line 148
    const-string v3, "#novel_ex, .p-novel__summary"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_14c

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_14d

    :cond_14c
    const/4 v3, 0x0

    .line 149
    :goto_14d
    const-string v5, ".p-novel__author a, .novel_writername a"

    invoke-virtual {v1, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_15a

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    goto :goto_15b

    :cond_15a
    const/4 v5, 0x0

    .line 150
    :goto_15b
    const-string v6, ".p-novel__tag a, .novel_key a"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    const-string v7, "select(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .line 251
    new-instance v7, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v6, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 252
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_179
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_18d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 253
    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 150
    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    .line 253
    invoke-interface {v7, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_179

    .line 254
    :cond_18d
    check-cast v7, Ljava/util/List;

    .line 152
    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    invoke-direct {v4, v14, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_1a7

    return-object v12

    :cond_1a7
    move-object v9, v8

    move-object v8, v4

    move-object v4, v7

    move-object v7, v1

    move-object v1, v6

    move-object v6, v14

    move-object/from16 v21, v5

    move-object v5, v3

    move-object/from16 v3, v21

    :goto_1b2
    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_1b7

    goto :goto_1b8

    :cond_1b7
    move-object v6, v1

    .line 153
    :goto_1b8
    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v10, 0x3

    iput v10, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    invoke-direct {v8, v5, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v12, :cond_1d1

    return-object v12

    :cond_1d1
    move-object/from16 v21, v6

    move-object v6, v3

    move-object/from16 v3, v21

    .line 141
    :goto_1d6
    check-cast v5, Ljava/lang/String;

    .line 154
    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v10, 0x4

    iput v10, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    invoke-direct {v8, v4, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v12, :cond_1ee

    return-object v12

    .line 141
    :cond_1ee
    :goto_1ee
    check-cast v4, Ljava/util/List;

    .line 156
    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v10, 0x5

    iput v10, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    invoke-direct {v8, v7, v9, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getChapters(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v12, :cond_208

    return-object v12

    :cond_208
    move-object v11, v9

    move-object v9, v3

    move-object/from16 v21, v7

    move-object v7, v4

    move-object v4, v5

    move-object v5, v6

    move-object/from16 v6, v21

    .line 141
    :goto_211
    check-cast v10, Ljava/util/List;

    .line 158
    move-object v13, v8

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v14, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;

    const/4 v8, 0x0

    move-object v3, v14

    invoke-direct/range {v3 .. v8}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object v8, v14

    check-cast v8, Lkotlin/jvm/functions/Function2;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v1, 0x6

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v1, 0x8

    const/4 v14, 0x0

    move-object v3, v13

    move-object v4, v9

    move-object v5, v11

    move-object v6, v10

    move-object v9, v2

    move v10, v1

    move-object v11, v14

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_243

    return-object v12

    :cond_243
    :goto_243
    return-object v1

    .line 146
    :cond_244
    new-instance v1, Lcom/lagradost/quicknovel/ErrorLoadingException;

    const-string v2, "Title not found"

    invoke-direct {v1, v2}, Lcom/lagradost/quicknovel/ErrorLoadingException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_e2
        :pswitch_d4
        :pswitch_a8
        :pswitch_85
        :pswitch_60
        :pswitch_36
        :pswitch_31
    .end packed-switch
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

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 195
    iget v3, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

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

    .line 196
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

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

    .line 197
    const-string v1, ".p-novel__body, #novel_honbun"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-nez v0, :cond_71

    const/4 v0, 0x0

    return-object v0

    .line 198
    :cond_71
    const-string v1, ".p-novel__parent, .p-novel__number, .c-ad, .p-novel__action, .novel_bn"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 200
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

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 110
    iget v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    const/4 v13, 0x0

    const/16 v14, 0xa

    const/4 v12, 0x0

    const/4 v11, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_5f

    if-eq v4, v6, :cond_4c

    if-ne v4, v11, :cond_44

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1c4

    :cond_44
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4c
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v1

    move-object v1, v4

    move-object/from16 v21, v12

    move-object v4, v2

    move-object v2, v15

    goto/16 :goto_122

    :cond_5f
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    if-nez p3, :cond_67

    .line 116
    const-string v2, "total"

    goto :goto_69

    :cond_67
    move-object/from16 v2, p3

    :goto_69
    if-eqz p2, :cond_7c

    .line 117
    move-object/from16 v4, p2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/2addr v4, v6

    if-eqz v4, :cond_79

    move-object/from16 v4, p2

    goto :goto_7a

    :cond_79
    move-object v4, v12

    :goto_7a
    if-nez v4, :cond_7e

    :cond_7c
    const-string v4, "i2"

    .line 119
    :cond_7e
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    .line 120
    const-string v7, "i"

    invoke-static {v4, v7, v13, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    const-string v8, "/?p="

    const-string v9, "_"

    if-eqz v7, :cond_b7

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-string v7, "substring(...)"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "/isekailist/type/"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_d6

    .line 121
    :cond_b7
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "/genrelist/type/"

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_d6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/rank"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 124
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    move v11, v2

    const/4 v2, 0x0

    move-object/from16 v21, v12

    move-object v12, v2

    const-wide/16 v16, 0x0

    move v2, v14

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

    move-result-object v4

    if-ne v4, v2, :cond_120

    return-object v2

    :cond_120
    move-object v5, v1

    move-object v1, v0

    :goto_122
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 125
    const-string v6, ".p-ranklist-item"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    const-string v6, "select(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 229
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 238
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_140
    :goto_140
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_183

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 237
    check-cast v7, Lorg/jsoup/nodes/Element;

    .line 126
    const-string v8, ".p-ranklist-item__title a"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-nez v7, :cond_157

    move-object/from16 v12, v21

    goto :goto_17d

    :cond_157
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 127
    new-instance v12, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v9, "text(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "href"

    invoke-virtual {v7, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "attr(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v12, v8, v7}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_17d
    if-eqz v12, :cond_140

    .line 237
    invoke-interface {v6, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_140

    .line 241
    :cond_183
    move-object v4, v6

    check-cast v4, Ljava/util/List;

    .line 130
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .line 242
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v6, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 243
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_19a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1ae

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 244
    check-cast v8, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    .line 130
    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v8

    .line 244
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_19a

    .line 245
    :cond_1ae
    check-cast v7, Ljava/util/List;

    .line 131
    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    invoke-direct {v1, v7, v3}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_1c0

    return-object v2

    :cond_1c0
    move-object v2, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v5

    .line 110
    :goto_1c4
    check-cast v2, Ljava/util/List;

    .line 133
    check-cast v1, Ljava/lang/Iterable;

    .line 246
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 248
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v13, 0x0

    :goto_1da
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_20f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v13, 0x1

    if-gez v13, :cond_1eb

    .line 249
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1eb
    check-cast v6, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    .line 134
    invoke-static {v2, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_1f9

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v8

    :cond_1f9
    move-object v10, v8

    .line 135
    move-object v9, v3

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getHref()Ljava/lang/String;

    move-result-object v11

    const/16 v14, 0xc

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    .line 249
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v13, v7

    goto :goto_1da

    .line 250
    :cond_20f
    check-cast v5, Ljava/util/List;

    .line 138
    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v1, v4, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v1
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 203
    iget v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    const/16 v14, 0xa

    const/4 v12, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_4f

    if-eq v3, v5, :cond_44

    if-ne v3, v12, :cond_3c

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_145

    :cond_3c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_44
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v3

    move-object v3, v1

    move-object v1, v15

    goto :goto_a7

    :cond_4f
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 204
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p1 .. p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/search.php?search_type=novel&word="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&order=hyoka"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 205
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move v1, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move v1, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object v1, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_a6

    return-object v1

    :cond_a6
    move-object v4, v0

    :goto_a7
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 207
    const-string v5, "div.searchkekka_box"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v5, "select(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 266
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 275
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_c5
    :goto_c5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_108

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 274
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 208
    const-string v7, ".novel_h a"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-nez v6, :cond_db

    const/4 v6, 0x0

    goto :goto_102

    :cond_db
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 209
    new-instance v7, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v9, "text(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "href"

    invoke-virtual {v6, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "attr(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v7, v8, v6}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v7

    :goto_102
    if-eqz v6, :cond_c5

    .line 274
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c5

    .line 278
    :cond_108
    move-object v3, v5

    check-cast v3, Ljava/util/List;

    .line 212
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .line 279
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 280
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_133

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 281
    check-cast v7, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    .line 212
    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v7

    .line 281
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    .line 282
    :cond_133
    check-cast v6, Ljava/util/List;

    .line 213
    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v2, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    invoke-direct {v4, v6, v2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_143

    return-object v1

    :cond_143
    move-object v1, v2

    move-object v2, v4

    .line 203
    :goto_145
    check-cast v1, Ljava/util/List;

    .line 215
    check-cast v3, Ljava/lang/Iterable;

    .line 283
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 285
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    :goto_15b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_193

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    if-gez v5, :cond_16c

    .line 286
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_16c
    check-cast v6, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    .line 216
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_17a

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getTitle()Ljava/lang/String;

    move-result-object v5

    :cond_17a
    move-object v9, v5

    .line 217
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->getHref()Ljava/lang/String;

    move-result-object v10

    sget-object v5, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;

    move-object v12, v5

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    .line 286
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v5, v7

    goto :goto_15b

    .line 287
    :cond_193
    check-cast v4, Ljava/util/List;

    return-object v4
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.RawNovelItem (com.lagradost.quicknovel.providers.SyosetuProvider$RawNovelItem)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;
.super Ljava/lang/Object;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RawNovelItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0005J\t\u0010\t\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;",
        "",
        "title",
        "",
        "href",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getHref",
        "()Ljava/lang/String;",
        "getTitle",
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
.field private final href:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;
    .registers 4

    const-string v0, "title"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getHref()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$RawNovelItem;->href:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RawNovelItem(title="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", href="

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

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.SyosetuProvider$getChapters$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->getChapters(Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xb2
    }
    m = "getChapters"
    n = {
        "this",
        "baseNcode"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$getChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->access$getChapters(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lorg/jsoup/nodes/Document;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C01971 (com.lagradost.quicknovel.providers.SyosetuProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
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
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4
    }
    l = {
        0x8f,
        0x98,
        0x99,
        0x9a,
        0x9c,
        0x9e
    }
    m = "load"
    n = {
        "this",
        "fixedUrl",
        "this",
        "fixedUrl",
        "document",
        "jpTitle",
        "jpSynopsis",
        "jpAuthor",
        "jpTags",
        "this",
        "fixedUrl",
        "document",
        "jpAuthor",
        "jpTags",
        "translatedTitle",
        "this",
        "fixedUrl",
        "document",
        "jpAuthor",
        "translatedTitle",
        "translatedSynopsis",
        "this",
        "fixedUrl",
        "document",
        "jpAuthor",
        "translatedTitle",
        "translatedSynopsis",
        "translatedTags"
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
        "L$4",
        "L$5",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6"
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

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.SyosetuProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SyosetuProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider$load$2"
    f = "SyosetuProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field final synthetic $jpAuthor:Ljava/lang/String;

.field final synthetic $translatedSynopsis:Ljava/lang/String;

.field final synthetic $translatedTags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/jsoup/nodes/Document;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedSynopsis:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$jpAuthor:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedTags:Ljava/util/List;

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

    new-instance v6, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedSynopsis:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$jpAuthor:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedTags:Ljava/util/List;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/nodes/Document;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 158
    iget v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->label:I

    if-nez v0, :cond_59

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 159
    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 160
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedSynopsis:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$jpAuthor:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 162
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, ".p-novel__type, #noveltype_notend"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    goto :goto_2e

    :cond_2d
    move-object v1, v2

    :goto_2e
    if-nez v1, :cond_31

    goto :goto_32

    :cond_31
    move-object v0, v1

    .line 164
    :goto_32
    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "\u5b8c\u7d50"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v1, v3, v4, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    move-object v0, p1

    check-cast v0, Lcom/lagradost/quicknovel/LoadResponse;

    const-string v1, "complete"

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    goto :goto_51

    .line 165
    :cond_49
    move-object v0, p1

    check-cast v0, Lcom/lagradost/quicknovel/LoadResponse;

    const-string v1, "ongoing"

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 167
    :goto_51
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$load$2;->$translatedTags:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 168
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 158
    :cond_59
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C01981 (com.lagradost.quicknovel.providers.SyosetuProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {}
    l = {
        0xc4
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C01991 (com.lagradost.quicknovel.providers.SyosetuProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x7c,
        0x83
    }
    m = "loadMainPage"
    n = {
        "this",
        "url",
        "this",
        "url",
        "rawItems"
    }
    s = {
        "L$0",
        "L$1",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C02001 (com.lagradost.quicknovel.providers.SyosetuProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {
        0x0,
        0x1,
        0x1
    }
    l = {
        0xcd,
        0xd5
    }
    m = "search"
    n = {
        "this",
        "this",
        "rawItems"
    }
    s = {
        "L$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C02011 (com.lagradost.quicknovel.providers.SyosetuProvider$translateToEn$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEn(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x43
    }
    m = "translateToEn"
    n = {
        "this",
        "text"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEn$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->access$translateToEn(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.C02021 (com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SyosetuProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider"
    f = "SyosetuProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x5c,
        0x65
    }
    m = "translateToEnBulk"
    n = {
        "this",
        "texts"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$1;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider;->access$translateToEnBulk(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$3)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SyosetuProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->translateToEnBulk(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Ljava/lang/String;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSyosetuProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SyosetuProvider.kt\ncom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,223:1\n1549#2:224\n1620#2,3:225\n*S KotlinDebug\n*F\n+ 1 SyosetuProvider.kt\ncom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3\n*L\n102#1:224\n102#1:225,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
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
    c = "com.lagradost.quicknovel.providers.SyosetuProvider$translateToEnBulk$3"
    f = "SyosetuProvider.kt"
    i = {}
    l = {
        0x68
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $texts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->$texts:Ljava/util/List;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->$texts:Ljava/util/List;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/SyosetuProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 101
    iget v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_67

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 102
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->$texts:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->this$0:Lcom/lagradost/quicknovel/providers/SyosetuProvider;

    .line 224
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    move-object v10, v3

    check-cast v10, Ljava/util/Collection;

    .line 225
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_36
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 226
    check-cast v3, Ljava/lang/String;

    .line 103
    new-instance v4, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3$1$1;

    const/4 v5, 0x0

    invoke-direct {v4, v9, v3, v5}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3$1$1;-><init>(Lcom/lagradost/quicknovel/providers/SyosetuProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v6, v4

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 226
    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 227
    :cond_57
    check-cast v10, Ljava/util/List;

    .line 224
    check-cast v10, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 104
    iput v2, p0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$translateToEnBulk$3;->label:I

    invoke-static {v10, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_67

    return-object v0

    :cond_67
    :goto_67
    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider$mapper$2 (com.lagradost.quicknovel.providers.SyosetuProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "SyosetuProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;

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

    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 24
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.SyosetuProvider$search$2$1 (com.lagradost.quicknovel.providers.SyosetuProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SyosetuProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SyosetuProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;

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

    .line 217
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/SyosetuProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
