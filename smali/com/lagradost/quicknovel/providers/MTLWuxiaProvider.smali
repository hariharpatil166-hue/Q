###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider (com.lagradost.quicknovel.providers.MTLWuxiaProvider)
.class public final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;,
        Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMTLWuxiaProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MTLWuxiaProvider.kt\ncom/lagradost/quicknovel/providers/MTLWuxiaProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,224:1\n1603#2,9:225\n1855#2:234\n1856#2:236\n1612#2:237\n1603#2,9:238\n1855#2:247\n1856#2:249\n1612#2:250\n1603#2,9:251\n1855#2:260\n1856#2:262\n1612#2:263\n1603#2,9:264\n1855#2:273\n1856#2:275\n1612#2:276\n1603#2,9:278\n1855#2:287\n1856#2:289\n1612#2:290\n1#3:235\n1#3:248\n1#3:261\n1#3:274\n1#3:277\n1#3:288\n179#4,2:291\n*S KotlinDebug\n*F\n+ 1 MTLWuxiaProvider.kt\ncom/lagradost/quicknovel/providers/MTLWuxiaProvider\n*L\n63#1:225,9\n63#1:234\n63#1:236\n63#1:237\n84#1:238,9\n84#1:247\n84#1:249\n84#1:250\n108#1:251,9\n108#1:260\n108#1:262\n108#1:263\n109#1:264,9\n109#1:273\n109#1:275\n109#1:276\n138#1:278,9\n138#1:287\n138#1:289\n138#1:290\n63#1:235\n84#1:248\n108#1:261\n109#1:274\n138#1:288\n171#1:291,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001:\u00071234567B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u00052\u0006\u0010!\u001a\u00020\u0005H\u0002J\u0018\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010$\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010%J\u0018\u0010&\u001a\u0004\u0018\u00010\u00052\u0006\u0010$\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010%J4\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020\u000b2\u0008\u0010*\u001a\u0004\u0018\u00010\u00052\u0008\u0010+\u001a\u0004\u0018\u00010\u00052\u0008\u0010,\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u0010-J\u001e\u0010.\u001a\n\u0012\u0004\u0012\u00020/\u0018\u00010\u001b2\u0006\u00100\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010%R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0014\u0010\u000e\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R#\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u00128BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0016\u0010\u0017\u001a\u0004\u0008\u0014\u0010\u0015R\u0014\u0010\u0018\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0010R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u001c0\u001bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001e\u00a8\u00068"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "cursors",
        "",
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
        "",
        "Lkotlin/Pair;",
        "getOrderBys",
        "()Ljava/util/List;",
        "buildTrpcUrl",
        "procedure",
        "jsonInput",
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
        "ChapterDto",
        "ChapterListJson",
        "FilterOption",
        "GenreWrapper",
        "NovelDto",
        "NovelListJson",
        "TagWrapper",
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
.field private final cursors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hasMainPage:Z

.field private final iconId:I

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


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 8
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 9
    const-string v0, "MTL Wuxia"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->name:Ljava/lang/String;

    .line 10
    const-string v0, "https://mtlwuxia.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->hasMainPage:Z

    .line 12
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_placeholder:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->iconId:I

    .line 14
    sget-object v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->mapper$delegate:Lkotlin/Lazy;

    const/4 v1, 0x5

    .line 20
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Views"

    const-string v3, "views"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 21
    const-string v2, "Latest"

    const-string v3, "latest"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 22
    const-string v0, "Rating"

    const-string v2, "rating"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 23
    const-string v0, "Chapters"

    const-string v2, "chapters"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    .line 24
    const-string v0, "Title"

    const-string v2, "title"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 19
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->orderBys:Ljava/util/List;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->cursors:Ljava/util/Map;

    return-void
.end method

