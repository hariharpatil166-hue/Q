###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider (com.lagradost.quicknovel.providers.WuxiaWorldProvider)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;,
        Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;,
        Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;,
        Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWuxiaWorldProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WuxiaWorldProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaWorldProvider\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,314:1\n120#2,10:315\n120#2,10:329\n1549#3:325\n1620#3,3:326\n1549#3:339\n1620#3,3:340\n*S KotlinDebug\n*F\n+ 1 WuxiaWorldProvider.kt\ncom/lagradost/quicknovel/providers/WuxiaWorldProvider\n*L\n37#1:315,10\n50#1:329,10\n45#1:325\n45#1:326,3\n81#1:339\n81#1:340,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0012\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u00041234B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\u0082@\u00a2\u0006\u0002\u0010\u001fJ\u0018\u0010 \u001a\u0004\u0018\u00010!2\u0006\u0010\"\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010#J\u0018\u0010$\u001a\u0004\u0018\u00010\u00042\u0006\u0010\"\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010#J4\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u000e2\u0008\u0010(\u001a\u0004\u0018\u00010\u00042\u0008\u0010)\u001a\u0004\u0018\u00010\u00042\u0008\u0010*\u001a\u0004\u0018\u00010\u0004H\u0096@\u00a2\u0006\u0002\u0010+J\u001c\u0010,\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0006\u0010-\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010#J\u0010\u0010.\u001a\u00020/2\u0006\u00100\u001a\u00020/H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n\u0012\u0004\u0012\u00020\u0008\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001aX\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u00065"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "TAG",
        "",
        "apiPrefix",
        "cachedNovels",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "",
        "getIconId",
        "()Ljava/lang/Integer;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "name",
        "getName",
        "novelCacheFetchedAt",
        "",
        "novelCacheMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "novelCacheTtlMs",
        "getCachedNovelList",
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
        "query",
        "unframe",
        "",
        "data",
        "ProtoReader",
        "ProtoWriter",
        "WuxiaSearchItem",
        "WuxiaSearchResponse",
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
.field private final TAG:Ljava/lang/String;

.field private final apiPrefix:Ljava/lang/String;

.field private cachedNovels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;"
        }
    .end annotation
.end field

.field private final hasMainPage:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

.field private final name:Ljava/lang/String;

.field private novelCacheFetchedAt:J

.field private final novelCacheMutex:Lkotlinx/coroutines/sync/Mutex;

.field private final novelCacheTtlMs:J


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 20
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 21
    const-string v0, "Wuxia World"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->name:Ljava/lang/String;

    .line 22
    const-string v0, "https://www.wuxiaworld.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->mainUrl:Ljava/lang/String;

    .line 23
    const-string v0, "https://api2.wuxiaworld.com/wuxiaworld.api.v2."

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->apiPrefix:Ljava/lang/String;

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->hasMainPage:Z

    .line 25
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->wuxiaworld:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->iconId:I

    .line 27
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v1

    sget-object v2, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 28
    const-string v1, "WuxiaWorldProvider"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 31
    invoke-static {v3, v0, v1}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    const-wide/32 v0, 0x36ee80

    .line 32
    iput-wide v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheTtlMs:J

    return-void
.end method

