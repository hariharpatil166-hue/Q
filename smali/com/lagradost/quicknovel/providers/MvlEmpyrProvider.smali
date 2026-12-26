###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider (com.lagradost.quicknovel.providers.MvlEmpyrProvider)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;,
        Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;,
        Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;,
        Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMvlEmpyrProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,247:1\n120#2,10:248\n120#2,10:262\n11065#3:258\n11400#3,3:259\n1054#4:272\n1054#4:273\n1054#4:274\n1054#4:275\n1054#4:276\n1549#4:277\n1620#4,3:278\n766#4:281\n857#4,2:282\n1549#4:284\n1620#4,3:285\n1549#4:289\n1620#4,3:290\n1549#4:293\n1620#4,3:294\n1#5:288\n*S KotlinDebug\n*F\n+ 1 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n74#1:248,10\n112#1:262,10\n86#1:258\n86#1:259,3\n130#1:272\n131#1:273\n132#1:274\n133#1:275\n134#1:276\n141#1:277\n141#1:278,3\n151#1:281\n151#1:282,2\n152#1:284\n152#1:285,3\n220#1:289\n220#1:290,3\n222#1:293\n222#1:294,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0004789:B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#H\u0002J\u0010\u0010$\u001a\u00020\u00072\u0006\u0010%\u001a\u00020\u0007H\u0002J\u0014\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004H\u0082@\u00a2\u0006\u0002\u0010\'J\u0018\u0010(\u001a\u0004\u0018\u00010)2\u0006\u0010*\u001a\u00020\u0011H\u0096@\u00a2\u0006\u0002\u0010+J\u0018\u0010,\u001a\u0004\u0018\u00010\u00112\u0006\u0010*\u001a\u00020\u0011H\u0096@\u00a2\u0006\u0002\u0010+J4\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020\r2\u0008\u00100\u001a\u0004\u0018\u00010\u00112\u0008\u00101\u001a\u0004\u0018\u00010\u00112\u0008\u00102\u001a\u0004\u0018\u00010\u0011H\u0096@\u00a2\u0006\u0002\u00103J\u001c\u00104\u001a\u0008\u0012\u0004\u0012\u0002050\u00042\u0006\u00106\u001a\u00020\u0011H\u0096@\u00a2\u0006\u0002\u0010+R\u0016\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000c\u001a\u00020\rX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0014\u0010\u0010\u001a\u00020\u0011X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u0011X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0007X\u0082D\u00a2\u0006\u0002\n\u0000R&\u0010\u001c\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0011\u0012\u0004\u0012\u00020\u00110\u001d0\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\u00a8\u0006;"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "cachedNovels",
        "",
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;",
        "cachedNovelsFetchedAt",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "",
        "getIconId",
        "()Ljava/lang/Integer;",
        "mainUrl",
        "",
        "getMainUrl",
        "()Ljava/lang/String;",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "name",
        "getName",
        "novelsCacheMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "novelsCacheTtlMs",
        "orderBys",
        "Lkotlin/Pair;",
        "getOrderBys",
        "()Ljava/util/List;",
        "checkCaptcha",
        "",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "convertNovelId",
        "e",
        "getNovelsList",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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
        "CachedNovel",
        "MvlNovelItem",
        "WpPost",
        "WpPostAcf",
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
.field private cachedNovels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;",
            ">;"
        }
    .end annotation
.end field

.field private cachedNovelsFetchedAt:J

.field private final hasMainPage:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

.field private final name:Ljava/lang/String;

.field private final novelsCacheMutex:Lkotlinx/coroutines/sync/Mutex;

.field private final novelsCacheTtlMs:J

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


# direct methods
.method public constructor <init>()V
    .registers 6

    .line 16
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 17
    const-string v0, "MVLEMPYR"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->name:Ljava/lang/String;

    .line 18
    const-string v0, "https://www.mvlempyr.io"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->hasMainPage:Z

    .line 20
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_mvlempyr:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->iconId:I

    const/4 v1, 0x5

    .line 23
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Most Reviewed"

    const-string v3, "reviews"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 24
    const-string v2, "Latest Added"

    const-string v4, "latest"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 25
    const-string v2, "Best Rated"

    const-string v4, "rating"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 26
    const-string v2, "Chapter Count"

    const-string v4, "chapters"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 27
    const-string v2, "Random"

    const-string v4, "random"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x4

    aput-object v2, v1, v4

    .line 22
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->orderBys:Ljava/util/List;

    .line 30
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v1

    sget-object v2, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v1, v2, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const/4 v1, 0x0

    .line 31
    invoke-static {v3, v0, v1}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->novelsCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    const-wide/32 v0, 0x36ee80

    .line 32
    iput-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->novelsCacheTtlMs:J

    return-void
.end method

