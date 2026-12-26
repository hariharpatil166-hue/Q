###### Class com.lagradost.quicknovel.providers.FictionZoneProvider (com.lagradost.quicknovel.providers.FictionZoneProvider)
.class public final Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;,
        Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFictionZoneProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FictionZoneProvider.kt\ncom/lagradost/quicknovel/providers/FictionZoneProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,332:1\n1855#2,2:333\n1603#2,9:336\n1855#2:345\n1856#2:347\n1612#2:348\n1603#2,9:349\n1855#2:358\n1856#2:360\n1612#2:361\n1603#2,9:362\n1855#2:371\n1856#2:373\n1612#2:374\n1603#2,9:375\n1855#2:384\n1856#2:386\n1612#2:387\n1603#2,9:388\n1855#2,2:397\n1612#2:399\n766#2:400\n857#2,2:401\n1#3:335\n1#3:346\n1#3:359\n1#3:372\n1#3:385\n*S KotlinDebug\n*F\n+ 1 FictionZoneProvider.kt\ncom/lagradost/quicknovel/providers/FictionZoneProvider\n*L\n124#1:333,2\n186#1:336,9\n186#1:345\n186#1:347\n186#1:348\n200#1:349,9\n200#1:358\n200#1:360\n200#1:361\n250#1:362,9\n250#1:371\n250#1:373\n250#1:374\n274#1:375,9\n274#1:384\n274#1:386\n274#1:387\n274#1:388,9\n274#1:397,2\n274#1:399\n314#1:400\n314#1:401,2\n186#1:346\n200#1:359\n250#1:372\n274#1:385\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001:\u000e6789:;<=>?@ABCB\u0005\u00a2\u0006\u0002\u0010\u0002J,\u0010\u001d\u001a\u00020\u000c2\u0006\u0010\u001e\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\u001f\u001a\u00020\u000c2\n\u0008\u0002\u0010 \u001a\u0004\u0018\u00010!H\u0082@\u00a2\u0006\u0002\u0010\"J\u0012\u0010#\u001a\u0004\u0018\u00010\u000c2\u0006\u0010$\u001a\u00020%H\u0002J\u0010\u0010&\u001a\u00020\u000c2\u0006\u0010$\u001a\u00020%H\u0002J\u0018\u0010\'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010*J\u0018\u0010+\u001a\u0004\u0018\u00010\u000c2\u0006\u0010)\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010*J4\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\u00082\u0008\u0010/\u001a\u0004\u0018\u00010\u000c2\u0008\u00100\u001a\u0004\u0018\u00010\u000c2\u0008\u00101\u001a\u0004\u0018\u00010\u000cH\u0096@\u00a2\u0006\u0002\u00102J\u001c\u00103\u001a\u0008\u0012\u0004\u0012\u0002040\u00192\u0006\u00105\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010*R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR#\u0010\u000f\u001a\n \u0011*\u0004\u0018\u00010\u00100\u00108BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0014\u0010\u0015\u001a\u0004\u0008\u0012\u0010\u0013R\u0014\u0010\u0016\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u000eR&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u001a0\u0019X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\u00a8\u0006D"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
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
        "apiRequest",
        "pathWithQuery",
        "method",
        "bodyJson",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getCoverUrl",
        "novel",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
        "getNovelUrl",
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
        "FZBrowseData",
        "FZBrowseResponse",
        "FZChapter",
        "FZChapterContent",
        "FZChapterContentResponse",
        "FZChapterListData",
        "FZChapterListResponse",
        "FZContributor",
        "FZNameItem",
        "FZNovel",
        "FZNovelDetails",
        "FZNovelDetailsResponse",
        "FZPagination",
        "PartyRequestBody",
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

    .line 13
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 14
    const-string v0, "Fiction Zone"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->name:Ljava/lang/String;

    .line 15
    const-string v0, "https://fictionzone.net"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->hasMainPage:Z

    .line 17
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_fictionzone:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->iconId:I

    const/4 v1, 0x2

    .line 20
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Popular"

    const-string v3, "popular"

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

    .line 19
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->orderBys:Ljava/util/List;

    .line 24
    sget-object v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->mapper$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$apiRequest(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5

    .line 13
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCoverUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;
    .registers 2

    .line 13
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getCoverUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final apiRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p4

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;

    if-eqz v2, :cond_1a

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_1a

    iget v1, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    move-object/from16 v3, p0

    goto :goto_21

    :cond_1a
    new-instance v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v12

    .line 115
    iget v4, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    const/4 v7, 0x1

    if-eqz v4, :cond_3b

    if-ne v4, v7, :cond_33

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_140

    :cond_33
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/16 v1, 0x3f

    const/4 v4, 0x0

    const/4 v6, 0x2

    .line 120
    invoke-static {v0, v1, v4, v6, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 121
    const-string v5, ""

    invoke-static {v0, v1, v5}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v1, Ljava/util/Map;

    .line 123
    move-object v15, v0

    check-cast v15, Ljava/lang/CharSequence;

    invoke-interface {v15}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v8, 0x0

    if-lez v0, :cond_a3

    .line 124
    new-array v0, v7, [C

    const/16 v9, 0x26

    aput-char v9, v0, v8

    const/16 v19, 0x6

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 333
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_77
    :goto_77
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 125
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-lez v10, :cond_77

    const/16 v10, 0x3d

    .line 126
    invoke-static {v9, v10, v4, v6, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 127
    invoke-static {v9, v10, v5}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "UTF-8"

    invoke-static {v9, v10}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 128
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_77

    .line 134
    :cond_a3
    new-array v0, v6, [Ljava/util/List;

    new-array v5, v6, [Ljava/lang/String;

    const-string v9, "content-type"

    aput-object v9, v5, v8

    const-string v9, "application/json"

    aput-object v9, v5, v7

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    aput-object v5, v0, v8

    .line 135
    new-array v5, v6, [Ljava/lang/String;

    const-string v10, "x-request-time"

    aput-object v10, v5, v8

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "toString(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object v10, v5, v7

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    aput-object v5, v0, v7

    .line 133
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    .line 138
    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;

    .line 140
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_df

    move-object v15, v1

    goto :goto_e0

    :cond_df
    move-object v15, v4

    :goto_e0
    move-object v13, v0

    move-object/from16 v17, p2

    move-object/from16 v18, p3

    .line 138
    invoke-direct/range {v13 .. v18}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V

    .line 146
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 147
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/api/__api_party/fictionzone"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 149
    new-array v1, v6, [Lkotlin/Pair;

    const-string v6, "Content-Type"

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v1, v8

    .line 150
    const-string v6, "Accept"

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    aput-object v6, v1, v7

    .line 148
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    .line 146
    iput v7, v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xff7c

    const/16 v24, 0x0

    move-object v1, v12

    move-object v12, v0

    move-object/from16 v22, v2

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_13f

    return-object v1

    :cond_13f
    move-object v1, v0

    .line 115
    :goto_140
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 153
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_6

    .line 117
    const-string p2, "GET"

    :cond_6
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_b

    const/4 p3, 0x0

    .line 115
    :cond_b
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final getCoverUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;
    .registers 6

    .line 157
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getImage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_13

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    if-nez v0, :cond_44

    .line 158
    :cond_16
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getCoverImage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_28

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    if-nez v0, :cond_44

    .line 159
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getCoverImageUrl()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_40

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3d

    goto :goto_3e

    :cond_3d
    move-object p1, v1

    :goto_3e
    move-object v0, p1

    goto :goto_41

    :cond_40
    move-object v0, v1

    :goto_41
    if-nez v0, :cond_44

    return-object v1

    :cond_44
    const/4 p1, 0x0

    const/4 v2, 0x2

    .line 161
    const-string v3, "http"

    invoke-static {v0, v3, p1, v2, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    goto :goto_64

    :cond_4f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "https://cdn.fictionzone.net/insecure/rs:fill:165:250/"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".webp"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_64
    return-object v0
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final getNovelUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;
    .registers 5

    .line 165
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getSlug()Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getSourceKey()Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getSourceId()Ljava/lang/String;

    move-result-object p1

    .line 169
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_34

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_34

    :cond_18
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/novel/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_89

    .line 170
    :cond_34
    :goto_34
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_72

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_40

    goto :goto_72

    :cond_40
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_72

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4c

    goto :goto_72

    :cond_4c
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/omniportal/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_89

    .line 171
    :cond_72
    :goto_72
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/novel/unknown"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_89
    return-object p1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 17
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->name:Ljava/lang/String;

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 35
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

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;

    if-eqz v1, :cond_1a

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_1a

    iget v0, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;

    invoke-direct {v1, v7, v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    move-object v15, v1

    iget-object v0, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v14

    .line 208
    iget v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const-string v9, "&source_key="

    const/4 v13, 0x4

    const/4 v10, 0x3

    const-string v11, "/novel/"

    const-string v16, ""

    const-string v6, "/omniportal/"

    const-string v5, "/"

    const/4 v3, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_b9

    if-eq v1, v2, :cond_a3

    if-eq v1, v3, :cond_6f

    if-eq v1, v10, :cond_4d

    if-ne v1, v13, :cond_45

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5b8

    :cond_45
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    iget-boolean v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    iget-object v8, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v10, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    iget-object v13, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v0

    move-object/from16 v30, v5

    move-object/from16 v29, v6

    move-object v6, v11

    move-object v0, v14

    goto/16 :goto_2e4

    :cond_6f
    iget v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->I$0:I

    iget-boolean v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    iget-object v8, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v10, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v13, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v3, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v4, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    iget-object v12, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    move/from16 p1, v1

    iget-object v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v18, v11

    move-object v11, v15

    const/4 v7, 0x2

    move-object v15, v10

    move-object v10, v6

    move-object v6, v12

    move-object v12, v5

    move-object v5, v4

    move-object v4, v3

    move v3, v2

    move/from16 v2, p1

    goto/16 :goto_231

    :cond_a3
    iget-boolean v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    iget-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v28, v5

    move-object v10, v6

    move-object/from16 v18, v11

    const/4 v11, 0x2

    const/4 v13, 0x1

    goto/16 :goto_162

    :cond_b9
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 209
    move-object v0, v8

    check-cast v0, Ljava/lang/CharSequence;

    move-object v1, v6

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_113

    .line 211
    invoke-static {v8, v6, v4, v3, v4}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v0

    check-cast v22, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/String;

    aput-object v5, v1, v2

    const/16 v26, 0x6

    const/16 v27, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v23, v1

    invoke-static/range {v22 .. v27}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 212
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "/omniportal/novels/details?source_id="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&translate=en"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/16 v13, 0x2f

    goto :goto_134

    :cond_113
    move-object v0, v4

    .line 214
    invoke-static {v8, v11, v0, v3, v0}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v0, 0x1

    new-array v2, v0, [C

    const/4 v4, 0x0

    const/16 v13, 0x2f

    aput-char v13, v2, v4

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    .line 215
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "/platform/novel-details?slug="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 218
    :goto_134
    iput-object v7, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v8, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    iput-boolean v12, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    const/4 v2, 0x1

    iput v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x6

    const/16 v22, 0x0

    move-object/from16 v0, p0

    move v13, v2

    move-object/from16 v2, v18

    move-object/from16 v18, v11

    move v11, v3

    move-object/from16 v3, v19

    move v10, v4

    move-object v4, v15

    move-object/from16 v28, v5

    move/from16 v5, v20

    move-object v10, v6

    move-object/from16 v6, v22

    invoke-static/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v14, :cond_15f

    return-object v14

    :cond_15f
    move-object v3, v7

    move-object v2, v8

    move v1, v12

    .line 208
    :goto_162
    check-cast v0, Ljava/lang/String;

    .line 219
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    const-string v4, "data"

    invoke-virtual {v0, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-nez v0, :cond_176

    const/4 v4, 0x0

    return-object v4

    .line 220
    :cond_176
    const-string v4, "novel"

    invoke-virtual {v0, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_182

    invoke-virtual {v0, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 221
    :cond_182
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    check-cast v0, Lcom/fasterxml/jackson/core/TreeNode;

    const-class v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    invoke-virtual {v4, v0, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->treeToValue(Lcom/fasterxml/jackson/core/TreeNode;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    if-nez v0, :cond_194

    const/4 v4, 0x0

    return-object v4

    .line 223
    :cond_194
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 224
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getId()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_1a6

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1a7

    :cond_1a6
    const/4 v5, 0x0

    :goto_1a7
    if-nez v5, :cond_1ab

    move-object/from16 v5, v16

    :cond_1ab
    if-eqz v1, :cond_2a6

    const/4 v6, 0x0

    .line 227
    invoke-static {v2, v10, v6, v11, v6}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v21, v8

    check-cast v21, Ljava/lang/CharSequence;

    new-array v8, v13, [Ljava/lang/String;

    move-object/from16 v12, v28

    const/16 v19, 0x0

    aput-object v12, v8, v19

    const/16 v25, 0x6

    const/16 v26, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v22, v8

    invoke-static/range {v21 .. v26}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const/4 v6, 0x0

    .line 228
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/String;

    .line 229
    invoke-interface {v8, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    move-object v6, v2

    move v2, v13

    move-object v11, v15

    move-object/from16 v15, v19

    move-object v13, v5

    move-object v5, v0

    move v0, v2

    move-object/from16 v31, v3

    move v3, v1

    move-object/from16 v1, v31

    :goto_1e6
    if-gt v2, v0, :cond_295

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "/omniportal/novels/chapters?source_id="

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "&translate=en&engine=google-trans&page="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v23

    .line 234
    iput-object v1, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v6, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v5, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v13, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v15, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v8, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$6:Ljava/lang/Object;

    iput-boolean v3, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    iput v2, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->I$0:I

    const/4 v7, 0x2

    iput v7, v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x6

    const/16 v28, 0x0

    move-object/from16 v22, v1

    move-object/from16 v26, v11

    invoke-static/range {v22 .. v28}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v14, :cond_231

    return-object v14

    .line 208
    :cond_231
    :goto_231
    check-cast v0, Ljava/lang/String;

    .line 235
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v7

    move-object/from16 p1, v1

    const-class v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    invoke-virtual {v7, v0, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    .line 236
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    move-result-object v0

    if-nez v0, :cond_248

    goto :goto_284

    .line 237
    :cond_248
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->getChapters()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_252

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    :cond_252
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v4, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 238
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->getPagination()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    move-result-object v1

    if-eqz v1, :cond_268

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->getTotalPages()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_268

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_269

    :cond_268
    const/4 v1, 0x1

    .line 239
    :goto_269
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->getChapters()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_284

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_278

    goto :goto_284

    :cond_278
    if-lt v2, v1, :cond_27b

    goto :goto_284

    :cond_27b
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v7, p0

    move v0, v1

    move-object/from16 v1, p1

    goto/16 :goto_1e6

    :cond_284
    :goto_284
    move-object/from16 v20, v5

    move-object v9, v6

    move-object/from16 v29, v10

    move-object v15, v11

    move-object/from16 v30, v12

    move-object v0, v14

    move-object/from16 v6, v18

    const/4 v1, 0x2

    const/4 v2, 0x0

    move-object/from16 v18, p1

    goto/16 :goto_313

    :cond_295
    move-object/from16 v20, v5

    move-object v9, v6

    move-object/from16 v29, v10

    move-object v15, v11

    move-object/from16 v30, v12

    move-object v0, v14

    move-object/from16 v6, v18

    const/4 v2, 0x0

    move-object/from16 v18, v1

    const/4 v1, 0x2

    goto/16 :goto_313

    :cond_2a6
    move-object/from16 v12, v28

    .line 243
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "/platform/chapter-lists?novel_id="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 244
    iput-object v3, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v0, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v5, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$4:Ljava/lang/Object;

    iput-boolean v1, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->Z$0:Z

    const/4 v6, 0x3

    iput v6, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x6

    const/4 v7, 0x0

    move-object v8, v3

    move-object/from16 v29, v10

    move-object v10, v6

    move-object/from16 v6, v18

    move-object/from16 v30, v12

    move-object v12, v15

    move-object/from16 p1, v0

    move-object v0, v14

    move-object v14, v7

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_2de

    return-object v0

    :cond_2de
    move-object/from16 v10, p1

    move-object v13, v2

    move-object v2, v3

    move-object v9, v4

    move-object v8, v5

    .line 208
    :goto_2e4
    check-cast v7, Ljava/lang/String;

    .line 245
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    invoke-virtual {v3, v7, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    .line 246
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    move-result-object v3

    if-eqz v3, :cond_2fd

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->getChapters()Ljava/util/List;

    move-result-object v12

    goto :goto_2fe

    :cond_2fd
    const/4 v12, 0x0

    :goto_2fe
    if-nez v12, :cond_304

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v12

    :cond_304
    check-cast v12, Ljava/util/Collection;

    invoke-interface {v9, v12}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move v3, v1

    move-object/from16 v18, v2

    move-object v4, v9

    move-object/from16 v20, v10

    move-object v9, v13

    const/4 v1, 0x2

    const/4 v2, 0x0

    move-object v13, v8

    .line 249
    :goto_313
    invoke-static {v9, v6, v2, v1, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x2f

    invoke-static {v5, v7, v2, v1, v2}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x1

    new-array v10, v8, [C

    const/4 v11, 0x0

    aput-char v7, v10, v11

    invoke-static {v5, v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v5

    .line 250
    check-cast v4, Ljava/lang/Iterable;

    .line 362
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 371
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_334
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_420

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 370
    check-cast v10, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    .line 251
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->getTitle()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_405

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_354

    goto/16 :goto_405

    .line 252
    :cond_354
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->getChapterId()Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_405

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_362

    goto/16 :goto_405

    :cond_362
    if-eqz v3, :cond_3b8

    move-object/from16 v14, v29

    .line 254
    invoke-static {v9, v14, v2, v1, v2}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v23, v17

    check-cast v23, Ljava/lang/CharSequence;

    new-array v1, v8, [Ljava/lang/String;

    move-object/from16 v2, v30

    aput-object v2, v1, v11

    const/16 v27, 0x6

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v24, v1

    invoke-static/range {v23 .. v28}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move/from16 p1, v3

    .line 255
    invoke-virtual/range {v18 .. v18}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    move-object/from16 p2, v4

    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3eb

    :cond_3b8
    move/from16 p1, v3

    move-object/from16 p2, v4

    move-object/from16 v14, v29

    move-object/from16 v2, v30

    .line 257
    invoke-virtual/range {v18 .. v18}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "?novel_id="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3eb
    move-object/from16 v23, v1

    .line 259
    move-object/from16 v21, v18

    check-cast v21, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;

    invoke-direct {v1, v10}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;)V

    move-object/from16 v25, v1

    check-cast v25, Lkotlin/jvm/functions/Function1;

    const/16 v26, 0x4

    const/16 v27, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v27}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v12

    goto :goto_40e

    :cond_405
    :goto_405
    move/from16 p1, v3

    move-object/from16 p2, v4

    move-object/from16 v14, v29

    move-object/from16 v2, v30

    const/4 v12, 0x0

    :goto_40e
    if-eqz v12, :cond_413

    .line 370
    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_413
    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v30, v2

    move-object/from16 v29, v14

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v11, 0x0

    goto/16 :goto_334

    .line 374
    :cond_420
    move-object v10, v7

    check-cast v10, Ljava/util/List;

    .line 264
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_42b

    const-string v1, "Untitled"

    .line 265
    :cond_42b
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getImage()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_43f

    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v8

    if-eqz v2, :cond_43c

    goto :goto_43d

    :cond_43c
    const/4 v12, 0x0

    :goto_43d
    if-nez v12, :cond_456

    .line 266
    :cond_43f
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getCoverImage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_451

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/2addr v3, v8

    if-eqz v3, :cond_451

    move-object v12, v2

    goto :goto_452

    :cond_451
    const/4 v12, 0x0

    :goto_452
    if-nez v12, :cond_456

    move-object/from16 v12, v16

    .line 268
    :cond_456
    const-string v2, "http"

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v12, v2, v3, v4, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_464

    move-object/from16 v19, v12

    goto :goto_488

    :cond_464
    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v8

    if-eqz v2, :cond_486

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://cdn.fictionzone.net/insecure/rs:fill:165:250/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".webp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v19, v2

    goto :goto_488

    :cond_486
    move-object/from16 v19, v16

    .line 270
    :goto_488
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getAuthor()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_49c

    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/2addr v2, v8

    if-eqz v2, :cond_499

    goto :goto_49a

    :cond_499
    const/4 v12, 0x0

    :goto_49a
    if-nez v12, :cond_4cc

    .line 271
    :cond_49c
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getContributors()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4c6

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4a8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4bc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v3, v12

    check-cast v3, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4a8

    goto :goto_4bd

    :cond_4bc
    const/4 v12, 0x0

    :goto_4bd
    check-cast v12, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    if-eqz v12, :cond_4c6

    invoke-virtual {v12}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->getDisplayName()Ljava/lang/String;

    move-result-object v12

    goto :goto_4c7

    :cond_4c6
    const/4 v12, 0x0

    :goto_4c7
    if-nez v12, :cond_4cc

    move-object/from16 v21, v16

    goto :goto_4ce

    :cond_4cc
    move-object/from16 v21, v12

    .line 274
    :goto_4ce
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getGenres()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_4d8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_4d8
    check-cast v2, Ljava/lang/Iterable;

    .line 375
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 384
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4e5
    :goto_4e5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4fb

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 383
    check-cast v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    .line 274
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4e5

    .line 383
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4e5

    .line 387
    :cond_4fb
    check-cast v3, Ljava/util/List;

    .line 375
    check-cast v3, Ljava/util/Collection;

    .line 274
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getTags()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_509

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_509
    check-cast v2, Ljava/lang/Iterable;

    .line 388
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 397
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_516
    :goto_516
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_52c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 396
    check-cast v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    .line 274
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_516

    .line 396
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_516

    .line 399
    :cond_52c
    check-cast v4, Ljava/util/List;

    .line 388
    check-cast v4, Ljava/lang/Iterable;

    .line 274
    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v22

    .line 276
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getStatus()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_53f

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_540

    :cond_53f
    const/4 v12, 0x0

    :goto_540
    if-eqz v12, :cond_585

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, -0x539f09b5

    if-eq v2, v3, :cond_577

    const v3, -0x4e97b885

    if-eq v2, v3, :cond_56b

    const/16 v3, 0x31

    if-eq v2, v3, :cond_562

    const/16 v3, 0x32

    if-eq v2, v3, :cond_559

    goto :goto_585

    :cond_559
    const-string v2, "2"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_580

    goto :goto_585

    :cond_562
    const-string v2, "1"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_574

    goto :goto_585

    :cond_56b
    const-string v2, "ongoing"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_574

    goto :goto_585

    .line 277
    :cond_574
    sget-object v12, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_582

    .line 276
    :cond_577
    const-string v2, "completed"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_580

    goto :goto_585

    .line 278
    :cond_580
    sget-object v12, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    :goto_582
    move-object/from16 v23, v12

    goto :goto_587

    :cond_585
    :goto_585
    const/16 v23, 0x0

    .line 282
    :goto_587
    move-object/from16 v7, v18

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;

    const/16 v24, 0x0

    move-object/from16 v17, v2

    invoke-direct/range {v17 .. v24}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v12, v2

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v2, 0x0

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v15, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/4 v11, 0x0

    const/16 v14, 0x8

    const/4 v2, 0x0

    move-object v8, v1

    move-object v13, v15

    move-object v15, v2

    invoke-static/range {v7 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5b7

    return-object v0

    :cond_5b7
    move-object v0, v1

    :goto_5b8
    return-object v0
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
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

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;

    if-eqz v1, :cond_1a

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_1a

    iget v0, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;

    invoke-direct {v1, v7, v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    move-object v9, v1

    iget-object v0, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 291
    iget v1, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    const-string v10, ""

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x2

    const/4 v14, 0x0

    if-eqz v1, :cond_52

    if-eq v1, v11, :cond_45

    if-ne v1, v13, :cond_3d

    :try_start_34
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_37} :catch_3a

    move-object v2, v14

    goto/16 :goto_1ea

    :catch_3a
    move-object v2, v14

    goto/16 :goto_207

    :cond_3d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_45
    iget-object v1, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    :try_start_4d
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_1bc

    goto/16 :goto_119

    :cond_52
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 293
    move-object v0, v8

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "/omniportal/"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v12, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    const-string v3, "&chapter_id="

    const/16 v4, 0x2f

    if-eqz v2, :cond_c0

    .line 294
    invoke-static {v8, v1, v14, v13, v14}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v11, [C

    aput-char v4, v1, v12

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/CharSequence;

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "/"

    aput-object v1, v0, v12

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 295
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/omniportal/chapters/content?source_id="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "&source_key="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "&translate=en&engine=google-trans"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_be
    move-object v1, v0

    goto :goto_101

    .line 297
    :cond_c0
    const-string v1, "/novel/"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v12, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_100

    .line 298
    const-string v0, "novel_id="

    invoke-static {v8, v0, v10}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x26

    invoke-static {v0, v1, v14, v13, v14}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3f

    .line 299
    invoke-static {v8, v1, v14, v13, v14}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v11, [C

    aput-char v4, v2, v12

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4, v14, v13, v14}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 300
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "/platform/chapter-content?novel_id="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_be

    :cond_100
    move-object v1, v14

    :goto_101
    if-eqz v1, :cond_1bb

    .line 307
    :try_start_103
    iput-object v7, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v8, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput v11, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object v4, v9

    invoke-static/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_114
    .catch Ljava/lang/Exception; {:try_start_103 .. :try_end_114} :catch_1bb

    if-ne v0, v15, :cond_117

    return-object v15

    :cond_117
    move-object v2, v7

    move-object v1, v8

    .line 291
    :goto_119
    :try_start_119
    check-cast v0, Ljava/lang/String;

    .line 308
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    invoke-virtual {v2, v0, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    .line 309
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    move-result-object v0

    if-eqz v0, :cond_132

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->getContent()Ljava/lang/String;

    move-result-object v0

    goto :goto_133

    :cond_132
    move-object v0, v14

    .line 310
    :goto_133
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_1bc

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_140

    goto/16 :goto_1bc

    .line 311
    :cond_140
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "<p>"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v12, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1ba

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "<br>"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3, v12, v13, v14}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15b

    goto :goto_1ba

    .line 314
    :cond_15b
    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/CharSequence;

    new-array v0, v11, [Ljava/lang/String;

    const-string v2, "\n"

    aput-object v2, v0, v12

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 400
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 401
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_180
    :goto_180
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_19a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    .line 314
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/2addr v4, v11

    if-eqz v4, :cond_180

    .line 401
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_180

    .line 402
    :cond_19a
    check-cast v2, Ljava/util/List;

    .line 400
    move-object/from16 v16, v2

    check-cast v16, Ljava/lang/Iterable;

    .line 314
    move-object/from16 v17, v10

    check-cast v17, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;

    move-object/from16 v22, v0

    check-cast v22, Lkotlin/jvm/functions/Function1;

    const/16 v23, 0x1e

    const/16 v24, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v16 .. v24}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1ba
    .catch Ljava/lang/Exception; {:try_start_119 .. :try_end_1ba} :catch_1bc

    :cond_1ba
    :goto_1ba
    return-object v0

    :catch_1bb
    :cond_1bb
    move-object v1, v8

    .line 323
    :catch_1bc
    :cond_1bc
    :goto_1bc
    :try_start_1bc
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v8

    iput-object v14, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v14, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput v13, v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I
    :try_end_1c8
    .catch Ljava/lang/Exception; {:try_start_1bc .. :try_end_1c8} :catch_3a

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v0, 0x0

    move-object v2, v14

    move v14, v0

    move-object v3, v15

    move v15, v0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0xffe

    const/16 v24, 0x0

    move-object v0, v9

    move-object v9, v1

    move-object/from16 v22, v0

    :try_start_1e3
    invoke-static/range {v8 .. v24}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1ea

    return-object v3

    :cond_1ea
    :goto_1ea
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 324
    const-string v1, ".chapter-text, .chapter-article .chapter-text"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-nez v0, :cond_1f9

    return-object v2

    .line 325
    :cond_1f9
    const-string v1, ".ad-slot, .advertisement, script, style"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 326
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v14
    :try_end_206
    .catch Ljava/lang/Exception; {:try_start_1e3 .. :try_end_206} :catch_207

    goto :goto_208

    :catch_207
    :goto_207
    move-object v14, v2

    :goto_208
    return-object v14
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 14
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

    instance-of p2, p5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;

    if-eqz p2, :cond_14

    move-object p2, p5

    check-cast p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;

    iget p4, p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    and-int/2addr p4, v0

    if-eqz p4, :cond_14

    iget p4, p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    sub-int/2addr p4, v0

    iput p4, p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    goto :goto_19

    :cond_14
    new-instance p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;

    invoke-direct {p2, p0, p5}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    move-object v4, p2

    iget-object p2, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p4

    .line 175
    iget p5, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    const/4 v0, 0x1

    if-eqz p5, :cond_3b

    if-ne p5, v0, :cond_33

    iget-object p1, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p3, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast p3, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_7e

    :cond_33
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 181
    const-string p2, "latest"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    const-string p2, "created_at"

    goto :goto_4b

    :cond_49
    const-string p2, "bookmark_count"

    .line 182
    :goto_4b
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "/platform/browse?page="

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "&page_size=20&sort_by="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&sort_order=desc&include_genres=true"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 183
    iput-object p0, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object p1, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v0, v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p4, :cond_7d

    return-object p4

    :cond_7d
    move-object p3, p0

    .line 175
    :goto_7e
    check-cast p2, Ljava/lang/String;

    .line 184
    invoke-direct {p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object p4

    const-class p5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    invoke-virtual {p4, p2, p5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    .line 185
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    move-result-object p2

    const/4 p4, 0x0

    if-eqz p2, :cond_98

    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->getNovels()Ljava/util/List;

    move-result-object p2

    goto :goto_99

    :cond_98
    move-object p2, p4

    :goto_99
    if-nez p2, :cond_9f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    .line 186
    :cond_9f
    check-cast p2, Ljava/lang/Iterable;

    .line 336
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5}, Ljava/util/ArrayList;-><init>()V

    check-cast p5, Ljava/util/Collection;

    .line 345
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_ac
    :goto_ac
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_dc

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 344
    check-cast v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    .line 187
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_c0

    move-object v0, p4

    goto :goto_d6

    .line 188
    :cond_c0
    move-object v1, p3

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    invoke-direct {p3, v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getNovelUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;

    invoke-direct {v4, p3, v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)V

    move-object v5, v4

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v7}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v0

    :goto_d6
    if-eqz v0, :cond_ac

    .line 344
    invoke-interface {p5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ac

    .line 348
    :cond_dc
    check-cast p5, Ljava/util/List;

    .line 192
    new-instance p2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-virtual {p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 13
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

    instance-of v0, p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;

    iget v1, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;

    invoke-direct {v0, p0, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    move-object v5, v0

    iget-object p2, v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 195
    iget v1, v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    const/4 v8, 0x1

    if-eqz v1, :cond_37

    if-ne v1, v8, :cond_2f

    iget-object p1, v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_66

    :cond_2f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_37
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 196
    const-string p2, "UTF-8"

    invoke-static {p1, p2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "/platform/browse?search="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "&page=1&page_size=20&search_in_synopsis=true&sort_by=bookmark_count&sort_order=desc&include_genres=true"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 197
    iput-object p0, v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->L$0:Ljava/lang/Object;

    iput v8, v5, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_65

    return-object v0

    :cond_65
    move-object p1, p0

    .line 195
    :goto_66
    check-cast p2, Ljava/lang/String;

    .line 198
    invoke-direct {p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    const-class v1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    invoke-virtual {v0, p2, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    .line 199
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8f

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->getResults()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8f

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v8

    if-eqz v2, :cond_8c

    goto :goto_8d

    :cond_8c
    move-object v0, v1

    :goto_8d
    if-nez v0, :cond_a2

    :cond_8f
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    move-result-object p2

    if-eqz p2, :cond_9b

    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->getNovels()Ljava/util/List;

    move-result-object p2

    move-object v0, p2

    goto :goto_9c

    :cond_9b
    move-object v0, v1

    :goto_9c
    if-nez v0, :cond_a2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 200
    :cond_a2
    check-cast v0, Ljava/lang/Iterable;

    .line 349
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 358
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_af
    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_df

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 357
    check-cast v2, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    .line 201
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->getTitle()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_c3

    move-object v2, v1

    goto :goto_d9

    .line 202
    :cond_c3
    move-object v3, p1

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    invoke-direct {p1, v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->getNovelUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;

    invoke-direct {v6, p1, v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)V

    move-object v7, v6

    check-cast v7, Lkotlin/jvm/functions/Function1;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v9}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v2

    :goto_d9
    if-eqz v2, :cond_af

    .line 357
    invoke-interface {p2, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_af

    .line 361
    :cond_df
    check-cast p2, Ljava/util/List;

    return-object p2
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZBrowseData (com.lagradost.quicknovel.providers.FictionZoneProvider$FZBrowseData)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZBrowseData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u000e\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0011\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0011\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003J9\u0010\u0011\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\u0010\u0008\u0002\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0019\u0010\u0005\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;",
        "",
        "novels",
        "",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
        "results",
        "pagination",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V",
        "getNovels",
        "()Ljava/util/List;",
        "getPagination",
        "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "getResults",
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
.field private final novels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation
.end field

.field private final pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

.field private final results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
            ")V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    .line 55
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    .line 56
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->copy(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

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
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
            ")",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;-><init>(Ljava/util/List;Ljava/util/List;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getNovels()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    return-object v0
.end method

.method public final getPagination()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-object v0
.end method

.method public final getResults()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    if-nez v2, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hashCode()I

    move-result v1

    :goto_23
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->novels:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->results:Ljava/util/List;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "FZBrowseData(novels="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", results="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pagination="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZBrowseResponse (com.lagradost.quicknovel.providers.FictionZoneProvider$FZBrowseResponse)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZBrowseResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;",
        "(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;",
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
.field private final data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->copy(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZBrowseData;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZBrowseResponse(data="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZChapter (com.lagradost.quicknovel.providers.FictionZoneProvider$FZChapter)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZChapter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B3\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0001\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0008J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J>\u0010\u0015\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00012\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0016J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000f\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
        "",
        "title",
        "",
        "chapterId",
        "chapterNumber",
        "",
        "publishedDate",
        "(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)V",
        "getChapterId",
        "()Ljava/lang/Object;",
        "getChapterNumber",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getPublishedDate",
        "()Ljava/lang/String;",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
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
.field private final chapterId:Ljava/lang/Object;

.field private final chapterNumber:Ljava/lang/Double;

.field private final publishedDate:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)V
    .registers 5
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_id"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Double;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_number"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "published_date"
        .end annotation
    .end param

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    .line 90
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    .line 91
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    .line 92
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->copy(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    return-object v0
.end method

.method public final component3()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;
    .registers 6
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_id"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Double;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "chapter_number"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "published_date"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;-><init>(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Double;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getChapterId()Ljava/lang/Object;
    .registers 2

    .line 90
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    return-object v0
.end method

.method public final getChapterNumber()Ljava/lang/Double;
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    return-object v0
.end method

.method public final getPublishedDate()Ljava/lang/String;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterId:Ljava/lang/Object;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->chapterNumber:Ljava/lang/Double;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->publishedDate:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "FZChapter(title="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", chapterId="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", chapterNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", publishedDate="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZChapterContent (com.lagradost.quicknovel.providers.FictionZoneProvider$FZChapterContent)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZChapterContent"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;",
        "",
        "content",
        "",
        "(Ljava/lang/String;)V",
        "getContent",
        "()Ljava/lang/String;",
        "component1",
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


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getContent()Ljava/lang/String;
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->content:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZChapterContent(content="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZChapterContentResponse (com.lagradost.quicknovel.providers.FictionZoneProvider$FZChapterContentResponse)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZChapterContentResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J&\u0010\u000e\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u000fJ\u0013\u0010\u0010\u001a\u00020\u00032\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0012\u001a\u00020\u0013H\u00d6\u0001J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u000b\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;",
        "",
        "success",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;",
        "(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;",
        "getSuccess",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "component1",
        "component2",
        "copy",
        "(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;",
        "equals",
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
.field private final data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

.field private final success:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)V
    .registers 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    .line 112
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->copy(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component2()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    return-object v0
.end method

.method public final copy(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;
    .registers 4

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    invoke-direct {v0, p1, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;-><init>(Ljava/lang/Boolean;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;
    .registers 2

    .line 112
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    return-object v0
.end method

.method public final getSuccess()Ljava/lang/Boolean;
    .registers 2

    .line 111
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    if-nez v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;->hashCode()I

    move-result v1

    :goto_16
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->success:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContentResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterContent;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FZChapterContentResponse(success="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", data="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZChapterListData (com.lagradost.quicknovel.providers.FictionZoneProvider$FZChapterListData)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZChapterListData"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B7\u0012\u000e\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0001\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0002\u0010\nJ\u0011\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\tH\u00c6\u0003J?\u0010\u0016\u001a\u00020\u00002\u0010\u0008\u0002\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0003\u0010\u0007\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\tH\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0006H\u00d6\u0001R\u0019\u0010\u0002\u001a\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;",
        "",
        "chapters",
        "",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
        "sourceId",
        "",
        "sourceKey",
        "pagination",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V",
        "getChapters",
        "()Ljava/util/List;",
        "getPagination",
        "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "getSourceId",
        "()Ljava/lang/String;",
        "getSourceKey",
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
.field private final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
            ">;"
        }
    .end annotation
.end field

.field private final pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

.field private final sourceId:Ljava/lang/String;

.field private final sourceKey:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V
    .registers 5
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_id"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_key"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
            ")V"
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    .line 97
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    .line 98
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    .line 99
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->copy(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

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
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;
    .registers 6
    .param p2    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_id"
        .end annotation
    .end param
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_key"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
            ")",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getChapters()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    return-object v0
.end method

.method public final getPagination()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 2

    .line 99
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    return-object v0
.end method

.method public final getSourceId()Ljava/lang/String;
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getSourceKey()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->chapters:Ljava/util/List;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceId:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->sourceKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->pagination:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "FZChapterListData(chapters="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", sourceId="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourceKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pagination="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZChapterListResponse (com.lagradost.quicknovel.providers.FictionZoneProvider$FZChapterListResponse)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZChapterListResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u000fH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;",
        "",
        "data",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;",
        "(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)V",
        "getData",
        "()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;",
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
.field private final data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;


# direct methods
.method public constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)V
    .registers 2

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->copy(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    return-object v0
.end method

.method public final copy(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;
    .registers 2

    .line 103
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListResponse;->data:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapterListData;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZChapterListResponse(data="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZContributor (com.lagradost.quicknovel.providers.FictionZoneProvider$FZContributor)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZContributor"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0011\u0012\n\u0008\u0001\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0003\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
        "",
        "displayName",
        "",
        "(Ljava/lang/String;)V",
        "getDisplayName",
        "()Ljava/lang/String;",
        "component1",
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
.field private final displayName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "display_name"
        .end annotation
    .end param

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "display_name"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;->displayName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZContributor(displayName="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZNameItem (com.lagradost.quicknovel.providers.FictionZoneProvider$FZNameItem)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZNameItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
        "",
        "name",
        "",
        "(Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "component1",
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


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZNameItem(name="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZNovel (com.lagradost.quicknovel.providers.FictionZoneProvider$FZNovel)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZNovel"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u001b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B]\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u000bJ\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003Ji\u0010\u001d\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\t\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\n\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\"H\u00d6\u0001J\t\u0010#\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\r\u00a8\u0006$"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;",
        "",
        "title",
        "",
        "slug",
        "sourceKey",
        "sourceId",
        "synopsis",
        "image",
        "coverImage",
        "coverImageUrl",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getCoverImage",
        "()Ljava/lang/String;",
        "getCoverImageUrl",
        "getImage",
        "getSlug",
        "getSourceId",
        "getSourceKey",
        "getSynopsis",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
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
.field private final coverImage:Ljava/lang/String;

.field private final coverImageUrl:Ljava/lang/String;

.field private final image:Ljava/lang/String;

.field private final slug:Ljava/lang/String;

.field private final sourceId:Ljava/lang/String;

.field private final sourceKey:Ljava/lang/String;

.field private final synopsis:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_key"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_id"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image_url"
        .end annotation
    .end param

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    .line 40
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    .line 41
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    .line 42
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    .line 43
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    .line 44
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;
    .registers 20

    move-object v0, p0

    move/from16 v1, p9

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    goto :goto_2b

    :cond_2a
    move-object v6, p5

    :goto_2b
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_32

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    goto :goto_33

    :cond_32
    move-object v7, p6

    :goto_33
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3a

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    goto :goto_3c

    :cond_3a
    move-object/from16 v8, p7

    :goto_3c
    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_43

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    goto :goto_45

    :cond_43
    move-object/from16 v1, p8

    :goto_45
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v1

    invoke-virtual/range {p0 .. p8}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;
    .registers 19
    .param p3    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_key"
        .end annotation
    .end param
    .param p4    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "source_id"
        .end annotation
    .end param
    .param p7    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image"
        .end annotation
    .end param
    .param p8    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image_url"
        .end annotation
    .end param

    new-instance v9, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    move-object v0, v9

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v9
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_64

    return v2

    :cond_64
    return v0
.end method

.method public final getCoverImage()Ljava/lang/String;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final getCoverImageUrl()Ljava/lang/String;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getSlug()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    return-object v0
.end method

.method public final getSourceId()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    return-object v0
.end method

.method public final getSourceKey()Ljava/lang/String;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    return-object v0
.end method

.method public final getSynopsis()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    if-nez v2, :cond_60

    goto :goto_64

    :cond_60
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_64
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->slug:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->sourceId:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->synopsis:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->image:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImage:Ljava/lang/String;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;->coverImageUrl:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "FZNovel(title="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", slug="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourceKey="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sourceId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", synopsis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverImageUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZNovelDetails (com.lagradost.quicknovel.providers.FictionZoneProvider$FZNovelDetails)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZNovelDetails"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B}\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u0012\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0001\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u0012\n\u0008\u0001\u0010\u0008\u001a\u0004\u0018\u00010\u0004\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0004\u0012\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000b\u0012\u000e\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b\u0012\u000e\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b\u00a2\u0006\u0002\u0010\u0010J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003J\u0011\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bH\u00c6\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u000b\u0010\"\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003J\u000b\u0010#\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u000b\u0010$\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u000b\u0010%\u001a\u0004\u0018\u00010\u0004H\u00c6\u0003J\u0011\u0010&\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bH\u00c6\u0003J\u0011\u0010\'\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bH\u00c6\u0003J\u0093\u0001\u0010(\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010\u0003\u001a\u0004\u0018\u00010\u00042\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00042\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00042\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00042\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00042\u0010\u0008\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000b2\u0010\u0008\u0002\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b2\u0010\u0008\u0002\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000bH\u00c6\u0001J\u0013\u0010)\u001a\u00020*2\u0008\u0010+\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010,\u001a\u00020-H\u00d6\u0001J\t\u0010.\u001a\u00020\u0004H\u00d6\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0019\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0012R\u0019\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0014R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0012R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0018R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0012R\u0019\u0010\u000f\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u0014R\u0013\u0010\u0003\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0012\u00a8\u0006/"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;",
        "",
        "id",
        "title",
        "",
        "synopsis",
        "status",
        "image",
        "coverImage",
        "author",
        "contributors",
        "",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
        "genres",
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
        "tags",
        "(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V",
        "getAuthor",
        "()Ljava/lang/String;",
        "getContributors",
        "()Ljava/util/List;",
        "getCoverImage",
        "getGenres",
        "getId",
        "()Ljava/lang/Object;",
        "getImage",
        "getStatus",
        "getSynopsis",
        "getTags",
        "getTitle",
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
.field private final author:Ljava/lang/String;

.field private final contributors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
            ">;"
        }
    .end annotation
.end field

.field private final coverImage:Ljava/lang/String;

.field private final genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/Object;

.field private final image:Ljava/lang/String;

.field private final status:Ljava/lang/Object;

.field private final synopsis:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 11
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;)V"
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    .line 73
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    .line 74
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    .line 75
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    .line 76
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    .line 77
    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    .line 78
    iput-object p7, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    .line 79
    iput-object p8, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    .line 80
    iput-object p9, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    .line 81
    iput-object p10, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;
    .registers 24

    move-object v0, p0

    move/from16 v1, p11

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    goto :goto_b

    :cond_a
    move-object v2, p1

    :goto_b
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_12

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    goto :goto_13

    :cond_12
    move-object v3, p2

    :goto_13
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_1a

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    move-object v4, p3

    :goto_1b
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_22

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    goto :goto_23

    :cond_22
    move-object v5, p4

    :goto_23
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2a

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    goto :goto_2c

    :cond_2a
    move-object/from16 v6, p5

    :goto_2c
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_33

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    goto :goto_35

    :cond_33
    move-object/from16 v7, p6

    :goto_35
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3c

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    goto :goto_3e

    :cond_3c
    move-object/from16 v8, p7

    :goto_3e
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_45

    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    goto :goto_47

    :cond_45
    move-object/from16 v9, p8

    :goto_47
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4e

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    goto :goto_50

    :cond_4e
    move-object/from16 v10, p9

    :goto_50
    and-int/lit16 v1, v1, 0x200

    if-eqz v1, :cond_57

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    goto :goto_59

    :cond_57
    move-object/from16 v1, p10

    :goto_59
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v1

    invoke-virtual/range {p0 .. p10}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->copy(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    return-object v0
.end method

.method public final component10()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    return-object v0
.end method

.method public final component5()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    return-object v0
.end method

.method public final component9()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;
    .registers 23
    .param p6    # Ljava/lang/String;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "cover_image"
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;"
        }
    .end annotation

    new-instance v11, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    move-object v0, v11

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v11
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_43

    return v2

    :cond_43
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    return v2

    :cond_4e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_59

    return v2

    :cond_59
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_64

    return v2

    :cond_64
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    return v2

    :cond_6f
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7a

    return v2

    :cond_7a
    return v0
.end method

.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getContributors()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZContributor;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    return-object v0
.end method

.method public final getCoverImage()Ljava/lang/String;
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenres()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    return-object v0
.end method

.method public final getId()Ljava/lang/Object;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    return-object v0
.end method

.method public final getImage()Ljava/lang/String;
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()Ljava/lang/Object;
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    return-object v0
.end method

.method public final getSynopsis()Ljava/lang/String;
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    return-object v0
.end method

.method public final getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNameItem;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 73
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    if-nez v2, :cond_3a

    move v2, v1

    goto :goto_3e

    :cond_3a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_3e
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    if-nez v2, :cond_47

    move v2, v1

    goto :goto_4b

    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_4b
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    if-nez v2, :cond_54

    move v2, v1

    goto :goto_58

    :cond_54
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_58
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    if-nez v2, :cond_61

    move v2, v1

    goto :goto_65

    :cond_61
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_65
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    if-nez v2, :cond_6e

    move v2, v1

    goto :goto_72

    :cond_6e
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_72
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    if-nez v2, :cond_7a

    goto :goto_7e

    :cond_7a
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_7e
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 13

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->id:Ljava/lang/Object;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->synopsis:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->status:Ljava/lang/Object;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->image:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->coverImage:Ljava/lang/String;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->author:Ljava/lang/String;

    iget-object v7, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->contributors:Ljava/util/List;

    iget-object v8, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->genres:Ljava/util/List;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->tags:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "FZNovelDetails(id="

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", title="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", synopsis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", coverImage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", contributors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genres="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZNovelDetailsResponse (com.lagradost.quicknovel.providers.FictionZoneProvider$FZNovelDetailsResponse)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZNovelDetailsResponse"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0002\u0010\u0003J\u000b\u0010\u0006\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003J\u0015\u0010\u0007\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0001H\u00c6\u0001J\u0013\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000b\u001a\u00020\u000cH\u00d6\u0001J\t\u0010\r\u001a\u00020\u000eH\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;",
        "",
        "data",
        "(Ljava/lang/Object;)V",
        "getData",
        "()Ljava/lang/Object;",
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
.field private final data:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;Ljava/lang/Object;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->copy(Ljava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    return-object v0
.end method

.method public final copy(Ljava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getData()Ljava/lang/Object;
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetailsResponse;->data:Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FZNovelDetailsResponse(data="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.FZPagination (com.lagradost.quicknovel.providers.FictionZoneProvider$FZPagination)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FZPagination"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0001\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000cJ\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\tJ2\u0010\u0012\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0003\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0013J\u0013\u0010\u0014\u001a\u00020\u00062\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\n\u001a\u0004\u0008\u0008\u0010\tR\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000b\u0010\u000cR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\r\u001a\u0004\u0008\u000e\u0010\u000c\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "",
        "page",
        "",
        "totalPages",
        "hasNext",
        "",
        "(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V",
        "getHasNext",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getPage",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getTotalPages",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;",
        "equals",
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
.field private final hasNext:Ljava/lang/Boolean;

.field private final page:Ljava/lang/Integer;

.field private final totalPages:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V
    .registers 4
    .param p2    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total_pages"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "has_next"
        .end annotation
    .end param

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    .line 49
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    .line 50
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->copy(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component2()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final copy(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;
    .registers 5
    .param p2    # Ljava/lang/Integer;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "total_pages"
        .end annotation
    .end param
    .param p3    # Ljava/lang/Boolean;
        .annotation runtime Lcom/fasterxml/jackson/annotation/JsonProperty;
            value = "has_next"
        .end annotation
    .end param

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method public final getHasNext()Ljava/lang/Boolean;
    .registers 2

    .line 50
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getPage()Ljava/lang/Integer;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getTotalPages()Ljava/lang/Integer;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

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

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->page:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->totalPages:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZPagination;->hasNext:Ljava/lang/Boolean;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "FZPagination(page="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", totalPages="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hasNext="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.PartyRequestBody (com.lagradost.quicknovel.providers.FictionZoneProvider$PartyRequestBody)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;
.super Ljava/lang/Object;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PartyRequestBody"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001BM\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0014\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00070\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0002\u0010\nJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\u0017\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005H\u00c6\u0003J\u0015\u0010\u0016\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00070\u0007H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00c6\u0003JW\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0016\u0008\u0002\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00052\u0014\u0008\u0002\u0010\u0006\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00070\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u0001H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001d\u0010\u0006\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00070\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u001f\u0010\u0004\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006 "
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;",
        "",
        "path",
        "",
        "query",
        "",
        "headers",
        "",
        "method",
        "body",
        "(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V",
        "getBody",
        "()Ljava/lang/Object;",
        "getHeaders",
        "()Ljava/util/List;",
        "getMethod",
        "()Ljava/lang/String;",
        "getPath",
        "getQuery",
        "()Ljava/util/Map;",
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
.field private final body:Ljava/lang/Object;

.field private final headers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final method:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final query:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    .line 31
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    .line 32
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    .line 33
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 14

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_6

    .line 32
    const-string p4, "GET"

    :cond_6
    move-object v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_c

    const/4 p5, 0x0

    :cond_c
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .line 28
    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->copy(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    return-object v0
.end method

.method public final component3()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ")",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;"
        }
    .end annotation

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/Object;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getBody()Ljava/lang/Object;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    return-object v0
.end method

.method public final getHeaders()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    return-object v0
.end method

.method public final getMethod()Ljava/lang/String;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .registers 2

    .line 29
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getQuery()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    move v1, v2

    goto :goto_13

    :cond_f
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_13
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    if-nez v1, :cond_2d

    goto :goto_31

    :cond_2d
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->path:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->query:Ljava/util/Map;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->headers:Ljava/util/List;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->method:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$PartyRequestBody;->body:Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "PartyRequestBody(path="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", query="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", headers="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", method="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", body="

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

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.FictionZoneProvider$apiRequest$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->apiRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider"
    f = "FictionZoneProvider.kt"
    i = {}
    l = {
        0x92
    }
    m = "apiRequest"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$apiRequest$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->access$apiRequest(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.C00641 (com.lagradost.quicknovel.providers.FictionZoneProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider"
    f = "FictionZoneProvider.kt"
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
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xda,
        0xea,
        0xf4,
        0x11a
    }
    m = "load"
    n = {
        "this",
        "url",
        "isOmniportal",
        "this",
        "url",
        "details",
        "chaptersList",
        "novelId",
        "srcId",
        "srcKey",
        "isOmniportal",
        "page",
        "this",
        "url",
        "details",
        "chaptersList",
        "novelId",
        "isOmniportal"
    }
    s = {
        "L$0",
        "L$1",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "Z$0",
        "I$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "Z$0"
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

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.FictionZoneProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider$load$2"
    f = "FictionZoneProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorVal:Ljava/lang/String;

.field final synthetic $details:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

.field final synthetic $genresList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$poster:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$details:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$authorVal:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$genresList:Ljava/util/List;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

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

    new-instance v8, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$poster:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$details:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$authorVal:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$genresList:Ljava/util/List;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 282
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->label:I

    if-nez v0, :cond_36

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 283
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$poster:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 284
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$details:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovelDetails;->getSynopsis()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 285
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$authorVal:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$genresList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 287
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$2;->$statusVal:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 288
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 282
    :cond_36
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.C00651 (com.lagradost.quicknovel.providers.FictionZoneProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider"
    f = "FictionZoneProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x133,
        0x143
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.FictionZoneProvider$loadHtml$3)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;
.super Lkotlin/jvm/internal/Lambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 314
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 314
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadHtml$3;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.C00661 (com.lagradost.quicknovel.providers.FictionZoneProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider"
    f = "FictionZoneProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xb7
    }
    m = "loadMainPage"
    n = {
        "this",
        "path"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider.C00671 (com.lagradost.quicknovel.providers.FictionZoneProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FictionZoneProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FictionZoneProvider"
    f = "FictionZoneProvider.kt"
    i = {
        0x0
    }
    l = {
        0xc5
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider$load$chapterDataList$1$1 (com.lagradost.quicknovel.providers.FictionZoneProvider$load$chapterDataList$1$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $ch:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;->$ch:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 259
    check-cast p1, Lcom/lagradost/quicknovel/ChapterData;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;->invoke(Lcom/lagradost/quicknovel/ChapterData;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/ChapterData;)V
    .registers 6

    const-string v0, "$this$newChapterData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 260
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$load$chapterDataList$1$1;->$ch:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZChapter;->getPublishedDate()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    const-string v2, "T"

    const/4 v3, 0x2

    invoke-static {v0, v2, v1, v3, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :cond_15
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/ChapterData;->setDateOfRelease(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.FictionZoneProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;->$n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 188
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$loadMainPage$list$1$1;->$n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->access$getCoverUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider$mapper$2 (com.lagradost.quicknovel.providers.FictionZoneProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;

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
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FictionZoneProvider$search$2$1 (com.lagradost.quicknovel.providers.FictionZoneProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FictionZoneProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;->$n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 202
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/FictionZoneProvider;

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/FictionZoneProvider$search$2$1;->$n:Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/providers/FictionZoneProvider;->access$getCoverUrl(Lcom/lagradost/quicknovel/providers/FictionZoneProvider;Lcom/lagradost/quicknovel/providers/FictionZoneProvider$FZNovel;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