.method private final buildTrpcUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"0\":{\"json\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "}}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 31
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "utf-8"

    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/api/trpc/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "?batch=1&input="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 12
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 10
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->name:Ljava/lang/String;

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

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 45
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 93
    iget v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const-string v13, "json"

    const-string v14, "data"

    const-string v12, "result"

    const-string v11, "/novel/"

    const/4 v10, 0x3

    const/4 v8, 0x1

    const/4 v7, 0x2

    if-eqz v4, :cond_bc

    if-eq v4, v8, :cond_9c

    if-eq v4, v7, :cond_47

    if-ne v4, v10, :cond_3f

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_37b

    :cond_3f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_47
    iget v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->I$0:I

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$9:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$8:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v9, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    move/from16 v20, v1

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    move-object/from16 p1, v1

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    move-object/from16 v21, v1

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    move-object/from16 v23, v11

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    move-object/from16 v11, v21

    const/16 v16, 0x3

    const/16 v17, 0x0

    const/16 v21, 0x1

    move-object v14, v8

    move-object v13, v10

    move/from16 v10, v20

    move-object v8, v2

    move-object v2, v15

    move-object v15, v3

    move-object v3, v5

    move-object v5, v9

    move-object v9, v7

    const/4 v7, 0x2

    move-object/from16 v41, v12

    move-object v12, v6

    move-object/from16 v6, v41

    goto/16 :goto_3ff

    :cond_9c
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v1

    move-object v1, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v12

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    const/16 v21, 0x1

    move-object v4, v2

    move-object v2, v15

    goto/16 :goto_138

    :cond_bc
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 v2, 0x2

    const/4 v6, 0x0

    .line 94
    invoke-static {v1, v11, v6, v2, v6}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "/"

    invoke-static {v4, v5, v6, v2, v6}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "?"

    invoke-static {v4, v5, v6, v2, v6}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 95
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "{\"slug\":\""

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\"}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 96
    const-string v5, "novel.getBySlug"

    invoke-direct {v0, v5, v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->buildTrpcUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 98
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$2:Ljava/lang/Object;

    const/4 v8, 0x1

    iput v8, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const/4 v7, 0x0

    move-object v9, v6

    move-object v6, v7

    const/16 v17, 0x0

    move/from16 v21, v8

    move-object/from16 v8, v17

    const/4 v2, 0x0

    move-object/from16 v9, v17

    const/16 v17, 0x0

    move-object/from16 v22, v10

    move/from16 v10, v17

    const/16 v16, 0x0

    move-object/from16 v23, v11

    move/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v24, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v25, v13

    move-object/from16 v26, v14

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

    if-ne v4, v2, :cond_137

    return-object v2

    :cond_137
    move-object v5, v0

    :goto_138
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    .line 99
    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    const/4 v6, 0x0

    .line 100
    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    move-object/from16 v6, v24

    if-eqz v4, :cond_164

    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_164

    move-object/from16 v7, v26

    invoke-virtual {v4, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    move-object/from16 v8, v25

    if-eqz v4, :cond_168

    invoke-virtual {v4, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    goto :goto_169

    :cond_164
    move-object/from16 v8, v25

    move-object/from16 v7, v26

    :cond_168
    const/4 v4, 0x0

    :goto_169
    if-nez v4, :cond_16d

    const/4 v9, 0x0

    return-object v9

    :cond_16d
    const/4 v9, 0x0

    .line 101
    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v10

    check-cast v4, Lcom/fasterxml/jackson/core/TreeNode;

    const-class v11, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    invoke-virtual {v10, v4, v11}, Lcom/fasterxml/jackson/databind/ObjectMapper;->treeToValue(Lcom/fasterxml/jackson/core/TreeNode;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    .line 103
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_184

    const-string v10, "Unknown"

    .line 104
    :cond_184
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getAuthor()Ljava/lang/String;

    move-result-object v11

    .line 105
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getCoverImage()Ljava/lang/String;

    move-result-object v12

    .line 106
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getSynopsis()Ljava/lang/String;

    move-result-object v13

    .line 108
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getGenres()Ljava/util/List;

    move-result-object v14

    if-eqz v14, :cond_1c5

    check-cast v14, Ljava/lang/Iterable;

    .line 251
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .line 260
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1a3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1c2

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 259
    check-cast v16, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;

    .line 108
    invoke-virtual/range {v16 .. v16}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->getGenre()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    move-result-object v16

    if-eqz v16, :cond_1bb

    invoke-virtual/range {v16 .. v16}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->getName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v9, v16

    :cond_1bb
    if-eqz v9, :cond_1c0

    .line 259
    invoke-interface {v15, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1c0
    const/4 v9, 0x0

    goto :goto_1a3

    .line 263
    :cond_1c2
    check-cast v15, Ljava/util/List;

    goto :goto_1c9

    .line 108
    :cond_1c5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v15

    :goto_1c9
    check-cast v15, Ljava/util/Collection;

    .line 109
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getTags()Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_205

    check-cast v9, Ljava/lang/Iterable;

    .line 264
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/Collection;

    .line 273
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1de
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_200

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 272
    check-cast v16, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;

    .line 109
    invoke-virtual/range {v16 .. v16}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->getTag()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    move-result-object v16

    if-eqz v16, :cond_1f7

    invoke-virtual/range {v16 .. v16}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->getName()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    goto :goto_1f8

    :cond_1f7
    const/4 v0, 0x0

    :goto_1f8
    if-eqz v0, :cond_1fd

    .line 272
    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1fd
    move-object/from16 v0, p0

    goto :goto_1de

    .line 276
    :cond_200
    check-cast v14, Ljava/util/List;

    .line 109
    check-cast v14, Ljava/lang/Iterable;

    goto :goto_20c

    :cond_205
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/lang/Iterable;

    .line 108
    :goto_20c
    invoke-static {v15, v14}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 111
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    move-object v15, v3

    move-object v14, v11

    move-object/from16 p1, v13

    move-object v3, v0

    move-object v11, v1

    move-object v1, v5

    move-object v13, v12

    move-object/from16 v0, v22

    const/4 v5, 0x0

    move-object v12, v10

    move/from16 v10, v21

    move-object/from16 v41, v9

    move-object v9, v4

    move-object/from16 v4, v41

    :goto_22a
    if-nez v10, :cond_37c

    if-eqz v5, :cond_230

    goto/16 :goto_37c

    .line 138
    :cond_230
    check-cast v4, Ljava/lang/Iterable;

    .line 278
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 287
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_23d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2e5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 286
    check-cast v6, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;

    .line 139
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->getNumber()Ljava/lang/Float;

    move-result-object v7

    if-eqz v7, :cond_2d5

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 140
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    float-to-int v7, v7

    .line 141
    new-instance v10, Ljava/lang/StringBuilder;

    move-object/from16 p2, v4

    const-string v4, "Chapter "

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->getTitle()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_294

    move-object v4, v6

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_27f

    goto :goto_280

    :cond_27f
    const/4 v6, 0x0

    :goto_280
    if-eqz v6, :cond_294

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v10, " - "

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    :cond_294
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "toString(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    move-object/from16 v24, v1

    check-cast v24, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v10, v23

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/chapter/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    const/16 v29, 0xc

    const/16 v30, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v25, v4

    invoke-static/range {v24 .. v30}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v6

    goto :goto_2da

    :cond_2d5
    move-object/from16 p2, v4

    move-object/from16 v10, v23

    const/4 v6, 0x0

    :goto_2da
    if-eqz v6, :cond_2df

    .line 286
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2df
    move-object/from16 v4, p2

    move-object/from16 v23, v10

    goto/16 :goto_23d

    .line 290
    :cond_2e5
    check-cast v5, Ljava/util/List;

    .line 278
    check-cast v5, Ljava/lang/Iterable;

    .line 145
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 147
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getStatus()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2ff

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "toUpperCase(...)"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_300

    :cond_2ff
    const/4 v6, 0x0

    :goto_300
    if-eqz v6, :cond_339

    .line 148
    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, -0x23cc2ca5

    if-eq v4, v5, :cond_32e

    const v5, 0x5279062b

    if-eq v4, v5, :cond_322

    const v5, 0x7f007292

    if-eq v4, v5, :cond_316

    goto :goto_339

    :cond_316
    const-string v4, "HIATUS"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_31f

    goto :goto_339

    .line 151
    :cond_31f
    sget-object v4, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33b

    .line 148
    :cond_322
    const-string v4, "COMPLETED"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32b

    goto :goto_339

    .line 150
    :cond_32b
    sget-object v4, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33b

    .line 148
    :cond_32e
    const-string v4, "ONGOING"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_339

    .line 149
    sget-object v4, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33b

    .line 152
    :cond_339
    :goto_339
    sget-object v4, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    :goto_33b
    move-object/from16 v29, v4

    .line 155
    move-object v9, v1

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;

    const/16 v30, 0x0

    move-object/from16 v24, v1

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    move-object/from16 v27, p1

    move-object/from16 v28, v3

    invoke-direct/range {v24 .. v30}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v14, v1

    check-cast v14, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$9:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const/4 v13, 0x0

    const/16 v16, 0x8

    const/16 v17, 0x0

    move-object v10, v12

    move-object v12, v0

    invoke-static/range {v9 .. v17}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_37a

    return-object v2

    :cond_37a
    move-object v2, v0

    :goto_37b
    return-object v2

    :cond_37c
    :goto_37c
    move-object/from16 v10, v23

    const/16 v16, 0x3

    const/16 v17, 0x0

    .line 117
    new-instance v18, Ljava/util/LinkedHashMap;

    invoke-direct/range {v18 .. v18}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v23, v10

    move-object/from16 v10, v18

    check-cast v10, Ljava/util/Map;

    move-object/from16 v18, v8

    .line 118
    const-string v8, "novelSlug"

    invoke-interface {v10, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v8, 0x64

    .line 119
    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v19, v7

    const-string v7, "limit"

    invoke-interface {v10, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v5, :cond_3a8

    .line 121
    const-string v7, "cursor"

    invoke-interface {v10, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    :cond_3a8
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    invoke-virtual {v5, v10}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 124
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v7, "chapter.getListByNovel"

    invoke-direct {v1, v7, v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->buildTrpcUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    .line 126
    sget-object v5, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v24

    iput-object v1, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v11, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v0, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v9, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v12, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v14, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v13, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$6:Ljava/lang/Object;

    move-object/from16 v5, p1

    iput-object v5, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v3, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v4, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->L$9:Ljava/lang/Object;

    const/4 v7, 0x0

    iput v7, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->I$0:I

    const/4 v7, 0x2

    iput v7, v15, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const-wide/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v39, 0xffe

    const/16 v40, 0x0

    move-object/from16 v38, v15

    invoke-static/range {v24 .. v40}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_3fe

    return-object v2

    :cond_3fe
    const/4 v10, 0x0

    :goto_3ff
    check-cast v8, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v8}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v8

    .line 127
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v7

    invoke-virtual {v7, v8}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    const/4 v8, 0x0

    .line 128
    invoke-virtual {v7, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    if-eqz v7, :cond_42b

    invoke-virtual {v7, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    if-eqz v7, :cond_42b

    move-object/from16 v8, v19

    invoke-virtual {v7, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    move-object/from16 p1, v0

    move-object/from16 v0, v18

    if-eqz v7, :cond_431

    invoke-virtual {v7, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    goto :goto_433

    :cond_42b
    move-object/from16 p1, v0

    move-object/from16 v0, v18

    move-object/from16 v8, v19

    :cond_431
    move-object/from16 v7, v17

    :goto_433
    if-eqz v7, :cond_469

    move-object/from16 v25, v0

    .line 130
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    check-cast v7, Lcom/fasterxml/jackson/core/TreeNode;

    move-object/from16 v18, v1

    const-class v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

    invoke-virtual {v0, v7, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->treeToValue(Lcom/fasterxml/jackson/core/TreeNode;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

    .line 131
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->getChapters()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_456

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v4, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 132
    :cond_456
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->getNextCursor()Ljava/lang/String;

    move-result-object v0

    move-object v7, v8

    move-object/from16 v1, v18

    move-object/from16 v8, v25

    move-object/from16 v41, v0

    move-object/from16 v0, p1

    move-object/from16 p1, v5

    move-object/from16 v5, v41

    goto/16 :goto_22a

    :cond_469
    move-object/from16 v18, v1

    move-object v7, v8

    move-object v8, v0

    move-object/from16 v0, p1

    move-object/from16 p1, v5

    move-object/from16 v5, v17

    goto/16 :goto_22a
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 164
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_66

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 165
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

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

    :goto_66
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 166
    const-string v3, "script#__NEXT_DATA__"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_7a

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    goto :goto_7b

    :cond_7a
    move-object v1, v3

    :goto_7b
    if-nez v1, :cond_7e

    return-object v3

    .line 168
    :cond_7e
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 169
    const-string v2, "props"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    const-string v5, "pageProps"

    if-eqz v4, :cond_ad

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_ad

    const-string v6, "trpcState"

    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_ad

    const-string v6, "json"

    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_ad

    const-string v6, "queries"

    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    goto :goto_ae

    :cond_ad
    move-object v4, v3

    :goto_ae
    if-eqz v4, :cond_108

    .line 170
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->isContainerNode()Z

    move-result v6

    if-eqz v6, :cond_108

    .line 171
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->fields()Ljava/util/Iterator;

    move-result-object v1

    const-string v2, "fields(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->asSequence(Ljava/util/Iterator;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 291
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ec

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/util/Map$Entry;

    .line 171
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "<get-key>(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "chapter.getByNovelAndNumber"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-static {v4, v5, v6, v7, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c7

    goto :goto_ed

    :cond_ec
    move-object v2, v3

    :goto_ed
    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_11b

    .line 172
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/fasterxml/jackson/databind/JsonNode;

    if-eqz v1, :cond_11b

    const-string v2, "state"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_11b

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    goto :goto_11c

    .line 174
    :cond_108
    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_11b

    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_11b

    const-string v2, "chapter"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    goto :goto_11c

    :cond_11b
    move-object v1, v3

    :goto_11c
    if-nez v1, :cond_11f

    return-object v3

    .line 177
    :cond_11f
    const-string v2, "content"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_12c

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    goto :goto_12d

    :cond_12c
    move-object v2, v3

    :goto_12d
    if-nez v2, :cond_130

    return-object v3

    .line 178
    :cond_130
    const-string v4, "translatorNote"

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_13c

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    .line 180
    :cond_13c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 181
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_15d

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_150

    goto :goto_15d

    .line 183
    :cond_150
    const-string v2, "<hr><p><i>Translator note: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    const-string v2, "</i></p>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :cond_15d
    :goto_15d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 31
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 34
    iget v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    const-string v13, "#"

    const/4 v14, 0x1

    if-eqz v4, :cond_4d

    if-ne v4, v14, :cond_45

    iget v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->I$0:I

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v22, v13

    move/from16 v23, v14

    goto/16 :goto_e6

    :cond_45
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4d
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    if-nez p3, :cond_55

    .line 40
    const-string v2, "views"

    goto :goto_57

    :cond_55
    move-object/from16 v2, p3

    .line 41
    :goto_57
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 42
    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->cursors:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 44
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v5, Ljava/util/Map;

    const/16 v6, 0x14

    .line 45
    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "limit"

    invoke-interface {v5, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    const-string v6, "sortBy"

    invoke-interface {v5, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v4, :cond_92

    .line 48
    const-string v6, "cursor"

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    :cond_92
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 51
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v5, "novel.getAll"

    invoke-direct {v0, v5, v4}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->buildTrpcUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v5, v12

    .line 53
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    iput v1, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->I$0:I

    iput v14, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v22, v13

    move/from16 v23, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v24, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v24

    if-ne v3, v4, :cond_e1

    return-object v4

    :cond_e1
    move-object v5, v2

    move-object v2, v3

    move-object/from16 v4, v21

    move-object v3, v0

    :goto_e6
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v6

    invoke-virtual {v6, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    const/4 v6, 0x0

    .line 55
    invoke-virtual {v2, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    const/4 v6, 0x0

    if-eqz v2, :cond_113

    const-string v7, "result"

    invoke-virtual {v2, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_113

    const-string v7, "data"

    invoke-virtual {v2, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_113

    const-string v7, "json"

    invoke-virtual {v2, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    goto :goto_114

    :cond_113
    move-object v2, v6

    :goto_114
    if-nez v2, :cond_120

    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v4, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v1

    .line 56
    :cond_120
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v7

    check-cast v2, Lcom/fasterxml/jackson/core/TreeNode;

    const-class v8, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    invoke-virtual {v7, v2, v8}, Lcom/fasterxml/jackson/databind/ObjectMapper;->treeToValue(Lcom/fasterxml/jackson/core/TreeNode;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    .line 58
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->getNextCursor()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_152

    .line 60
    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->cursors:Ljava/util/Map;

    add-int/lit8 v1, v1, 0x1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v9, v22

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v8, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    :cond_152
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->getNovels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1b9

    check-cast v1, Ljava/lang/Iterable;

    .line 225
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 234
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_165
    :goto_165
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 233
    check-cast v5, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    .line 64
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_179

    :goto_177
    move-object v5, v6

    goto :goto_1b0

    .line 65
    :cond_179
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getSlug()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_180

    goto :goto_177

    .line 66
    :cond_180
    move-object v9, v3

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/novel/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v7, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;

    invoke-direct {v7, v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;)V

    move-object v11, v7

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v5, 0x0

    move-object v7, v9

    move-object v9, v10

    move v10, v5

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_1b0
    if-eqz v5, :cond_165

    .line 233
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_165

    .line 237
    :cond_1b6
    check-cast v2, Ljava/util/List;

    goto :goto_1bd

    .line 69
    :cond_1b9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 71
    :goto_1bd
    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v1, v4, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v1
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 74
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    const/4 v14, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_3b

    if-ne v3, v5, :cond_33

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_a4

    :cond_33
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 v1, 0x3

    .line 75
    new-array v1, v1, [Lkotlin/Pair;

    const/16 v3, 0x14

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "limit"

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v14

    const-string v3, "sortBy"

    const-string v4, "views"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v5

    const-string v3, "search"

    move-object/from16 v4, p1

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v1, v4

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 76
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "novel.getAll"

    invoke-direct {v0, v3, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->buildTrpcUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 79
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_a3

    return-object v2

    :cond_a3
    move-object v2, v0

    :goto_a4
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 80
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    const/4 v3, 0x0

    .line 81
    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_d1

    const-string v4, "result"

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_d1

    const-string v4, "data"

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_d1

    const-string v4, "json"

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    goto :goto_d2

    :cond_d1
    move-object v1, v3

    :goto_d2
    if-nez v1, :cond_d5

    return-object v3

    .line 82
    :cond_d5
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    check-cast v1, Lcom/fasterxml/jackson/core/TreeNode;

    const-class v5, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    invoke-virtual {v4, v1, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->treeToValue(Lcom/fasterxml/jackson/core/TreeNode;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    .line 84
    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->getNovels()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_14a

    check-cast v1, Ljava/lang/Iterable;

    .line 238
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 247
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f6
    :goto_f6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_147

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 246
    check-cast v5, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    .line 85
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getTitle()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_10a

    :goto_108
    move-object v5, v3

    goto :goto_141

    .line 86
    :cond_10a
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getSlug()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_111

    goto :goto_108

    .line 87
    :cond_111
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/novel/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v6, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;)V

    move-object v10, v6

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v5, 0x0

    move-object v6, v8

    move-object v8, v9

    move v9, v5

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_141
    if-eqz v5, :cond_f6

    .line 246
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    .line 250
    :cond_147
    move-object v3, v4

    check-cast v3, Ljava/util/List;

    :cond_14a
    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.ChapterDto (com.lagradost.quicknovel.providers.MTLWuxiaProvider$ChapterDto)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J2\u0010\u0011\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0012J\u0013\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0005H\u00d6\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\n\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
        "",
        "number",
        "",
        "title",
        "",
        "publishedAt",
        "(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)V",
        "getNumber",
        "()Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "getPublishedAt",
        "()Ljava/lang/String;",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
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
.field private final number:Ljava/lang/Float;

.field private final publishedAt:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    .line 220
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    .line 221
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_6

    move-object p2, v0

    :cond_6
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_b

    move-object p3, v0

    .line 218
    :cond_b
    invoke-direct {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;-><init>(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->copy(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;
    .registers 5

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;-><init>(Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getNumber()Ljava/lang/Float;
    .registers 2

    .line 219
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    return-object v0
.end method

.method public final getPublishedAt()Ljava/lang/String;
    .registers 2

    .line 221
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->number:Ljava/lang/Float;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;->publishedAt:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ChapterDto(number="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", title="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", publishedAt="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.ChapterListJson (com.lagradost.quicknovel.providers.MTLWuxiaProvider$ChapterListJson)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChapterListJson"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B!\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0011\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\'\u0010\u000e\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0006H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;",
        "",
        "chapters",
        "",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
        "nextCursor",
        "",
        "(Ljava/util/List;Ljava/lang/String;)V",
        "getChapters",
        "()Ljava/util/List;",
        "getNextCursor",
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
.field private final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
            ">;"
        }
    .end annotation
.end field

.field private final nextCursor:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    .line 215
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 213
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->copy(Ljava/util/List;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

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
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getChapters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterDto;",
            ">;"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final getNextCursor()Ljava/lang/String;
    .registers 2

    .line 215
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->chapters:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$ChapterListJson;->nextCursor:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ChapterListJson(chapters="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", nextCursor="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.FilterOption (com.lagradost.quicknovel.providers.MTLWuxiaProvider$FilterOption)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FilterOption"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0005J\u000b\u0010\t\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J!\u0010\u000b\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000f\u001a\u00020\u0010H\u00d6\u0001J\t\u0010\u0011\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0007\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;",
        "",
        "name",
        "",
        "slug",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "getSlug",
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
.field private final name:Ljava/lang/String;

.field private final slug:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->slug:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FilterOption(name="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", slug="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.GenreWrapper (com.lagradost.quicknovel.providers.MTLWuxiaProvider$GenreWrapper)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GenreWrapper"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
        "",
        "genre",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;",
        "(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V",
        "getGenre",
        "()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;",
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
.field private final genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V
    .registers 2

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 209
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->copy(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getGenre()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;->genre:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GenreWrapper(genre="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.NovelDto (com.lagradost.quicknovel.providers.MTLWuxiaProvider$NovelDto)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelDto"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008 \n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0091\u0001\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n\u0012\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r\u0012\u0010\u0008\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u0012\u0010\u0008\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000f\u00a2\u0006\u0002\u0010\u0013J\u000b\u0010%\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0011\u0010&\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u00c6\u0003J\u0011\u0010\'\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000fH\u00c6\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010+\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010,\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010-\u001a\u0004\u0018\u00010\nH\u00c6\u0003\u00a2\u0006\u0002\u0010\"J\u0010\u0010.\u001a\u0004\u0018\u00010\nH\u00c6\u0003\u00a2\u0006\u0002\u0010\"J\u0010\u0010/\u001a\u0004\u0018\u00010\rH\u00c6\u0003\u00a2\u0006\u0002\u0010\u001aJ\u009e\u0001\u00100\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\n2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0010\u0008\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f2\u0010\u0008\u0002\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000fH\u00c6\u0001\u00a2\u0006\u0002\u00101J\u0013\u00102\u001a\u0002032\u0008\u00104\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u00105\u001a\u00020\nH\u00d6\u0001J\t\u00106\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0015R\u0019\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0015\u0010\u000c\u001a\u0004\u0018\u00010\r\u00a2\u0006\n\n\u0002\u0010\u001b\u001a\u0004\u0008\u0019\u0010\u001aR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0015R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0015R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0015R\u0019\u0010\u0011\u001a\n\u0012\u0004\u0012\u00020\u0012\u0018\u00010\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0015R\u0015\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\n\n\u0002\u0010#\u001a\u0004\u0008!\u0010\"R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\n\u00a2\u0006\n\n\u0002\u0010#\u001a\u0004\u0008$\u0010\"\u00a8\u00067"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
        "",
        "title",
        "",
        "slug",
        "author",
        "synopsis",
        "coverImage",
        "status",
        "totalChapters",
        "",
        "views",
        "rating",
        "",
        "genres",
        "",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
        "tags",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getCoverImage",
        "getGenres",
        "()Ljava/util/List;",
        "getRating",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getSlug",
        "getStatus",
        "getSynopsis",
        "getTags",
        "getTitle",
        "getTotalChapters",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getViews",
        "component1",
        "component10",
        "component11",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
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
.field private final author:Ljava/lang/String;

.field private final coverImage:Ljava/lang/String;

.field private final genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final rating:Ljava/lang/Double;

.field private final slug:Ljava/lang/String;

.field private final status:Ljava/lang/String;

.field private final synopsis:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Ljava/lang/String;

.field private final totalChapters:Ljava/lang/Integer;

.field private final views:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
            ">;)V"
        }
    .end annotation

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    .line 197
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    .line 198
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    .line 199
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    .line 200
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    .line 201
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    .line 202
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    .line 203
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    .line 204
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    .line 205
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    .line 206
    iput-object p11, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 29

    move/from16 v0, p12

    and-int/lit8 v1, v0, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_9

    move-object v6, v2

    goto :goto_b

    :cond_9
    move-object/from16 v6, p3

    :goto_b
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_11

    move-object v7, v2

    goto :goto_13

    :cond_11
    move-object/from16 v7, p4

    :goto_13
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_19

    move-object v8, v2

    goto :goto_1b

    :cond_19
    move-object/from16 v8, p5

    :goto_1b
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_21

    move-object v9, v2

    goto :goto_23

    :cond_21
    move-object/from16 v9, p6

    :goto_23
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_29

    move-object v10, v2

    goto :goto_2b

    :cond_29
    move-object/from16 v10, p7

    :goto_2b
    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_31

    move-object v11, v2

    goto :goto_33

    :cond_31
    move-object/from16 v11, p8

    :goto_33
    and-int/lit16 v1, v0, 0x100

    if-eqz v1, :cond_39

    move-object v12, v2

    goto :goto_3b

    :cond_39
    move-object/from16 v12, p9

    :goto_3b
    and-int/lit16 v1, v0, 0x200

    if-eqz v1, :cond_41

    move-object v13, v2

    goto :goto_43

    :cond_41
    move-object/from16 v13, p10

    :goto_43
    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_49

    move-object v14, v2

    goto :goto_4b

    :cond_49
    move-object/from16 v14, p11

    :goto_4b
    move-object v3, p0

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    .line 195
    invoke-direct/range {v3 .. v14}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;
    .registers 26

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    goto :goto_24

    :cond_22
    move-object/from16 v5, p4

    :goto_24
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2b

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    goto :goto_2d

    :cond_2b
    move-object/from16 v6, p5

    :goto_2d
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_34

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    goto :goto_36

    :cond_34
    move-object/from16 v7, p6

    :goto_36
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3d

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    goto :goto_3f

    :cond_3d
    move-object/from16 v8, p7

    :goto_3f
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_46

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    goto :goto_48

    :cond_46
    move-object/from16 v9, p8

    :goto_48
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_58

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    goto :goto_5a

    :cond_58
    move-object/from16 v11, p10

    :goto_5a
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_61

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    goto :goto_63

    :cond_61
    move-object/from16 v1, p11

    :goto_63
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component10()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final component11()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component8()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component9()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;"
        }
    .end annotation

    new-instance v12, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    move-object v0, v12

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Double;Ljava/util/List;Ljava/util/List;)V

    return-object v12
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7a

    return v2

    :cond_7a
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_85

    return v2

    :cond_85
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 198
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getCoverImage()Ljava/lang/String;
    .registers 2

    .line 200
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenres()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$GenreWrapper;",
            ">;"
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final getRating()Ljava/lang/Double;
    .registers 2

    .line 204
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 197
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()Ljava/lang/String;
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    return-object v0
.end method

.method public final getSynopsis()Ljava/lang/String;
    .registers 2

    .line 199
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
            ">;"
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 196
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getTotalChapters()Ljava/lang/Integer;
    .registers 2

    .line 202
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getViews()Ljava/lang/Integer;
    .registers 2

    .line 203
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    if-nez v2, :cond_6e

    move v2, v1

    goto :goto_72

    :cond_6e
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_72
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    if-nez v2, :cond_7b

    move v2, v1

    goto :goto_7f

    :cond_7b
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_7f
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    if-nez v2, :cond_87

    goto :goto_8b

    :cond_87
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_8b
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->author:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->synopsis:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->coverImage:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->status:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->totalChapters:Ljava/lang/Integer;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->views:Ljava/lang/Integer;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->rating:Ljava/lang/Double;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->genres:Ljava/util/List;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->tags:Ljava/util/List;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "NovelDto(title="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ", slug="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", synopsis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", totalChapters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", views="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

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

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.NovelListJson (com.lagradost.quicknovel.providers.MTLWuxiaProvider$NovelListJson)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NovelListJson"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B!\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0011\u0010\u000c\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\'\u0010\u000e\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0006H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
        "nextCursor",
        "",
        "(Ljava/util/List;Ljava/lang/String;)V",
        "getNextCursor",
        "()Ljava/lang/String;",
        "getNovels",
        "()Ljava/util/List;",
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
.field private final nextCursor:Ljava/lang/String;

.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    .line 192
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 190
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->copy(Ljava/util/List;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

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
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getNextCursor()Ljava/lang/String;
    .registers 2

    .line 192
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    return-object v0
.end method

.method public final getNovels()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;",
            ">;"
        }
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->novels:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelListJson;->nextCursor:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "NovelListJson(novels="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", nextCursor="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.TagWrapper (com.lagradost.quicknovel.providers.MTLWuxiaProvider$TagWrapper)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;
.super Ljava/lang/Object;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TagWrapper"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;",
        "",
        "tag",
        "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;",
        "(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V",
        "getTag",
        "()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;",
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
.field private final tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V
    .registers 2

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 210
    :cond_5
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->copy(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;-><init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getTag()Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;
    .registers 2

    .line 210
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$TagWrapper;->tag:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$FilterOption;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TagWrapper(tag="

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

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider"
    f = "MTLWuxiaProvider.kt"
    i = {
        0x0,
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
        0x62,
        0x7e,
        0x9b
    }
    m = "load"
    n = {
        "this",
        "url",
        "slug",
        "this",
        "url",
        "slug",
        "novel",
        "title",
        "author",
        "cover",
        "synopsis",
        "genres",
        "chapters",
        "isFirst"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$3)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MTLWuxiaProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider$load$3"
    f = "MTLWuxiaProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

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

.field final synthetic $releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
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
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$cover:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$author:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$synopsis:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$genres:Ljava/util/List;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$cover:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$author:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$synopsis:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$genres:Ljava/util/List;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 155
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->label:I

    if-nez v0, :cond_2a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 156
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$cover:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$genres:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 160
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$load$3;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 161
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 155
    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.C01131 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider"
    f = "MTLWuxiaProvider.kt"
    i = {
        0x0
    }
    l = {
        0xa5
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.C01141 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider"
    f = "MTLWuxiaProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x35
    }
    m = "loadMainPage"
    n = {
        "this",
        "sortBy",
        "trpcUrl",
        "page"
    }
    s = {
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider.C01151 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MTLWuxiaProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.MTLWuxiaProvider"
    f = "MTLWuxiaProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MTLWuxiaProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;->$novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 66
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$loadMainPage$list$1$1;->$novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getCoverImage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider$mapper$2 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "MTLWuxiaProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;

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

    .line 15
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 16
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 14
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.MTLWuxiaProvider$search$2$1 (com.lagradost.quicknovel.providers.MTLWuxiaProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MTLWuxiaProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 87
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$search$2$1;->$novel:Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/MTLWuxiaProvider$NovelDto;->getCoverImage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
