###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider (com.lagradost.quicknovel.providers.CrimsonScrollsProvider)
.class public final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;,
        Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;,
        Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrimsonScrollsProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrimsonScrollsProvider.kt\ncom/lagradost/quicknovel/providers/CrimsonScrollsProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n*L\n1#1,190:1\n1603#2,9:191\n1855#2:200\n1856#2:203\n1612#2:204\n1603#2,9:205\n1855#2:214\n1856#2:216\n1612#2:217\n1855#2,2:228\n288#2,2:240\n1549#2:242\n1620#2,3:243\n1#3:201\n1#3:202\n1#3:215\n120#4,10:218\n120#4,10:230\n*S KotlinDebug\n*F\n+ 1 CrimsonScrollsProvider.kt\ncom/lagradost/quicknovel/providers/CrimsonScrollsProvider\n*L\n51#1:191,9\n51#1:200\n51#1:203\n51#1:204\n69#1:205,9\n69#1:214\n69#1:216\n69#1:217\n129#1:228,2\n152#1:240,2\n155#1:242\n155#1:243,3\n51#1:202\n69#1:215\n105#1:218,10\n135#1:230,10\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000v\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001:\u0003>?@B\u0005\u00a2\u0006\u0002\u0010\u0002J \u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010#\u001a\u00020\u00052\u0006\u0010$\u001a\u00020\u0005H\u0082@\u00a2\u0006\u0002\u0010%J\u001c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\u0006\u0010#\u001a\u00020\u0005H\u0082@\u00a2\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010+2\u0006\u0010,\u001a\u00020\u0013H\u0096@\u00a2\u0006\u0002\u0010-J\u0018\u0010.\u001a\u0004\u0018\u00010\u00132\u0006\u0010,\u001a\u00020\u0013H\u0096@\u00a2\u0006\u0002\u0010-J4\u0010/\u001a\u0002002\u0006\u0010$\u001a\u00020\u00052\u0008\u00101\u001a\u0004\u0018\u00010\u00132\u0008\u00102\u001a\u0004\u0018\u00010\u00132\u0008\u00103\u001a\u0004\u0018\u00010\u0013H\u0096@\u00a2\u0006\u0002\u00104J\u001e\u00105\u001a\u0008\u0012\u0004\u0012\u00020(0\'2\u000e\u00106\u001a\n\u0012\u0004\u0012\u000207\u0018\u00010\'H\u0002J\u0016\u00108\u001a\u0008\u0012\u0004\u0012\u0002090\'2\u0006\u0010:\u001a\u00020;H\u0002J\u001c\u0010<\u001a\u0008\u0012\u0004\u0012\u0002090\'2\u0006\u0010=\u001a\u00020\u0013H\u0096@\u00a2\u0006\u0002\u0010-R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0005X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u0013X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\u001c\u001a\u0004\u0008\u0019\u0010\u001aR\u0014\u0010\u001d\u001a\u00020\u0013X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0015R\u0014\u0010\u001f\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u000e\u00a8\u0006A"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "chapterCache",
        "",
        "",
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;",
        "chapterCacheMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "chapterCacheTtlMs",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "getIconId",
        "()Ljava/lang/Integer;",
        "mainUrl",
        "",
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
        "usesCloudFlareKiller",
        "getUsesCloudFlareKiller",
        "fetchChapterPage",
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
        "novelId",
        "page",
        "(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchChapters",
        "",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseChapterItems",
        "items",
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
        "parseNovels",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "search",
        "query",
        "CachedChapters",
        "CrimsonChapterItem",
        "CrimsonChapterPage",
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
.field private final chapterCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;",
            ">;"
        }
    .end annotation
.end field

.field private final chapterCacheMutex:Lkotlinx/coroutines/sync/Mutex;

.field private final chapterCacheTtlMs:J

.field private final hasMainPage:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper$delegate:Lkotlin/Lazy;

.field private final name:Ljava/lang/String;