.method public static final synthetic access$getMapper$p(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object p0
.end method

.method public static final synthetic access$getNovelsList(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getNovelsList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final checkCaptcha(Lorg/jsoup/nodes/Document;)V
    .registers 3

    .line 167
    invoke-virtual {p1}, Lorg/jsoup/nodes/Document;->title()Ljava/lang/String;

    move-result-object p1

    .line 168
    const-string v0, "Attention Required! | Cloudflare"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "Just a moment..."

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    return-void

    .line 169
    :cond_15
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Captcha error, please open in webview"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final convertNovelId(J)J
    .registers 6

    const-wide/16 v0, 0x7

    .line 160
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    .line 161
    invoke-static {p1, p2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p1

    const-wide/32 v1, 0x773593fd

    .line 162
    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p2

    .line 163
    invoke-virtual {v0, p1, p2}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/math/BigInteger;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method private final getNovelsList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    instance-of v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;

    if-eqz v2, :cond_18

    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;

    invoke-direct {v2, v1, v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 72
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    const/4 v15, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v14, 0x0

    if-eqz v3, :cond_61

    if-eq v3, v6, :cond_54

    if-eq v3, v5, :cond_4b

    if-ne v3, v15, :cond_43

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    :try_start_3d
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_40} :catch_1e7

    move-object v6, v14

    goto/16 :goto_1d4

    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    :try_start_4f
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_52} :catch_1e7

    goto/16 :goto_c7

    :cond_54
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, v6

    goto :goto_74

    :cond_61
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 74
    iget-object v3, v1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->novelsCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 253
    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$1:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    invoke-interface {v3, v14, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_73

    return-object v4

    :cond_73
    move-object v0, v1

    .line 75
    :goto_74
    :try_start_74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 76
    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->cachedNovels:Ljava/util/List;

    if-eqz v8, :cond_89

    .line 77
    iget-wide v9, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->cachedNovelsFetchedAt:J

    sub-long/2addr v6, v9

    iget-wide v9, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->novelsCacheTtlMs:J
    :try_end_81
    .catchall {:try_start_74 .. :try_end_81} :catchall_1ec

    cmp-long v6, v6, v9

    if-gez v6, :cond_89

    .line 257
    invoke-interface {v3, v14}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v8

    .line 80
    :cond_89
    :try_start_89
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_8b
    .catchall {:try_start_89 .. :try_end_8b} :catchall_1ec

    .line 257
    invoke-interface {v3, v14}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 84
    :try_start_8e
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    const-string v17, "https://chap.heliosarchive.online/wp-json/wp/v2/mvl-novels?per_page=10000"

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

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

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v20, v4

    move-object/from16 v4, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v20

    if-ne v3, v4, :cond_c2

    return-object v4

    :cond_c2
    move-object/from16 v36, v3

    move-object v3, v0

    move-object/from16 v0, v36

    :goto_c7
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 85
    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-class v6, [Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    invoke-virtual {v5, v0, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    .line 86
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 258
    new-instance v5, Ljava/util/ArrayList;

    array-length v6, v0

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 259
    array-length v6, v0

    const/4 v7, 0x0

    move v8, v7

    :goto_e5
    if-ge v8, v6, :cond_1bb

    aget-object v9, v0, v8

    .line 87
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getAverageReview()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_fa

    invoke-static {v10}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v10

    if-eqz v10, :cond_fa

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    goto :goto_fc

    :cond_fa
    const-wide/16 v10, 0x0

    :goto_fc
    move-wide/from16 v24, v10

    .line 88
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getTotalReviews()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_111

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_111

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    move/from16 v26, v10

    goto :goto_113

    :cond_111
    move/from16 v26, v7

    .line 89
    :goto_113
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getTotalChapters()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_126

    invoke-static {v10}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_126

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10
    :try_end_123
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_123} :catch_1e7

    move/from16 v27, v10

    goto :goto_128

    :cond_126
    move/from16 v27, v7

    .line 91
    :goto_128
    :try_start_128
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getCreatedOn()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Ljava/time/OffsetDateTime;->parse(Ljava/lang/CharSequence;)Ljava/time/OffsetDateTime;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/OffsetDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v10
    :try_end_13a
    .catch Ljava/lang/Exception; {:try_start_128 .. :try_end_13a} :catch_13d

    :goto_13a
    move-wide/from16 v28, v10

    goto :goto_14f

    .line 94
    :catch_13d
    :try_start_13d
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getCreatedOn()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v10
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_13d .. :try_end_14b} :catch_14c

    goto :goto_13a

    :catch_14c
    const-wide/16 v10, 0x0

    goto :goto_13a

    .line 99
    :goto_14f
    :try_start_14f
    new-instance v10, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 100
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getName()Ljava/lang/String;

    move-result-object v21

    .line 101
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getSlug()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "/novel/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 102
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getNovelCode()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "https://assets.mvlempyr.app/images/600/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ".webp"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 107
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getGenre()Ljava/util/List;

    move-result-object v11

    if-nez v11, :cond_19b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    :cond_19b
    move-object/from16 v30, v11

    .line 108
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->getTags()Ljava/util/List;

    move-result-object v9

    if-nez v9, :cond_1a7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v9

    :cond_1a7
    move-object/from16 v31, v9

    const/16 v34, 0x200

    const/16 v35, 0x0

    const-wide/16 v32, 0x0

    move-object/from16 v20, v10

    .line 99
    invoke-direct/range {v20 .. v35}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;DILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 260
    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_e5

    .line 261
    :cond_1bb
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 112
    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->novelsCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 267
    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$0:Ljava/lang/Object;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$1:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->L$2:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    const/4 v6, 0x0

    invoke-interface {v5, v6, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1ce
    .catch Ljava/lang/Exception; {:try_start_14f .. :try_end_1ce} :catch_1e7

    if-ne v2, v4, :cond_1d1

    return-object v4

    :cond_1d1
    move-object v4, v0

    move-object v2, v3

    move-object v3, v5

    .line 113
    :goto_1d4
    :try_start_1d4
    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->cachedNovels:Ljava/util/List;

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->cachedNovelsFetchedAt:J

    .line 115
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1de
    .catchall {:try_start_1d4 .. :try_end_1de} :catchall_1e2

    .line 271
    :try_start_1de
    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    goto :goto_1eb

    :catchall_1e2
    move-exception v0

    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
    :try_end_1e7
    .catch Ljava/lang/Exception; {:try_start_1de .. :try_end_1e7} :catch_1e7

    .line 118
    :catch_1e7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_1eb
    return-object v4

    :catchall_1ec
    move-exception v0

    move-object v6, v14

    .line 257
    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 19
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 20
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->name:Ljava/lang/String;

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

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 32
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 173
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/4 v15, 0x4

    const/4 v14, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v11, 0x0

    if-eqz v3, :cond_85

    if-eq v3, v13, :cond_72

    if-eq v3, v12, :cond_5a

    if-eq v3, v14, :cond_41

    if-ne v3, v15, :cond_39

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_371

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lorg/jsoup/nodes/Document;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v4, v6

    move-object v6, v1

    move v1, v13

    goto/16 :goto_1a8

    :cond_5a
    iget-wide v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->J$0:J

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v3, Lorg/jsoup/nodes/Document;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v4, v8

    move-wide v8, v5

    move-object v5, v3

    move-object v3, v7

    goto/16 :goto_14c

    :cond_72
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v4

    move-object v14, v5

    move-object/from16 v28, v3

    move-object v3, v1

    move-object/from16 v1, v28

    goto :goto_c2

    :cond_85
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 174
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    iput v13, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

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

    move-object/from16 v15, v21

    if-ne v3, v15, :cond_c1

    return-object v15

    :cond_c1
    move-object v14, v0

    .line 173
    :goto_c2
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 175
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v12

    .line 176
    invoke-direct {v14, v12}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->checkCaptcha(Lorg/jsoup/nodes/Document;)V

    .line 178
    const-string v3, "#novel-code"

    invoke-virtual {v12, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_d8

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v11

    goto :goto_d9

    :cond_d8
    const/4 v11, 0x0

    :goto_d9
    if-nez v11, :cond_dd

    const-string v11, "0"

    .line 179
    :cond_dd
    invoke-static {v11}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_e8

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_ea

    :cond_e8
    const-wide/16 v3, 0x0

    .line 180
    :goto_ea
    invoke-direct {v14, v3, v4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->convertNovelId(J)J

    move-result-wide v10

    .line 182
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://chap.heliosarchive.online/wp-json/wp/v2/posts?tags="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "&per_page=500&page=1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 183
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$2:Ljava/lang/Object;

    iput-wide v10, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->J$0:J

    const/4 v5, 0x2

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v13, 0x0

    move-wide/from16 v21, v10

    move v10, v13

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v20, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v23, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v24, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v24

    if-ne v3, v12, :cond_141

    return-object v12

    :cond_141
    move-object/from16 v5, v20

    move-wide/from16 v8, v21

    move-object/from16 v4, v23

    move-object/from16 v28, v3

    move-object v3, v1

    move-object/from16 v1, v28

    .line 173
    :goto_14c
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 184
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getHeaders()Lokhttp3/Headers;

    move-result-object v6

    const-string v7, "X-Wp-Totalpages"

    invoke-virtual {v6, v7}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_166

    invoke-static {v6}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_166

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v13

    move v7, v13

    goto :goto_167

    :cond_166
    const/4 v7, 0x1

    .line 186
    :goto_167
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v6

    check-cast v13, Ljava/util/List;

    .line 187
    iget-object v6, v4, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-class v10, [Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    invoke-virtual {v6, v1, v10}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    .line 188
    move-object v6, v13

    check-cast v6, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v6, v1}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    const/4 v1, 0x1

    if-le v7, v1, :cond_1b3

    .line 191
    new-instance v14, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;

    const/4 v11, 0x0

    move-object v6, v14

    move-object v10, v4

    invoke-direct/range {v6 .. v11}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;-><init>(IJLcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v14, Lkotlin/jvm/functions/Function2;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    invoke-static {v14, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v12, :cond_1a5

    return-object v12

    :cond_1a5
    move-object v7, v4

    move-object v4, v3

    move-object v3, v13

    .line 173
    :goto_1a8
    check-cast v6, Ljava/util/List;

    .line 206
    check-cast v6, Ljava/util/Collection;

    invoke-interface {v3, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-object v13, v3

    move-object v6, v4

    move-object v4, v7

    goto :goto_1b4

    :cond_1b3
    move-object v6, v3

    .line 209
    :goto_1b4
    const-string v3, "h1.novel-title"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1c1

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v11

    goto :goto_1c2

    :cond_1c1
    const/4 v11, 0x0

    :goto_1c2
    if-nez v11, :cond_1c7

    const-string v3, "Untitled"

    move-object v11, v3

    .line 210
    :cond_1c7
    const-string v3, "img.novel-image"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1d6

    const-string v7, "src"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1d7

    :cond_1d6
    const/4 v3, 0x0

    :goto_1d7
    const-string v7, ""

    if-nez v3, :cond_1de

    move-object/from16 v22, v7

    goto :goto_1e0

    :cond_1de
    move-object/from16 v22, v3

    .line 211
    :goto_1e0
    const-string v3, "div.synopsis.w-richtext"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1fe

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1fe

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1fb

    goto :goto_1fe

    :cond_1fb
    move-object/from16 v23, v3

    goto :goto_200

    :cond_1fe
    :goto_1fe
    move-object/from16 v23, v7

    .line 212
    :goto_200
    const-string v3, ".novelstatustextlarge"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_20d

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    goto :goto_20e

    :cond_20d
    const/4 v3, 0x0

    :goto_20e
    if-nez v3, :cond_213

    move-object/from16 v26, v7

    goto :goto_215

    :cond_213
    move-object/from16 v26, v3

    .line 214
    :goto_215
    const-string v3, "div.additionalinfo.tm10 > div.textwrapper"

    invoke-virtual {v5, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v7, "select(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 215
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_226
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, "text(...)"

    if-eqz v8, :cond_249

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lorg/jsoup/nodes/Element;

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Ljava/lang/CharSequence;

    const-string v14, "Author:"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v10, v14, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-eqz v10, :cond_226

    goto :goto_24a

    :cond_249
    const/4 v8, 0x0

    :goto_24a
    check-cast v8, Lorg/jsoup/nodes/Element;

    if-eqz v8, :cond_271

    .line 216
    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_271

    const/16 v18, 0x4

    const/16 v19, 0x0

    .line 217
    const-string v15, "Author:"

    const-string v16, ""

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_271

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_271

    goto :goto_273

    .line 218
    :cond_271
    const-string v1, "Unknown"

    :goto_273
    move-object/from16 v24, v1

    .line 220
    const-string v1, ".genre-tags"

    invoke-virtual {v5, v1}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 289
    new-instance v3, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 290
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_291
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2b2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 291
    check-cast v7, Lorg/jsoup/nodes/Element;

    .line 220
    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    .line 291
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_291

    .line 292
    :cond_2b2
    move-object/from16 v25, v3

    check-cast v25, Ljava/util/List;

    .line 222
    check-cast v13, Ljava/lang/Iterable;

    .line 293
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v13, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 294
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_33e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 295
    check-cast v5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    .line 223
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->getAcf()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->getChName()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2df

    const-string v7, "Chapter"

    :cond_2df
    move-object v14, v7

    .line 224
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->getAcf()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    move-result-object v7

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->getNovelCode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->getAcf()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    move-result-object v8

    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->getChapterNumber()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "chapter/"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "-"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 225
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 226
    move-object v13, v4

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v7, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;

    invoke-direct {v7, v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;)V

    move-object/from16 v17, v7

    check-cast v17, Lkotlin/jvm/functions/Function1;

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v16, 0x0

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v5

    .line 295
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2c7

    .line 296
    :cond_33e
    check-cast v1, Ljava/util/List;

    .line 293
    check-cast v1, Ljava/lang/Iterable;

    .line 229
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 231
    move-object v3, v4

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v4, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;

    const/16 v27, 0x0

    move-object/from16 v21, v4

    invoke-direct/range {v21 .. v27}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v4

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x0

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v4, 0x4

    iput v4, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v13, 0x0

    move-object v4, v11

    move-object v5, v6

    move-object v6, v1

    move-object v9, v2

    move-object v11, v13

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_371

    return-object v12

    :cond_371
    :goto_371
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

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 240
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_66

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 241
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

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

    move-object v1, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_64

    return-object v1

    :cond_64
    move-object v1, v2

    move-object v2, v0

    .line 240
    :goto_66
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 242
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 243
    invoke-direct {v2, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->checkCaptcha(Lorg/jsoup/nodes/Document;)V

    .line 244
    const-string v2, "#chapter > span"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_7d

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7f

    :cond_7d
    const-string v1, ""

    :cond_7f
    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 13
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

    instance-of p2, p5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;

    if-eqz p2, :cond_14

    move-object p2, p5

    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;

    iget p4, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    and-int/2addr p4, v0

    if-eqz p4, :cond_14

    iget p4, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    sub-int/2addr p4, v0

    iput p4, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    goto :goto_19

    :cond_14
    new-instance p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;

    invoke-direct {p2, p0, p5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p4, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p5

    .line 122
    iget v0, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    const/4 v1, 0x1

    if-eqz v0, :cond_3c

    if-ne v0, v1, :cond_34

    iget p1, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->I$0:I

    iget-object p3, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    iget-object p2, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_4f

    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3c
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 128
    iput-object p0, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object p3, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput p1, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->I$0:I

    iput v1, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    invoke-direct {p0, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getNovelsList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, p5, :cond_4e

    return-object p5

    :cond_4e
    move-object p2, p0

    .line 122
    :goto_4f
    check-cast p4, Ljava/util/List;

    if-eqz p3, :cond_b6

    .line 129
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p5

    sparse-switch p5, :sswitch_data_128

    goto :goto_b6

    :sswitch_5b
    const-string p5, "chapters"

    invoke-virtual {p3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_64

    goto :goto_b6

    .line 132
    :cond_64
    check-cast p4, Ljava/lang/Iterable;

    .line 274
    new-instance p3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3;

    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3;-><init>()V

    check-cast p3, Ljava/util/Comparator;

    invoke-static {p4, p3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p3

    goto :goto_c3

    .line 129
    :sswitch_72
    const-string p5, "rating"

    invoke-virtual {p3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_7b

    goto :goto_b6

    .line 131
    :cond_7b
    check-cast p4, Ljava/lang/Iterable;

    .line 273
    new-instance p3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2;

    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2;-><init>()V

    check-cast p3, Ljava/util/Comparator;

    invoke-static {p4, p3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p3

    goto :goto_c3

    .line 129
    :sswitch_89
    const-string p5, "random"

    invoke-virtual {p3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_92

    goto :goto_b6

    .line 133
    :cond_92
    check-cast p4, Ljava/lang/Iterable;

    .line 275
    new-instance p3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4;

    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4;-><init>()V

    check-cast p3, Ljava/util/Comparator;

    invoke-static {p4, p3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p3

    goto :goto_c3

    .line 129
    :sswitch_a0
    const-string p5, "latest"

    invoke-virtual {p3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b6

    .line 130
    check-cast p4, Ljava/lang/Iterable;

    .line 272
    new-instance p3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1;

    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1;-><init>()V

    check-cast p3, Ljava/util/Comparator;

    invoke-static {p4, p3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p3

    goto :goto_c3

    .line 134
    :cond_b6
    :goto_b6
    check-cast p4, Ljava/lang/Iterable;

    .line 276
    new-instance p3, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5;

    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5;-><init>()V

    check-cast p3, Ljava/util/Comparator;

    invoke-static {p4, p3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p3

    :goto_c3
    sub-int/2addr p1, v1

    mul-int/lit8 p1, p1, 0x14

    add-int/lit8 p4, p1, 0x14

    .line 138
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p5

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 139
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p5

    if-ge p1, p5, :cond_db

    invoke-interface {p3, p1, p4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    goto :goto_df

    :cond_db
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 141
    :goto_df
    check-cast p1, Ljava/lang/Iterable;

    .line 277
    new-instance p3, Ljava/util/ArrayList;

    const/16 p4, 0xa

    invoke-static {p1, p4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p4

    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p3, Ljava/util/Collection;

    .line 278
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_11c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    .line 279
    check-cast p4, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 142
    move-object v0, p2

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {p4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getUrl()Ljava/lang/String;

    move-result-object v2

    new-instance p5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;

    invoke-direct {p5, p4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;)V

    move-object v4, p5

    check-cast v4, Lkotlin/jvm/functions/Function1;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object p4

    .line 279
    invoke-interface {p3, p4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f2

    .line 280
    :cond_11c
    check-cast p3, Ljava/util/List;

    .line 146
    new-instance p1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, p3}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p1

    :sswitch_data_128
    .sparse-switch
        -0x42277079 -> :sswitch_a0
        -0x37ed1b3d -> :sswitch_89
        -0x37ea4e63 -> :sswitch_72
        0x55830dc6 -> :sswitch_5b
    .end sparse-switch
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 12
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

    instance-of v0, p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;

    iget v1, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;

    invoke-direct {v0, p0, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 149
    iget v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3a

    if-ne v2, v3, :cond_32

    iget-object p1, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_4b

    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 150
    iput-object p0, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    invoke-direct {p0, v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getNovelsList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4a

    return-object v1

    :cond_4a
    move-object v0, p0

    .line 149
    :goto_4b
    check-cast p2, Ljava/util/List;

    .line 151
    check-cast p2, Ljava/lang/Iterable;

    .line 281
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 282
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5a
    :goto_5a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 151
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_5a

    .line 282
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 283
    :cond_7a
    check-cast v1, Ljava/util/List;

    .line 152
    check-cast v1, Ljava/lang/Iterable;

    .line 284
    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {v1, p2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 285
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8f
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 286
    check-cast v1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 153
    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;

    invoke-direct {v5, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;)V

    move-object v6, v5

    check-cast v6, Lkotlin/jvm/functions/Function1;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v8}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v1

    .line 286
    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8f

    .line 287
    :cond_b9
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.CachedNovel (com.lagradost.quicknovel.providers.MvlEmpyrProvider$CachedNovel)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;
.super Ljava/lang/Object;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CachedNovel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0008\u001e\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001Bc\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e\u0012\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0011J\t\u0010!\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\"\u001a\u00020\u0007H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0003H\u00c6\u0003J\t\u0010%\u001a\u00020\u0007H\u00c6\u0003J\t\u0010&\u001a\u00020\tH\u00c6\u0003J\t\u0010\'\u001a\u00020\tH\u00c6\u0003J\t\u0010(\u001a\u00020\u000cH\u00c6\u0003J\u000f\u0010)\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000eH\u00c6\u0003J\u000f\u0010*\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000eH\u00c6\u0003Jy\u0010+\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\t2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c2\u000e\u0008\u0002\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e2\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e2\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010,\u001a\u00020-2\u0008\u0010.\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010/\u001a\u00020\tH\u00d6\u0001J\t\u00100\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0017\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001bR\u0011\u0010\u0010\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0015R\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0019R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u001b\u00a8\u00061"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;",
        "",
        "name",
        "",
        "url",
        "poster",
        "avgReview",
        "",
        "reviewCount",
        "",
        "chapterCount",
        "created",
        "",
        "genres",
        "",
        "tags",
        "random",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)V",
        "getAvgReview",
        "()D",
        "getChapterCount",
        "()I",
        "getCreated",
        "()J",
        "getGenres",
        "()Ljava/util/List;",
        "getName",
        "()Ljava/lang/String;",
        "getPoster",
        "getRandom",
        "getReviewCount",
        "getTags",
        "getUrl",
        "component1",
        "component10",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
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
.field private final avgReview:D

.field private final chapterCount:I

.field private final created:J

.field private final genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final poster:Ljava/lang/String;

.field private final random:D

.field private final reviewCount:I

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "DIIJ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;D)V"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "poster"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "genres"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tags"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    .line 51
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    .line 52
    iput-wide p4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    .line 53
    iput p6, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    .line 54
    iput p7, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    .line 55
    iput-wide p8, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    .line 56
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    .line 57
    iput-object p11, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    .line 58
    iput-wide p12, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;DILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 32

    move/from16 v0, p14

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_c

    .line 58
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    move-wide v14, v0

    goto :goto_e

    :cond_c
    move-wide/from16 v14, p12

    :goto_e
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-wide/from16 v6, p4

    move/from16 v8, p6

    move/from16 v9, p7

    move-wide/from16 v10, p8

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    .line 48
    invoke-direct/range {v2 .. v15}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;DILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;
    .registers 31

    move-object v0, p0

    move/from16 v1, p14

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    goto :goto_c

    :cond_a
    move-object/from16 v2, p1

    :goto_c
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_13

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    goto :goto_15

    :cond_13
    move-object/from16 v3, p2

    :goto_15
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1c

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    goto :goto_1e

    :cond_1c
    move-object/from16 v4, p3

    :goto_1e
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_25

    iget-wide v5, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    goto :goto_27

    :cond_25
    move-wide/from16 v5, p4

    :goto_27
    and-int/lit8 v7, v1, 0x10

    if-eqz v7, :cond_2e

    iget v7, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    goto :goto_30

    :cond_2e
    move/from16 v7, p6

    :goto_30
    and-int/lit8 v8, v1, 0x20

    if-eqz v8, :cond_37

    iget v8, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    goto :goto_39

    :cond_37
    move/from16 v8, p7

    :goto_39
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_40

    iget-wide v9, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    goto :goto_42

    :cond_40
    move-wide/from16 v9, p8

    :goto_42
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_49

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    goto :goto_4b

    :cond_49
    move-object/from16 v11, p10

    :goto_4b
    and-int/lit16 v12, v1, 0x100

    if-eqz v12, :cond_52

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    goto :goto_54

    :cond_52
    move-object/from16 v12, p11

    :goto_54
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_5b

    iget-wide v13, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    goto :goto_5d

    :cond_5b
    move-wide/from16 v13, p12

    :goto_5d
    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-wide/from16 p4, v5

    move/from16 p6, v7

    move/from16 p7, v8

    move-wide/from16 p8, v9

    move-object/from16 p10, v11

    move-object/from16 p11, v12

    move-wide/from16 p12, v13

    invoke-virtual/range {p0 .. p13}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()D
    .registers 3

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    return-wide v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()D
    .registers 3

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    return-wide v0
.end method

.method public final component5()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    return v0
.end method

.method public final component6()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    return v0
.end method

.method public final component7()J
    .registers 3

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    return-wide v0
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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final component9()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "DIIJ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;D)",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;"
        }
    .end annotation

    const-string v0, "name"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "poster"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "genres"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tags"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    move-object v1, v0

    move-wide/from16 v5, p4

    move/from16 v7, p6

    move/from16 v8, p7

    move-wide/from16 v9, p8

    move-wide/from16 v13, p12

    invoke-direct/range {v1 .. v14}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DIIJLjava/util/List;Ljava/util/List;D)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-wide v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    iget-wide v5, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_38

    return v2

    :cond_38
    iget v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    if-eq v1, v3, :cond_3f

    return v2

    :cond_3f
    iget v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    if-eq v1, v3, :cond_46

    return v2

    :cond_46
    iget-wide v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    iget-wide v5, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4f

    return v2

    :cond_4f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5a

    return v2

    :cond_5a
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    return v2

    :cond_65
    iget-wide v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    iget-wide v5, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    if-eqz p1, :cond_70

    return v2

    :cond_70
    return v0
.end method

.method public final getAvgReview()D
    .registers 3

    .line 52
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    return-wide v0
.end method

.method public final getChapterCount()I
    .registers 2

    .line 54
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    return v0
.end method

.method public final getCreated()J
    .registers 3

    .line 55
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    return-wide v0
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

    .line 56
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPoster()Ljava/lang/String;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    return-object v0
.end method

.method public final getRandom()D
    .registers 3

    .line 58
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    return-wide v0
.end method

.method public final getReviewCount()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    return v0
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

    .line 57
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 16

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->url:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->poster:Ljava/lang/String;

    iget-wide v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->avgReview:D

    iget v5, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->reviewCount:I

    iget v6, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->chapterCount:I

    iget-wide v7, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->created:J

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->genres:Ljava/util/List;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->tags:Ljava/util/List;

    iget-wide v11, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->random:D

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "CachedNovel(name="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ", url="

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", poster="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avgReview="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reviewCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapterCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", created="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", random="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.MvlNovelItem (com.lagradost.quicknovel.providers.MvlEmpyrProvider$MvlNovelItem)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;
.super Ljava/lang/Object;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MvlNovelItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0005\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b\u0012\u000e\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b\u00a2\u0006\u0002\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0011\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bH\u00c6\u0003J\u0011\u0010!\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bH\u00c6\u0003J{\u0010\"\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0005\u001a\u00020\u00032\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\u0010\u0008\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b2\u0010\u0008\u0002\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000bH\u00c6\u0001J\u0013\u0010#\u001a\u00020$2\u0008\u0010%\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010&\u001a\u00020\'H\u00d6\u0001J\t\u0010(\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0019\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u000fR\u0019\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0012R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u000f\u00a8\u0006)"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;",
        "",
        "name",
        "",
        "slug",
        "novelCode",
        "averageReview",
        "totalReviews",
        "totalChapters",
        "createdOn",
        "genre",
        "",
        "tags",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V",
        "getAverageReview",
        "()Ljava/lang/String;",
        "getCreatedOn",
        "getGenre",
        "()Ljava/util/List;",
        "getName",
        "getNovelCode",
        "getSlug",
        "getTags",
        "getTotalChapters",
        "getTotalReviews",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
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
.field private final averageReview:Ljava/lang/String;

.field private final createdOn:Ljava/lang/String;

.field private final genre:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;

.field private final novelCode:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final totalChapters:Ljava/lang/String;

.field private final totalReviews:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 11
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel-code"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "average-review"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total-reviews"
        .end annotation
    .end param
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total-chapters"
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
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "novelCode"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    .line 41
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    .line 42
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    .line 43
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    .line 44
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    .line 45
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;
    .registers 22

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    goto :goto_2b

    :cond_2a
    move-object v6, p5

    :goto_2b
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_32

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    goto :goto_34

    :cond_32
    move-object/from16 v7, p6

    :goto_34
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3b

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    goto :goto_3d

    :cond_3b
    move-object/from16 v8, p7

    :goto_3d
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_44

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    goto :goto_46

    :cond_44
    move-object/from16 v9, p8

    :goto_46
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_4d

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    goto :goto_4f

    :cond_4d
    move-object/from16 v1, p9

    :goto_4f
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    return-object v0
.end method

.method public final component9()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;
    .registers 21
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel-code"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "average-review"
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total-reviews"
        .end annotation
    .end param
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total-chapters"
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
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;"
        }
    .end annotation

    const-string v0, "name"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "novelCode"

    move-object v4, p3

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    move-object v1, v0

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6f

    return v2

    :cond_6f
    return v0
.end method

.method public final getAverageReview()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedOn()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenre()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getNovelCode()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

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

    .line 45
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getTotalChapters()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotalReviews()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_21

    move v1, v2

    goto :goto_25

    :cond_21
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_25
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    if-nez v1, :cond_2e

    move v1, v2

    goto :goto_32

    :cond_2e
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_32
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    if-nez v1, :cond_3b

    move v1, v2

    goto :goto_3f

    :cond_3b
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_3f
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    if-nez v1, :cond_48

    move v1, v2

    goto :goto_4c

    :cond_48
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_4c
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    if-nez v1, :cond_55

    move v1, v2

    goto :goto_59

    :cond_55
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_59
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    if-nez v1, :cond_61

    goto :goto_65

    :cond_61
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 12

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->novelCode:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->averageReview:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalReviews:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->totalChapters:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->createdOn:Ljava/lang/String;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->genre:Ljava/util/List;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$MvlNovelItem;->tags:Ljava/util/List;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "MvlNovelItem(name="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", slug="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", novelCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", averageReview="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", totalReviews="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", totalChapters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdOn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genre="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.WpPost (com.lagradost.quicknovel.providers.MvlEmpyrProvider$WpPost)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;
.super Ljava/lang/Object;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WpPost"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0005H\u00c6\u0003J\u001f\u0010\r\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0011\u001a\u00020\u0012H\u00d6\u0001J\t\u0010\u0013\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
        "",
        "date",
        "",
        "acf",
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;",
        "(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)V",
        "getAcf",
        "()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;",
        "getDate",
        "()Ljava/lang/String;",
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
.field private final acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

.field private final date:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)V
    .registers 4

    const-string v0, "acf"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    .line 63
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->copy(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;
    .registers 4

    const-string v0, "acf"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getAcf()Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    return-object v0
.end method

.method public final getDate()Ljava/lang/String;
    .registers 2

    .line 62
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->date:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->acf:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "WpPost(date="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", acf="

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

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.WpPostAcf (com.lagradost.quicknovel.providers.MvlEmpyrProvider$WpPostAcf)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
.super Ljava/lang/Object;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WpPostAcf"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B)\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\u000b\u0010\u000b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J-\u0010\u000e\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;",
        "",
        "chName",
        "",
        "novelCode",
        "chapterNumber",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getChName",
        "()Ljava/lang/String;",
        "getChapterNumber",
        "getNovelCode",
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
.field private final chName:Ljava/lang/String;

.field private final chapterNumber:Ljava/lang/String;

.field private final novelCode:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "ch_name"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_code"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_number"
        .end annotation
    .end param

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    .line 69
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "ch_name"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "novel_code"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_number"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getChName()Ljava/lang/String;
    .registers 2

    .line 67
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    return-object v0
.end method

.method public final getChapterNumber()Ljava/lang/String;
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    return-object v0
.end method

.method public final getNovelCode()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chName:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->novelCode:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPostAcf;->chapterNumber:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WpPostAcf(chName="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", novelCode="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapterNumber="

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

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$getNovelsList$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->getNovelsList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xfd,
        0x54,
        0x10b
    }
    m = "getNovelsList"
    n = {
        "this",
        "$this$withLock_u24default$iv",
        "this",
        "this",
        "list",
        "$this$withLock_u24default$iv"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$getNovelsList$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->access$getNovelsList(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.C01201 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xae,
        0xb7,
        0xbf,
        0xe7
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "loadedCheerio",
        "newNovelId",
        "this",
        "url",
        "loadedCheerio",
        "allPosts"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "J$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
.end annotation


# instance fields
.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$2"
    f = "MvlEmpyrProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorText:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $statusText:Ljava/lang/String;

.field final synthetic $summaryText:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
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
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$cover:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$summaryText:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$authorText:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$genres:Ljava/util/List;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$statusText:Ljava/lang/String;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$cover:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$summaryText:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$authorText:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$genres:Ljava/util/List;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$statusText:Ljava/lang/String;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 231
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->label:I

    if-nez v0, :cond_2c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 232
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$cover:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$summaryText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 234
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$authorText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$genres:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 236
    check-cast p1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$2;->$statusText:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 237
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 231
    :cond_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.C01211 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0
    }
    l = {
        0xf1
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.C01221 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x80
    }
    m = "loadMainPage"
    n = {
        "this",
        "orderBy",
        "page"
    }
    s = {
        "L$0",
        "L$1",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider.C01231 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MvlEmpyrProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x96
    }
    m = "search"
    n = {
        "this",
        "query"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$chapters$1$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$chapters$1$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $chap:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;->$chap:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 226
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 6

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 227
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$chapters$1$1;->$chap:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;->getDate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    const-string v1, "T"

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2, v3}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_19

    :cond_17
    const-string v0, ""

    :cond_19
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n1#1,328:1\n130#2:329\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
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
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getCreated()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getCreated()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$2;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n1#1,328:1\n131#2:329\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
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
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getAvgReview()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getAvgReview()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$3;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n1#1,328:1\n132#2:329\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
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

    .line 121
    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getChapterCount()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getChapterCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$4;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n1#1,328:1\n133#2:329\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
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
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getRandom()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getRandom()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$$inlined$sortedByDescending$5;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider\n*L\n1#1,328:1\n134#2:329\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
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

    .line 121
    check-cast p2, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getReviewCount()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 121
    check-cast p2, Ljava/lang/Comparable;

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getReviewCount()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Comparable;

    invoke-static {p2, p1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$searchResponses$1$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$loadMainPage$searchResponses$1$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;->$it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 142
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$loadMainPage$searchResponses$1$1;->$it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getPoster()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$search$2$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;->$it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 153
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$search$2$1;->$it:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$CachedNovel;->getPoster()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