.method public static final synthetic access$getCachedNovelList(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getCachedNovelList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final getCachedNovelList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    instance-of v2, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;

    if-eqz v2, :cond_18

    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;

    invoke-direct {v2, v1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 36
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    const/4 v14, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v12, 0x0

    if-eqz v3, :cond_62

    if-eq v3, v4, :cond_55

    if-eq v3, v5, :cond_4b

    if-ne v3, v14, :cond_43

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$2:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v6, v12

    goto/16 :goto_15c

    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v15

    goto/16 :goto_dd

    :cond_55
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, v4

    goto :goto_75

    :cond_62
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 37
    iget-object v3, v1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 320
    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$1:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    invoke-interface {v3, v12, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v15, :cond_74

    return-object v15

    :cond_74
    move-object v0, v1

    .line 38
    :goto_75
    :try_start_75
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->cachedNovels:Ljava/util/List;

    if-eqz v4, :cond_8a

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheFetchedAt:J

    sub-long/2addr v6, v8

    iget-wide v8, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheTtlMs:J
    :try_end_82
    .catchall {:try_start_75 .. :try_end_82} :catchall_16f

    cmp-long v6, v6, v8

    if-gez v6, :cond_8a

    .line 324
    invoke-interface {v3, v12}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v4

    .line 41
    :cond_8a
    :try_start_8a
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_8c
    .catchall {:try_start_8a .. :try_end_8c} :catchall_16f

    .line 324
    invoke-interface {v3, v12}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 42
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/api/novels"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 43
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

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

    move-object/from16 v20, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v20

    if-ne v3, v4, :cond_d8

    return-object v4

    :cond_d8
    move-object/from16 v21, v3

    move-object v3, v0

    move-object/from16 v0, v21

    :goto_dd
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 44
    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-class v6, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    invoke-virtual {v5, v0, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    .line 45
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->getItems()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 325
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 326
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_104
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_143

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 327
    check-cast v6, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    .line 46
    move-object v7, v3

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getSlug()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "novel/"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;

    invoke-direct {v10, v6}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;)V

    move-object v11, v10

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    .line 327
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_104

    .line 328
    :cond_143
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 50
    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 334
    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$0:Ljava/lang/Object;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$1:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->L$2:Ljava/lang/Object;

    const/4 v6, 0x3

    iput v6, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    const/4 v6, 0x0

    invoke-interface {v5, v6, v2}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_159

    return-object v4

    :cond_159
    move-object v4, v0

    move-object v2, v3

    move-object v3, v5

    .line 51
    :goto_15c
    :try_start_15c
    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->cachedNovels:Ljava/util/List;

    .line 52
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->novelCacheFetchedAt:J

    .line 53
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_166
    .catchall {:try_start_15c .. :try_end_166} :catchall_16a

    .line 338
    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v4

    :catchall_16a
    move-exception v0

    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0

    :catchall_16f
    move-exception v0

    move-object v6, v12

    .line 324
    invoke-interface {v3, v6}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw v0
.end method

.method private final unframe([B)[B
    .registers 7

    .line 171
    array-length v0, p1

    const/4 v1, 0x5

    if-ge v0, v1, :cond_5

    return-object p1

    :cond_5
    const/4 v0, 0x0

    .line 172
    aget-byte v0, p1, v0

    const/4 v2, 0x4

    const/4 v3, 0x1

    .line 173
    invoke-static {p1, v3, v2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/2addr v2, v1

    .line 175
    array-length v4, p1

    if-lt v4, v2, :cond_17

    goto :goto_18

    :cond_17
    array-length v2, p1

    :goto_18
    invoke-static {p1, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object p1

    if-ne v0, v3, :cond_30

    .line 179
    :try_start_1e
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v1, Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v0, Ljava/io/InputStream;

    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_30} :catch_30

    :catch_30
    :cond_30
    return-object p1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 24
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 25
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 34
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 88
    iget v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const-string v14, "Content-Type"

    const/4 v12, 0x3

    const-string v11, "application/grpc-web+proto"

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    if-eqz v4, :cond_7c

    if-eq v4, v9, :cond_64

    if-eq v4, v10, :cond_44

    if-ne v4, v12, :cond_3c

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_274

    :cond_3c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_44
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v1

    move-object v1, v4

    move-object v4, v2

    move-object v2, v15

    goto/16 :goto_204

    :cond_64
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v5

    move-object/from16 v28, v11

    move-object/from16 v29, v14

    move-object v14, v1

    move-object v1, v4

    goto/16 :goto_12c

    :cond_7c
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 90
    new-array v2, v9, [C

    const/4 v4, 0x0

    const/16 v5, 0x2f

    aput-char v5, v2, v4

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v5, v8, v10, v8}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 91
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Loading novel with slug: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " from url: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;-><init>()V

    invoke-virtual {v4, v10, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeString(ILjava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toGrpcFrame()[B

    move-result-object v17

    .line 95
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 96
    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->apiPrefix:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Novels/GetNovel"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 97
    invoke-static {v14, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    .line 98
    sget-object v16, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    sget-object v7, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v7, v11}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v18

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v22}, Lokhttp3/RequestBody$Companion;->create$default(Lokhttp3/RequestBody$Companion;[BLokhttp3/MediaType;IIILjava/lang/Object;)Lokhttp3/RequestBody;

    move-result-object v13

    .line 95
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput v9, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v16, 0x0

    move-object/from16 v8, v16

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object/from16 v28, v11

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v29, v14

    move/from16 v14, v16

    move-object/from16 v30, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const v23, 0xfefc

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v15, v30

    if-ne v4, v15, :cond_129

    return-object v15

    :cond_129
    move-object v12, v0

    move-object v14, v2

    move-object v2, v4

    .line 88
    :goto_12c
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 99
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getBody()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v2

    .line 101
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v12, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->unframe([B)[B

    move-result-object v2

    invoke-direct {v4, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    const/4 v2, 0x1

    invoke-virtual {v4, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v11

    if-nez v11, :cond_148

    const/4 v10, 0x0

    return-object v10

    :cond_148
    const/4 v9, 0x2

    const/4 v10, 0x0

    .line 103
    invoke-virtual {v11, v9}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_152

    const-string v4, "Untitled"

    :cond_152
    move-object v8, v4

    .line 104
    invoke-virtual {v11, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readInt(I)I

    move-result v4

    .line 105
    iget-object v5, v12, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Found name: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", novelId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    new-instance v5, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;-><init>()V

    invoke-virtual {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeInt(II)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toGrpcFrame()[B

    move-result-object v17

    .line 109
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 110
    iget-object v5, v12, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->apiPrefix:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "Chapters/GetChapterList"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v7, v28

    move-object/from16 v6, v29

    .line 111
    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    .line 112
    sget-object v16, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    sget-object v13, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v13, v7}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v18

    const/16 v21, 0x6

    const/16 v22, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v22}, Lokhttp3/RequestBody$Companion;->create$default(Lokhttp3/RequestBody$Companion;[BLokhttp3/MediaType;IIILjava/lang/Object;)Lokhttp3/RequestBody;

    move-result-object v13

    .line 109
    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v8, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$4:Ljava/lang/Object;

    iput v9, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v16, 0x0

    move-object/from16 v25, v8

    move-object/from16 v8, v16

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object/from16 v26, v11

    move-object/from16 v11, v16

    move-object/from16 v27, v12

    move-object/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v28, v14

    move/from16 v14, v16

    move-object v2, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const v23, 0xfefc

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_1fb

    return-object v2

    :cond_1fb
    move-object v7, v1

    move-object/from16 v5, v25

    move-object/from16 v1, v26

    move-object/from16 v8, v27

    move-object/from16 v6, v28

    .line 88
    :goto_204
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 113
    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getBody()Lokhttp3/ResponseBody;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v4

    .line 115
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 116
    new-instance v10, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v8, v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->unframe([B)[B

    move-result-object v4

    invoke-direct {v10, v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    const/4 v4, 0x1

    .line 118
    :goto_21f
    invoke-virtual {v10, v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readFieldNext(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v12, v11, [B

    if-eqz v12, :cond_22a

    check-cast v11, [B

    goto :goto_22b

    :cond_22a
    const/4 v11, 0x0

    :goto_22b
    if-nez v11, :cond_275

    .line 132
    iget-object v4, v8, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->TAG:Ljava/lang/String;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v6

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Found "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, " chapters"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    move-object v4, v8

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;

    const/4 v12, 0x0

    invoke-direct {v6, v1, v12}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;Lkotlin/coroutines/Continuation;)V

    move-object v1, v6

    check-cast v1, Lkotlin/jvm/functions/Function2;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->L$4:Ljava/lang/Object;

    const/4 v13, 0x3

    iput v13, v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, v7

    move-object v7, v9

    move-object v9, v1

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_273

    return-object v2

    :cond_273
    move-object v2, v1

    :goto_274
    return-object v2

    :cond_275
    const/4 v12, 0x0

    const/4 v13, 0x3

    .line 119
    new-instance v14, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v14, v11}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    .line 122
    new-instance v14, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v14, v11}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    :goto_281
    const/4 v11, 0x6

    .line 124
    invoke-virtual {v14, v11}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readFieldNext(I)Ljava/lang/Object;

    move-result-object v11

    instance-of v15, v11, [B

    if-eqz v15, :cond_28d

    check-cast v11, [B

    goto :goto_28e

    :cond_28d
    move-object v11, v12

    :goto_28e
    if-nez v11, :cond_291

    goto :goto_21f

    .line 125
    :cond_291
    new-instance v15, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v15, v11}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    const/4 v11, 0x2

    .line 126
    invoke-virtual {v15, v11}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v16

    const-string v17, ""

    if-nez v16, :cond_2a2

    move-object/from16 v19, v17

    goto :goto_2a4

    :cond_2a2
    move-object/from16 v19, v16

    .line 127
    :goto_2a4
    invoke-virtual {v15, v13}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_2ac

    move-object/from16 v15, v17

    .line 129
    :cond_2ac
    move-object/from16 v18, v8

    check-cast v18, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v11, "novel/"

    invoke-direct {v4, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, "/"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    const/16 v23, 0xc

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v18 .. v24}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v4

    invoke-interface {v9, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    goto :goto_281
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 149
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    const/16 v24, 0x0

    const/4 v14, 0x1

    if-eqz v3, :cond_3d

    if-ne v3, v14, :cond_35

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_111

    :cond_35
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 150
    new-array v1, v14, [C

    const/16 v3, 0x2f

    const/4 v4, 0x0

    aput-char v3, v1, v4

    move-object/from16 v3, p1

    invoke-static {v3, v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    new-array v6, v14, [Ljava/lang/String;

    const-string v1, "/"

    aput-object v1, v6, v4

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 151
    const-string v3, "novel"

    invoke-interface {v1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    add-int/2addr v3, v14

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_6e

    return-object v24

    .line 152
    :cond_6e
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_7b

    return-object v24

    .line 154
    :cond_7b
    new-instance v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;-><init>()V

    invoke-virtual {v4, v14, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeString(ILjava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v3, v4, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeString(ILjava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v1

    .line 155
    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;-><init>()V

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toByteArray()[B

    move-result-object v1

    const-string v5, "toByteArray(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeMessage(I[B)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v1

    .line 156
    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;-><init>()V

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toByteArray()[B

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v14, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeMessage(I[B)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toGrpcFrame()[B

    move-result-object v7

    .line 158
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    .line 159
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->apiPrefix:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "Chapters/GetChapter"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 160
    const-string v1, "Content-Type"

    const-string v6, "application/grpc-web+proto"

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v5

    .line 161
    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    sget-object v8, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v8, v6}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v8

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v12}, Lokhttp3/RequestBody$Companion;->create$default(Lokhttp3/RequestBody$Companion;[BLokhttp3/MediaType;IIILjava/lang/Object;)Lokhttp3/RequestBody;

    move-result-object v12

    .line 158
    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v14, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x0

    move v14, v1

    const/4 v1, 0x0

    move-object/from16 v25, v15

    move-object v15, v1

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const v22, 0xfefc

    const/16 v23, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v3 .. v23}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v25

    if-ne v1, v2, :cond_110

    return-object v2

    :cond_110
    move-object v2, v0

    .line 149
    :goto_111
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 162
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getBody()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v1

    .line 164
    new-instance v3, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v2, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->unframe([B)[B

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v2

    if-eqz v2, :cond_136

    const/4 v3, 0x5

    .line 165
    invoke-virtual {v2, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v2

    if-eqz v2, :cond_136

    invoke-virtual {v2, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v24

    :cond_136
    return-object v24
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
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

    instance-of p1, p5, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;

    if-eqz p1, :cond_14

    move-object p1, p5

    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;

    iget p2, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    const/high16 p3, -0x80000000

    and-int/2addr p2, p3

    if-eqz p2, :cond_14

    iget p2, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    sub-int/2addr p2, p3

    iput p2, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    goto :goto_19

    :cond_14
    new-instance p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;

    invoke-direct {p1, p0, p5}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p3

    .line 67
    iget p4, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    const/4 p5, 0x1

    if-eqz p4, :cond_36

    if-ne p4, p5, :cond_2e

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_5e

    :cond_2e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_36
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 73
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p2

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, "/api/novels"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 74
    iput-object p2, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput p5, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getCachedNovelList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p3, :cond_5b

    return-object p3

    :cond_5b
    move-object v0, p2

    move-object p2, p1

    move-object p1, v0

    :goto_5e
    check-cast p2, Ljava/util/List;

    new-instance p3, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {p3, p1, p2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p3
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 77
    iget v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_8a

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 78
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/api/novels/search?query="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 79
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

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

    .line 80
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-class v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    .line 81
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->getItems()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 339
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 340
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 341
    check-cast v4, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    .line 82
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getSlug()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "novel/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;

    invoke-direct {v8, v4}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 341
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    .line 342
    :cond_f0
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.ProtoReader (com.lagradost.quicknovel.providers.WuxiaWorldProvider$ProtoReader)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;
.super Ljava/lang/Object;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProtoReader"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\t\u001a\u0004\u0018\u00010\u00012\u0006\u0010\n\u001a\u00020\u0008J\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u00012\u0006\u0010\n\u001a\u00020\u0008J\u000e\u0010\u000c\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u0008J\u0010\u0010\r\u001a\u0004\u0018\u00010\u00002\u0006\u0010\n\u001a\u00020\u0008J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\n\u001a\u00020\u0008J\u0008\u0010\u0010\u001a\u00020\u0011H\u0002J\u0012\u0010\u0012\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0013\u001a\u00020\u0008H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;",
        "",
        "payload",
        "",
        "([B)V",
        "getPayload",
        "()[B",
        "pos",
        "",
        "readField",
        "targetTag",
        "readFieldNext",
        "readInt",
        "readMessage",
        "readString",
        "",
        "readVarint",
        "",
        "skipField",
        "wire",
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
.field private final payload:[B

.field private pos:I


# direct methods
.method public constructor <init>([B)V
    .registers 3

    const-string v0, "payload"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->payload:[B

    return-void
.end method

.method private final readVarint()J
    .registers 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 290
    :cond_3
    iget v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->payload:[B

    array-length v5, v4

    if-ge v3, v5, :cond_1f

    add-int/lit8 v5, v3, 0x1

    .line 291
    iput v5, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    aget-byte v3, v4, v3

    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_1f

    add-int/lit8 v2, v2, 0x7

    const/16 v3, 0x40

    if-le v2, v3, :cond_3

    :cond_1f
    return-wide v0
.end method

.method private final skipField(I)Ljava/lang/Object;
    .registers 4

    if-eqz p1, :cond_25

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_13

    const/4 v0, 0x5

    if-eq p1, v0, :cond_c

    goto :goto_28

    .line 308
    :cond_c
    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    add-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    goto :goto_28

    .line 305
    :cond_13
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readVarint()J

    move-result-wide v0

    long-to-int p1, v0

    .line 306
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    goto :goto_28

    .line 303
    :cond_1e
    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    add-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    goto :goto_28

    .line 302
    :cond_25
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readVarint()J

    :goto_28
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public final getPayload()[B
    .registers 2

    .line 236
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->payload:[B

    return-object v0
.end method

.method public final readField(I)Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 255
    iput v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    .line 256
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readFieldNext(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final readFieldNext(I)Ljava/lang/Object;
    .registers 8

    :goto_0
    const/4 v0, 0x0

    .line 262
    :try_start_1
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->payload:[B

    array-length v2, v2

    if-ge v1, v2, :cond_49

    .line 263
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readVarint()J

    move-result-wide v1

    const/4 v3, 0x3

    shr-long v3, v1, v3

    long-to-int v3, v3

    const-wide/16 v4, 0x7

    and-long/2addr v1, v4

    long-to-int v1, v1

    if-ne v3, p1, :cond_45

    if-eqz v1, :cond_3c

    const/4 p1, 0x2

    if-eq v1, p1, :cond_20

    .line 277
    invoke-direct {p0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->skipField(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_44

    .line 271
    :cond_20
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readVarint()J

    move-result-wide v1

    long-to-int p1, v1

    .line 272
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    add-int v2, v1, p1

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->payload:[B

    array-length v4, v3

    if-le v2, v4, :cond_2f

    return-object v0

    :cond_2f
    add-int v2, v1, p1

    .line 273
    invoke-static {v3, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v1

    .line 274
    iget v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->pos:I

    move-object p1, v1

    goto :goto_44

    .line 269
    :cond_3c
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readVarint()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    :goto_44
    return-object p1

    .line 280
    :cond_45
    invoke-direct {p0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->skipField(I)Ljava/lang/Object;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_48} :catch_49

    goto :goto_0

    :catch_49
    :cond_49
    return-object v0
.end method

.method public final readInt(I)I
    .registers 4

    .line 240
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readField(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_b

    check-cast p1, Ljava/lang/Long;

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-int p1, v0

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method public final readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;
    .registers 4

    .line 249
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readField(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, [B

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    check-cast p1, [B

    goto :goto_d

    :cond_c
    move-object p1, v1

    :goto_d
    if-nez p1, :cond_10

    return-object v1

    .line 250
    :cond_10
    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;-><init>([B)V

    return-object v0
.end method

.method public final readString(I)Ljava/lang/String;
    .registers 4

    .line 244
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readField(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, [B

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    check-cast p1, [B

    goto :goto_d

    :cond_c
    move-object p1, v1

    :goto_d
    if-nez p1, :cond_10

    return-object v1

    .line 245
    :cond_10
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.ProtoWriter (com.lagradost.quicknovel.providers.WuxiaWorldProvider$ProtoWriter)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;
.super Ljava/lang/Object;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProtoWriter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\n \u0007*\u0004\u0018\u00010\u00060\u0006J\u0006\u0010\u0008\u001a\u00020\u0006J\u0016\u0010\t\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bJ\u0016\u0010\r\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u0006J\u0016\u0010\u000f\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0010J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u000bH\u0002J\u0010\u0010\u0014\u001a\u00020\u00122\u0006\u0010\u000c\u001a\u00020\u0015H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;",
        "",
        "()V",
        "out",
        "Ljava/io/ByteArrayOutputStream;",
        "toByteArray",
        "",
        "kotlin.jvm.PlatformType",
        "toGrpcFrame",
        "writeInt",
        "tag",
        "",
        "value",
        "writeMessage",
        "payload",
        "writeString",
        "",
        "writeTag",
        "",
        "wireType",
        "writeVarint",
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
.field private final out:Ljava/io/ByteArrayOutputStream;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    return-void
.end method

.method private final writeTag(II)V
    .registers 3

    shl-int/lit8 p1, p1, 0x3

    or-int/2addr p1, p2

    int-to-long p1, p1

    .line 213
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeVarint(J)V

    return-void
.end method

.method private final writeVarint(J)V
    .registers 8

    :goto_0
    const-wide/16 v0, -0x80

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_18

    .line 219
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    const-wide/16 v1, 0x7f

    and-long/2addr v1, p1

    const-wide/16 v3, 0x80

    or-long/2addr v1, v3

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v0, 0x7

    ushr-long/2addr p1, v0

    goto :goto_0

    .line 222
    :cond_18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    long-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method


# virtual methods
.method public final toByteArray()[B
    .registers 2

    .line 225
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public final toGrpcFrame()[B
    .registers 4

    .line 227
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->toByteArray()[B

    move-result-object v0

    .line 228
    array-length v1, v0

    add-int/lit8 v1, v1, 0x5

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    .line 229
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 230
    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 231
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 232
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    const-string v1, "array(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final writeInt(II)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;
    .registers 4

    const/4 v0, 0x0

    .line 192
    invoke-direct {p0, p1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeTag(II)V

    int-to-long p1, p2

    .line 193
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeVarint(J)V

    return-object p0
.end method

.method public final writeMessage(I[B)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;
    .registers 5

    const-string v0, "payload"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 206
    invoke-direct {p0, p1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeTag(II)V

    .line 207
    array-length p1, p2

    int-to-long v0, p1

    invoke-direct {p0, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeVarint(J)V

    .line 208
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V

    return-object p0
.end method

.method public final writeString(ILjava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;
    .registers 5

    const-string v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 198
    invoke-direct {p0, p1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeTag(II)V

    .line 199
    sget-object p1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string p2, "getBytes(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    array-length p2, p1

    int-to-long v0, p2

    invoke-direct {p0, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->writeVarint(J)V

    .line 201
    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoWriter;->out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p2, p1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    return-object p0
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.WuxiaSearchItem (com.lagradost.quicknovel.providers.WuxiaWorldProvider$WuxiaSearchItem)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;
.super Ljava/lang/Object;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WuxiaSearchItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0001\u0010\u0004\u001a\u00020\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J)\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0003\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0003\u0010\u0004\u001a\u00020\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0008\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
        "",
        "name",
        "",
        "slug",
        "coverUrl",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getCoverUrl",
        "()Ljava/lang/String;",
        "getName",
        "getSlug",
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
.field private final coverUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final slug:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "name"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "coverUrl"
        .end annotation
    .end param

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    .line 61
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "name"
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "slug"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "coverUrl"
        .end annotation
    .end param

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slug"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getCoverUrl()Ljava/lang/String;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    if-nez v1, :cond_17

    const/4 v1, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1b
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->coverUrl:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WuxiaSearchItem(name="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", slug="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverUrl="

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

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.WuxiaSearchResponse (com.lagradost.quicknovel.providers.WuxiaWorldProvider$WuxiaSearchResponse)
.class public final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;
.super Ljava/lang/Object;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "WuxiaSearchResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u0015\u0012\u000e\u0008\u0001\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J\u000f\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u0019\u0010\t\u001a\u00020\u00002\u000e\u0008\u0003\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0001J\u0013\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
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
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "items"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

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
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/util/List;)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;
    .registers 3
    .param p1    # Ljava/util/List;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "items"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchResponse;->items:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "WuxiaSearchResponse(items="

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

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getCachedNovelList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider"
    f = "WuxiaWorldProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x140,
        0x2b,
        0x14e
    }
    m = "getCachedNovelList"
    n = {
        "this",
        "$this$withLock_u24default$iv",
        "this",
        "this",
        "novels",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->access$getCachedNovelList(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.C02531 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider"
    f = "WuxiaWorldProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x5f,
        0x6d,
        0x86
    }
    m = "load"
    n = {
        "this",
        "url",
        "slug",
        "this",
        "url",
        "slug",
        "novelNode",
        "name"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WuxiaWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider$load$2"
    f = "WuxiaWorldProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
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

    new-instance v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    invoke-direct {v0, v1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 134
    iget v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->label:I

    if-nez v0, :cond_76

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 135
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1f

    invoke-virtual {v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    :cond_1f
    move-object v0, v1

    :goto_20
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/16 v3, 0x9

    invoke-virtual {v0, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v0

    if-eqz v0, :cond_33

    invoke-virtual {v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_43

    :cond_33
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-virtual {v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_43

    :cond_42
    move-object v0, v1

    :cond_43
    :goto_43
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 137
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/16 v3, 0xd

    invoke-virtual {v0, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readMessage(I)Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-virtual {v0, v2}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_56

    :cond_55
    move-object v0, v1

    :goto_56
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$load$2;->$novelNode:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$ProtoReader;->readInt(I)I

    move-result v0

    if-eqz v0, :cond_6e

    if-eq v0, v2, :cond_6b

    const/4 v2, 0x2

    if-eq v0, v2, :cond_68

    goto :goto_70

    .line 142
    :cond_68
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_70

    .line 141
    :cond_6b
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_70

    .line 143
    :cond_6e
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 140
    :goto_70
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 146
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 134
    :cond_76
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.C02541 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider"
    f = "WuxiaWorldProvider.kt"
    i = {
        0x0
    }
    l = {
        0x9e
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.C02551 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider"
    f = "WuxiaWorldProvider.kt"
    i = {}
    l = {
        0x4a
    }
    m = "loadMainPage"
    n = {}
    s = {}
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider.C02561 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WuxiaWorldProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.WuxiaWorldProvider"
    f = "WuxiaWorldProvider.kt"
    i = {
        0x0
    }
    l = {
        0x4f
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$novels$1$1 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$getCachedNovelList$novels$1$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->getCachedNovelList(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;->$novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 46
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$getCachedNovelList$novels$1$1;->$novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getCoverUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.WuxiaWorldProvider$search$2$1 (com.lagradost.quicknovel.providers.WuxiaWorldProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "WuxiaWorldProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 82
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/WuxiaWorldProvider$WuxiaSearchItem;->getCoverUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