.field private final usesCloudFlareKiller:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 17
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 18
    const-string v0, "Crimson Scrolls"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->name:Ljava/lang/String;

    .line 19
    const-string v0, "https://crimsonscrolls.net"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->hasMainPage:Z

    .line 21
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_crimsonscrolls:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->iconId:I

    .line 22
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->usesCloudFlareKiller:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 24
    invoke-static {v1, v0, v2}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    const-wide/32 v0, 0x1b7740

    .line 25
    iput-wide v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCacheTtlMs:J

    .line 26
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCache:Ljava/util/Map;

    .line 28
    sget-object v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->mapper$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$fetchChapterPage(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 4

    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapterPage(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchChapters(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapters(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final fetchChapterPage(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 78
    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    :try_start_2e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_31} :catch_a9

    goto :goto_96

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 80
    :try_start_3d
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/wp-json/crimsonscrolls/v2/novel-chapters?novel_id="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&tier=free&page="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&per_page=100&order=ASC"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 81
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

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

    if-ne v1, v2, :cond_95

    return-object v2

    :cond_95
    move-object v2, v0

    :goto_96
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    invoke-virtual {v2, v1, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;
    :try_end_a8
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_a8} :catch_a9

    goto :goto_aa

    :catch_a9
    const/4 v1, 0x0

    :goto_aa
    return-object v1
.end method

.method private final fetchChapters(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;

    iget v1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;

    invoke-direct {v0, p0, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 104
    iget v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v2, :cond_72

    if-eq v2, v6, :cond_64

    if-eq v2, v5, :cond_5a

    if-eq v2, v4, :cond_4b

    if-ne v2, v3, :cond_43

    iget p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/sync/Mutex;

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v0, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_153

    :cond_43
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4b
    iget p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_109

    :cond_5a
    iget p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_c1

    :cond_64
    iget p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/sync/Mutex;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_87

    :cond_72
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 105
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 223
    iput-object p0, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    iput p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iput v6, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    invoke-interface {v2, v7, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_86

    return-object v1

    :cond_86
    move-object v8, p0

    .line 106
    :goto_87
    :try_start_87
    iget-object p2, v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCache:Ljava/util/Map;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {p2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    .line 107
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    if-eqz p2, :cond_ac

    .line 108
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->getFetchedAt()J

    move-result-wide v11

    sub-long/2addr v9, v11

    iget-wide v11, v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCacheTtlMs:J

    cmp-long v9, v9, v11

    if-gez v9, :cond_ac

    .line 109
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->getChapters()Ljava/util/List;

    move-result-object p1
    :try_end_a8
    .catchall {:try_start_87 .. :try_end_a8} :catchall_170

    .line 227
    invoke-interface {v2, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object p1

    .line 111
    :cond_ac
    :try_start_ac
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_ae
    .catchall {:try_start_ac .. :try_end_ae} :catchall_170

    .line 227
    invoke-interface {v2, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 113
    iput-object v8, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    iput-object v7, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    iput p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iput v5, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    invoke-direct {v8, p1, v6, v0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapterPage(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_c0

    return-object v1

    :cond_c0
    move-object v2, v8

    :goto_c1
    check-cast p2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    if-nez p2, :cond_ca

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 114
    :cond_ca
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->getItems()Ljava/util/List;

    move-result-object v8

    invoke-direct {v2, v8}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->parseChapterItems(Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/util/Collection;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v8

    .line 115
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->getPages()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_e3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_e4

    :cond_e3
    move p2, v6

    :goto_e4
    if-le p2, v6, :cond_137

    .line 118
    new-instance v6, Lkotlin/ranges/IntRange;

    invoke-direct {v6, v5, p2}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    .line 119
    new-instance v5, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;

    invoke-direct {v5, p2, v2, p1, v7}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    iput p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iput v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    invoke-static {v5, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_107

    return-object v1

    :cond_107
    move-object v4, v2

    move-object v2, v8

    .line 104
    :goto_109
    check-cast p2, Ljava/util/List;

    .line 129
    check-cast p2, Ljava/lang/Iterable;

    .line 228
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_111
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_135

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkotlin/Pair;

    .line 129
    invoke-virtual {v5}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    if-eqz v5, :cond_12a

    .line 130
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->getItems()Ljava/util/List;

    move-result-object v5

    goto :goto_12b

    :cond_12a
    move-object v5, v7

    :goto_12b
    invoke-direct {v4, v5}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->parseChapterItems(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v2, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_111

    :cond_135
    move-object v8, v2

    move-object v2, v4

    .line 134
    :cond_137
    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    .line 135
    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCacheMutex:Lkotlinx/coroutines/sync/Mutex;

    .line 235
    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->L$2:Ljava/lang/Object;

    iput p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->I$0:I

    iput v3, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    invoke-interface {v4, v7, v0}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_150

    return-object v1

    :cond_150
    move-object v0, v2

    move-object v1, v4

    move-object v2, p2

    .line 237
    :goto_153
    :try_start_153
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    .line 136
    iget-object p2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->chapterCache:Ljava/util/Map;

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v0, v3, v4, v2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;-><init>(JLjava/util/List;)V

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_167
    .catchall {:try_start_153 .. :try_end_167} :catchall_16b

    .line 239
    invoke-interface {v1, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v2

    :catchall_16b
    move-exception p1

    invoke-interface {v1, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1

    :catchall_170
    move-exception p1

    .line 227
    invoke-interface {v2, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final parseChapterItems(Ljava/util/List;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_6

    .line 69
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_6
    check-cast p1, Ljava/lang/Iterable;

    .line 205
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 214
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_13
    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_93

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 213
    check-cast v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;

    .line 70
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->getUrl()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8d

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_32

    goto :goto_33

    :cond_32
    move-object v2, v3

    :goto_33
    if-nez v2, :cond_36

    goto :goto_8d

    .line 71
    :cond_36
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_47

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_48

    :cond_47
    move-object v4, v3

    :goto_48
    const-string v5, ""

    if-nez v4, :cond_4d

    move-object v4, v5

    .line 72
    :cond_4d
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->getNumber()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5d

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_5d
    if-nez v3, :cond_60

    goto :goto_61

    :cond_60
    move-object v5, v3

    .line 73
    :goto_61
    move-object v1, v4

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_6d

    goto :goto_7c

    :cond_6d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Chapter "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_7c
    move-object v6, v4

    .line 74
    move-object v5, p0

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v5, v2}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v3

    :cond_8d
    :goto_8d
    if-eqz v3, :cond_13

    .line 213
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 217
    :cond_93
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final parseNovels(Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 15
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

    .line 51
    const-string v0, "article.cs-browse-card, div.novel-list-card, a.live-search-item"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    const-string v0, "select(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 200
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_fa

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 199
    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 52
    const-string v2, ".cs-browse-card__body h2 a, a.cs-browse-card__cover, h3.novel-title a, a"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_3a

    .line 53
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "a"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f3

    move-object v2, v1

    .line 54
    :cond_3a
    const-string v4, "href"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_4f

    goto :goto_50

    :cond_4f
    move-object v4, v3

    :goto_50
    if-nez v4, :cond_54

    goto/16 :goto_f3

    .line 55
    :cond_54
    const-string v5, ".cs-browse-card__body h2 a, h3.novel-title, div.live-search-title"

    invoke-virtual {v1, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_7f

    .line 56
    const-string v6, "title"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6e

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    :cond_6e
    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_7f

    .line 55
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_7f

    goto :goto_a3

    .line 57
    :cond_7f
    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    const-string v5, "text(...)"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_9f

    move-object v5, v2

    goto :goto_a0

    :cond_9f
    move-object v5, v3

    :goto_a0
    if-nez v5, :cond_a3

    goto :goto_f3

    :cond_a3
    :goto_a3
    move-object v7, v5

    .line 59
    const-string v2, ".cs-browse-card__cover img, div.novel-cover img, img.live-search-cover, img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_dd

    .line 60
    const-string v2, "data-src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_dd

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_c5

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_c5
    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_dd

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_da

    const-string v2, "abs:data-src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_da
    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    .line 62
    :cond_dd
    move-object v6, p0

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v6, v4}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;

    invoke-direct {v1, p0, v3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Ljava/lang/String;)V

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v3

    :cond_f3
    :goto_f3
    if-eqz v3, :cond_18

    .line 199
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_18

    .line 204
    :cond_fa
    check-cast v0, Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getUsesCloudFlareKiller()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->usesCloudFlareKiller:Z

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 141
    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    const/4 v15, 0x3

    const/4 v14, 0x2

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v3, :cond_85

    if-eq v3, v12, :cond_72

    if-eq v3, v14, :cond_3e

    if-ne v3, v15, :cond_36

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_27b

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v13, v10

    move-object v4, v11

    move-object v11, v9

    move-object v9, v3

    move-object/from16 v21, v8

    move-object v8, v5

    move-object/from16 v5, v21

    move-object/from16 v22, v7

    move-object v7, v6

    move-object/from16 v6, v22

    goto/16 :goto_247

    :cond_72
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v11, v5

    move-object/from16 v21, v3

    move-object v3, v1

    move-object/from16 v1, v21

    goto :goto_bf

    :cond_85
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 142
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$1:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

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

    if-ne v3, v12, :cond_be

    return-object v12

    :cond_be
    move-object v11, v0

    :goto_bf
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 143
    const-string v4, "h1"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_27e

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_27e

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_e1

    goto/16 :goto_27e

    .line 145
    :cond_e1
    const-string v5, ".cs-cover img"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const-string v6, "src"

    if-eqz v5, :cond_110

    .line 146
    const-string v7, "data-src"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_fd

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_fd
    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-nez v8, :cond_10b

    const-string v7, "abs:data-src"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_10b
    move-object v13, v7

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_11e

    .line 147
    :cond_110
    const-string v5, "img.cover"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_11d

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_11e

    :cond_11d
    const/4 v13, 0x0

    .line 149
    :cond_11e
    :goto_11e
    const-string v5, ".cs-about-synopsis .cs-prose, .cs-about-synopsis, #synopsis-full"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_137

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_137

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_138

    :cond_137
    const/4 v5, 0x0

    .line 151
    :goto_138
    const-string v6, ".cs-novel-details dl div, dl div"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    const-string v7, "select(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .line 240
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_149
    :goto_149
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_170

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 152
    const-string v10, "dt"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_16e

    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_16e

    const-string v10, "Author"

    const/4 v14, 0x1

    invoke-static {v9, v10, v14}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-ne v9, v14, :cond_149

    goto :goto_171

    :cond_16e
    const/4 v14, 0x1

    goto :goto_149

    :cond_170
    const/4 v8, 0x0

    :goto_171
    check-cast v8, Lorg/jsoup/nodes/Element;

    if-eqz v8, :cond_18e

    .line 153
    const-string v6, "dd"

    invoke-virtual {v8, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_18e

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_18e

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_18f

    :cond_18e
    const/4 v6, 0x0

    .line 155
    :goto_18f
    const-string v8, ".cs-detail-genres a, .cs-genre-chip"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    .line 242
    new-instance v7, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v8, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .line 243
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1ab
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1ce

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 244
    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 155
    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v9

    const-string v10, "text(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    .line 244
    invoke-interface {v7, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1ab

    .line 245
    :cond_1ce
    check-cast v7, Ljava/util/List;

    .line 157
    const-string v8, ".cs-cover-status, .cs-nsb-badge"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_1e9

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_1e9

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1ea

    :cond_1e9
    const/4 v8, 0x0

    .line 159
    :goto_1ea
    const-string v9, "[data-novel-chapters]"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_205

    const-string v10, "data-novel-chapters"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_205

    invoke-static {v9}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_205

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_221

    .line 160
    :cond_205
    const-string v9, "#chapter-list"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_21a

    const-string v9, "data-novel"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_21a

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_21b

    :cond_21a
    const/4 v3, 0x0

    :goto_21b
    if-eqz v3, :cond_27c

    .line 159
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 163
    :goto_221
    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v9, 0x2

    iput v9, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    invoke-direct {v11, v3, v2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapters(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v12, :cond_23b

    return-object v12

    :cond_23b
    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v13

    move-object v13, v1

    move-object v1, v3

    move-object/from16 v21, v11

    move-object v11, v4

    move-object/from16 v4, v21

    .line 141
    :goto_247
    check-cast v1, Ljava/util/List;

    .line 165
    move-object v14, v4

    check-cast v14, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v15, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;

    const/4 v10, 0x0

    move-object v3, v15

    invoke-direct/range {v3 .. v10}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v15

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v15, 0x0

    move-object v3, v14

    move-object v4, v11

    move-object v5, v13

    move-object v6, v1

    move-object v9, v2

    move-object v11, v15

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_27b

    return-object v12

    :cond_27b
    :goto_27b
    return-object v1

    :cond_27c
    const/4 v3, 0x0

    return-object v3

    :cond_27e
    :goto_27e
    const/4 v3, 0x0

    return-object v3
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

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 174
    iget v3, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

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

    .line 175
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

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

    .line 176
    const-string v1, "article.cs-reader"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-nez v1, :cond_75

    .line 177
    const-string v1, "#chapter-display"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    :cond_75
    if-nez v1, :cond_79

    const/4 v0, 0x0

    return-object v0

    .line 181
    :cond_79
    const-string v0, "header, nav, form, section, aside, figure, script, style, svg, ins, .cs-chapter-ad, .cs-home-ad, .cs-kofi-widget, .cs-copy-watermark, .cs-reader-bar, .cs-reader-tools, .cs-reader-nav-button, .cs-reader-toc, hr.cs-attrib-divider, div.cs-attrib, p.cs-chapter-attrib"

    .line 180
    invoke-virtual {v1, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 187
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 27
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

    move-object/from16 v1, p5

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 88
    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_7e

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 94
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/novels/recently-updated/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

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

    if-ne v1, v2, :cond_7d

    return-object v2

    :cond_7d
    move-object v2, v0

    :goto_7e
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 95
    new-instance v3, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->parseNovels(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 98
    iget v3, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_8a

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 99
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/novels/?s="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 100
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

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

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 101
    invoke-direct {v2, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->parseNovels(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.CachedChapters (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$CachedChapters)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;
.super Ljava/lang/Object;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedChapters"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001b\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\u000c\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0003J#\u0010\u000e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;",
        "",
        "fetchedAt",
        "",
        "chapters",
        "",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "(JLjava/util/List;)V",
        "getChapters",
        "()Ljava/util/List;",
        "getFetchedAt",
        "()J",
        "component1",
        "component2",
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
.field private final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;"
        }
    .end annotation
.end field

.field private final fetchedAt:J


# direct methods
.method public constructor <init>(JLjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;)V"
        }
    .end annotation

    const-string v0, "chapters"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    .line 47
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;JLjava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-wide p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    :cond_6
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_c

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    :cond_c
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->copy(JLjava/util/List;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .registers 3

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    return-wide v0
.end method

.method public final component2()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final copy(JLjava/util/List;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;"
        }
    .end annotation

    const-string v0, "chapters"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;-><init>(JLjava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;

    iget-wide v3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    iget-wide v5, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_15

    return v2

    :cond_15
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_20

    return v2

    :cond_20
    return v0
.end method

.method public final getChapters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final getFetchedAt()J
    .registers 3

    .line 46
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    return-wide v0
.end method

.method public hashCode()I
    .registers 3

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->fetchedAt:J

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CachedChapters;->chapters:Ljava/util/List;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "CachedChapters(fetchedAt="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapters="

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

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.CrimsonChapterItem (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$CrimsonChapterItem)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;
.super Ljava/lang/Object;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CrimsonChapterItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B-\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J9\u0010\u0011\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
        "",
        "number",
        "",
        "title",
        "url",
        "date",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getDate",
        "()Ljava/lang/String;",
        "getNumber",
        "getTitle",
        "getUrl",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final date:Ljava/lang/String;

.field private final number:Ljava/lang/String;

.field private final title:Ljava/lang/String;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    .line 40
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;
    .registers 6

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getDate()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    return-object v0
.end method

.method public final getNumber()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->number:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->url:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;->date:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CrimsonChapterItem(number="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", title="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", date="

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

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.CrimsonChapterPage (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$CrimsonChapterPage)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;
.super Ljava/lang/Object;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CrimsonChapterPage"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0008J\u0011\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ8\u0010\u0012\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0013J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000e\u0010\u000c\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
        "",
        "items",
        "",
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
        "pages",
        "",
        "page",
        "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)V",
        "getItems",
        "()Ljava/util/List;",
        "getPage",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getPages",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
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
.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;"
        }
    .end annotation
.end field

.field private final page:Ljava/lang/Integer;

.field private final pages:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    .line 34
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    .line 35
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->copy(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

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
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;-><init>(Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getItems()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterItem;",
            ">;"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    return-object v0
.end method

.method public final getPage()Ljava/lang/Integer;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getPages()Ljava/lang/Integer;
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->items:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->pages:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;->page:Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "CrimsonChapterPage(items="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", pages="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", page="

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

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapterPage$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapterPage(IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
    i = {
        0x0
    }
    l = {
        0x51
    }
    m = "fetchChapterPage"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapterPage$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->access$fetchChapterPage(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.C00491 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapters(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0xc4,
        0x71,
        0x77,
        0xd0
    }
    m = "fetchChapters"
    n = {
        "this",
        "$this$withLock_u24default$iv",
        "novelId",
        "this",
        "novelId",
        "this",
        "chapterList",
        "novelId",
        "this",
        "finalList",
        "$this$withLock_u24default$iv",
        "novelId"
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "I$0",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->access$fetchChapters(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.C00501 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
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
        0x1
    }
    l = {
        0x8e,
        0xa3,
        0xa5
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "title",
        "cover",
        "summaryText",
        "authorText",
        "genresText",
        "rawStatus"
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
        "L$7"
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

.field L$7:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CrimsonScrollsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$load$2"
    f = "CrimsonScrollsProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorText:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $genresText:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rawStatus:Ljava/lang/String;

.field final synthetic $summaryText:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$cover:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$summaryText:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$authorText:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$genresText:Ljava/util/List;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$rawStatus:Ljava/lang/String;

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

    new-instance v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$cover:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$summaryText:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$authorText:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$genresText:Ljava/util/List;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$rawStatus:Ljava/lang/String;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 165
    iget v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->label:I

    if-nez v0, :cond_34

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 166
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$summaryText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$authorText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$genresText:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 170
    check-cast p1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$load$2;->$rawStatus:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 171
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 165
    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.C00511 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.C00521 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
    i = {
        0x0
    }
    l = {
        0x5e
    }
    m = "loadMainPage"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider.C00531 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "CrimsonScrollsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider"
    f = "CrimsonScrollsProvider.kt"
    i = {
        0x0
    }
    l = {
        0x64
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider$mapper$2 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "CrimsonScrollsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;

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

    .line 29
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

    .line 28
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$parseNovels$1$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "CrimsonScrollsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->parseNovels(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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
.field final synthetic $poster:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;->$poster:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 62
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$parseNovels$1$1;->$poster:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
