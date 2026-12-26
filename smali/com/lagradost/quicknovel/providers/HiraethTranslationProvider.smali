###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider (com.lagradost.quicknovel.providers.HiraethTranslationProvider)
.class public Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHiraethTranslationProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HiraethTranslationProvider.kt\ncom/lagradost/quicknovel/providers/HiraethTranslationProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,181:1\n1603#2,9:182\n1855#2:191\n1856#2:194\n1612#2:195\n1655#2,8:196\n1603#2,9:204\n1855#2:213\n1856#2:215\n1612#2:216\n1655#2,8:217\n1603#2,9:225\n1855#2:234\n1856#2:236\n1612#2:237\n1603#2,9:238\n1855#2:247\n1856#2:249\n1612#2:250\n1603#2,9:251\n1855#2:260\n1856#2:262\n1612#2:263\n1603#2,9:264\n1855#2:273\n1856#2:275\n1612#2:276\n1#3:192\n1#3:193\n1#3:214\n1#3:235\n1#3:248\n1#3:261\n1#3:274\n*S KotlinDebug\n*F\n+ 1 HiraethTranslationProvider.kt\ncom/lagradost/quicknovel/providers/HiraethTranslationProvider\n*L\n52#1:182,9\n52#1:191\n52#1:194\n52#1:195\n61#1:196,8\n84#1:204,9\n84#1:213\n84#1:215\n84#1:216\n94#1:217,8\n106#1:225,9\n106#1:234\n106#1:236\n106#1:237\n116#1:238,9\n116#1:247\n116#1:249\n116#1:250\n148#1:251,9\n148#1:260\n148#1:262\n148#1:263\n168#1:264,9\n168#1:273\n168#1:275\n168#1:276\n52#1:193\n84#1:214\n106#1:235\n116#1:248\n148#1:261\n168#1:274\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u00162\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010 \u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!J\u0018\u0010\"\u001a\u0004\u0018\u00010\u00102\u0006\u0010 \u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!J4\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\n2\u0008\u0010&\u001a\u0004\u0018\u00010\u00102\u0008\u0010\'\u001a\u0004\u0018\u00010\u00102\u0008\u0010(\u001a\u0004\u0018\u00010\u0010H\u0096@\u00a2\u0006\u0002\u0010)J,\u0010*\u001a\u0008\u0012\u0004\u0012\u00020+0\u00162\u0006\u0010 \u001a\u00020\u00102\u0006\u0010%\u001a\u00020\n2\u0006\u0010,\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010-J\u001c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u00162\u0006\u0010/\u001a\u00020\u0010H\u0096@\u00a2\u0006\u0002\u0010!R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\nX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0010X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0012R&\u0010\u0015\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00100\u00170\u0016X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u00060"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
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
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "dc",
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
        "loadReviews",
        "Lcom/lagradost/quicknovel/UserReview;",
        "showSpoilers",
        "(Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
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


# direct methods
.method public constructor <init>()V
    .registers 5

    .line 19
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 20
    const-string v0, "HiraethTranslation"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->name:Ljava/lang/String;

    .line 21
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_hiraethtranslation:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->iconId:I

    .line 22
    const-string v0, "https://hiraethtranslation.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->hasMainPage:Z

    .line 24
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->hiraethtranslation_header_color:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->iconBackgroundId:I

    .line 25
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->hasReviews:Z

    const/4 v1, 0x7

    .line 28
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Latest Release"

    const-string v3, "latest"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 29
    const-string v2, "Relevance"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 30
    const-string v0, "A-Z"

    const-string v2, "alphabet"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 31
    const-string v0, "Rating"

    const-string v2, "rating"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    .line 32
    const-string v0, "Trending"

    const-string v2, "trending"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 33
    const-string v0, "Most Views"

    const-string v2, "views"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v1, v2

    .line 34
    const-string v0, "New"

    const-string v2, "new-manga"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    .line 27
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getRelated(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 13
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

    .line 148
    const-string v0, "div.related-manga div.col-md-3"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    const-string v0, "select(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 251
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 260
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 259
    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 149
    const-string v2, "a"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    const-string v4, "href"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v6, v2

    goto :goto_36

    :cond_35
    move-object v6, v3

    :goto_36
    if-nez v6, :cond_39

    goto :goto_63

    :cond_39
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 150
    const-string v2, "h5"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_4a

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    goto :goto_4b

    :cond_4a
    move-object v5, v3

    :goto_4b
    if-nez v5, :cond_4e

    goto :goto_63

    :cond_4e
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 151
    move-object v4, p0

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;

    invoke-direct {v2, p0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V

    move-object v8, v2

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v10}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v3

    :goto_63
    if-eqz v3, :cond_18

    .line 259
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 263
    :cond_69
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method static synthetic load$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 97
    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    const/4 v15, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_49

    if-eq v3, v5, :cond_3a

    if-ne v3, v15, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_166

    :cond_32
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v0

    move-object v0, v3

    move-object v12, v4

    goto :goto_7f

    :cond_49
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 98
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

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

    if-ne v3, v12, :cond_7d

    return-object v12

    :cond_7d
    move-object v5, v1

    move-object v1, v3

    .line 97
    :goto_7f
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 99
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 100
    const-string v3, "div.post-title > h1"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_94

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    goto :goto_95

    :cond_94
    move-object v6, v4

    :goto_95
    if-nez v6, :cond_98

    return-object v4

    .line 103
    :cond_98
    const-string v3, "ul.main.version-chap > li.wp-manga-chapter.free-chap > a"

    .line 102
    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v7, "select(...)"

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 105
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 225
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 234
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b6
    :goto_b6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "href"

    if-eqz v9, :cond_eb

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 233
    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 107
    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_cc

    move-object v9, v4

    goto :goto_e5

    :cond_cc
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 108
    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    .line 109
    move-object v13, v0

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v9

    :goto_e5
    if-eqz v9, :cond_b6

    .line 233
    invoke-interface {v8, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b6

    .line 237
    :cond_eb
    check-cast v8, Ljava/util/List;

    .line 113
    const-string v3, "ul.sub-chap-list > li.wp-manga-chapter.free-chap > a"

    .line 112
    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 115
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 238
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 247
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_109
    :goto_109
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_13c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 246
    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 117
    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_11d

    move-object v9, v4

    goto :goto_136

    :cond_11d
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 118
    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    .line 119
    move-object v13, v0

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v9

    :goto_136
    if-eqz v9, :cond_109

    .line 246
    invoke-interface {v7, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_109

    .line 250
    :cond_13c
    check-cast v7, Ljava/util/List;

    .line 122
    check-cast v8, Ljava/util/Collection;

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v8, v7}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    .line 124
    move-object v3, v0

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v8, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;

    invoke-direct {v8, v1, v0, v4}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v4, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v0, 0x2

    iput v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    const/4 v0, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v4, v6

    move-object v6, v7

    move v7, v0

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_166

    return-object v12

    :cond_166
    :goto_166
    return-object v1
.end method

.method static synthetic loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;

    if-eqz v1, :cond_16

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_16

    iget v0, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_16
    new-instance v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 66
    iget v2, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    const/4 v15, 0x1

    if-eqz v2, :cond_36

    if-ne v2, v15, :cond_2e

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_5f

    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_36
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 67
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v2

    iput v15, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v15, v0

    const/16 v17, 0xffe

    const/16 v18, 0x0

    move-object v0, v3

    move-object/from16 v3, p1

    move-object/from16 v16, v1

    invoke-static/range {v2 .. v18}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5e

    return-object v0

    :cond_5e
    move-object v0, v1

    .line 66
    :goto_5f
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    .line 70
    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 72
    const-string v1, "\ud835\udcf5\ud835\udc8a\ud835\udc83\ud835\ude67\ud835\ude5a\ud835\udc82\ud835\udced.\ud835\udcec\ud835\ude64\ud835\ude62"

    .line 71
    const-string v2, ""

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lkotlin/text/StringsKt;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 76
    const-string v1, "libread.com"

    invoke-static {v0, v1, v2, v3}, Lkotlin/text/StringsKt;->replace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 69
    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 78
    const-string v1, "div.text-left"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_85

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

    goto :goto_86

    :cond_85
    const/4 v0, 0x0

    :goto_86
    return-object v0
.end method

.method static synthetic loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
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

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 37
    iget v4, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    const/4 v15, 0x1

    if-eqz v4, :cond_48

    if-ne v4, v15, :cond_40

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v21, v15

    move-object/from16 v22, v1

    move-object v1, v0

    move-object/from16 v0, v22

    goto/16 :goto_cb

    :cond_40
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_48
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 43
    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_5b

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_58

    goto :goto_5b

    :cond_58
    move-object/from16 v2, p3

    goto :goto_5d

    :cond_5b
    :goto_5b
    const-string v2, "latest"

    .line 44
    :goto_5d
    const-string v4, "/?s=&post_type=wp-manga&m_orderby="

    if-gt v1, v15, :cond_7b

    .line 45
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9e

    .line 47
    :cond_7b
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/page/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 50
    :goto_9e
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v15, v3, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v2, 0x0

    move/from16 v21, v15

    move-object v15, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object v2, v5

    move-object v5, v1

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_ca

    return-object v2

    :cond_ca
    move-object v2, v3

    :goto_cb
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 51
    const-string v3, "div.c-tabs-item__content, div.row.c-tabs-item__content, div.page-item-detail"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 52
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 182
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 191
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e7
    :goto_e7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_154

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 190
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 53
    const-string v5, "h3.h4 > a, h3 > a, .post-title > a"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_fd

    goto :goto_14e

    :cond_fd
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 54
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    const-string v8, "text(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v8

    if-lez v8, :cond_11e

    move-object v10, v7

    goto :goto_11f

    :cond_11e
    move-object v10, v6

    :goto_11f
    if-nez v10, :cond_122

    goto :goto_14e

    .line 55
    :cond_122
    const-string v7, "href"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v5

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    xor-int/lit8 v7, v7, 0x1

    if-eqz v7, :cond_138

    move-object v11, v5

    goto :goto_139

    :cond_138
    move-object v11, v6

    :goto_139
    if-nez v11, :cond_13c

    goto :goto_14e

    .line 57
    :cond_13c
    move-object v9, v0

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V

    move-object v13, v5

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_14e
    if-eqz v6, :cond_e7

    .line 190
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_e7

    .line 195
    :cond_154
    check-cast v3, Ljava/util/List;

    .line 182
    check-cast v3, Ljava/lang/Iterable;

    .line 196
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 197
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 198
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_166
    :goto_166
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_181

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 199
    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/SearchResponse;

    .line 61
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v5

    .line 200
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_166

    .line 201
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_166

    .line 203
    :cond_181
    check-cast v2, Ljava/util/List;

    .line 63
    new-instance v0, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v0, v1, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method static synthetic loadReviews$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 160
    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_6e

    :cond_32
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move/from16 v1, p2

    if-le v1, v5, :cond_46

    .line 165
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 166
    :cond_46
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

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

    if-ne v2, v1, :cond_6d

    return-object v1

    :cond_6d
    move-object v1, v2

    :goto_6e
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 168
    const-string v2, "div.wpd-thread-list > div.comment"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v2, "select(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 264
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 273
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_fc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 272
    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 169
    new-instance v12, Lcom/lagradost/quicknovel/UserReview;

    .line 170
    const-string v4, "div.wpd-comment-text"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_a8

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_a9

    :cond_a8
    move-object v4, v5

    :goto_a9
    if-nez v4, :cond_ae

    const-string v4, ""

    goto :goto_b1

    :cond_ae
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_b1
    move-object v6, v4

    .line 172
    const-string v4, "div.wpd-comment-author"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_bf

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_c0

    :cond_bf
    move-object v4, v5

    :goto_c0
    if-nez v4, :cond_c5

    const-string v4, "User"

    goto :goto_c8

    :cond_c5
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    :goto_c8
    move-object v7, v4

    .line 173
    const-string v4, "div.wpd-comment-date"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_d9

    const-string v8, "title"

    invoke-virtual {v4, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v8, v4

    goto :goto_da

    :cond_d9
    move-object v8, v5

    .line 174
    :goto_da
    move-object v4, v0

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    const-string v9, "img"

    invoke-virtual {v3, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_eb

    const-string v5, "src"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_eb
    invoke-static {v4, v5}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v3, 0x0

    move-object v4, v12

    move-object v5, v6

    move-object v6, v3

    .line 169
    invoke-direct/range {v4 .. v11}, Lcom/lagradost/quicknovel/UserReview;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/util/List;)V

    .line 272
    invoke-interface {v2, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    .line 276
    :cond_fc
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method static synthetic search$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 81
    iget v3, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_a5

    :cond_32
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 82
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "encode(...)"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, "%20"

    const-string v8, "+"

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "/?s="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "&post_type=wp-manga"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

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

    if-ne v1, v2, :cond_a5

    return-object v2

    :cond_a5
    :goto_a5
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 84
    const-string v2, "div.c-tabs-item__content, div.row.c-tabs-item__content, div.page-item-detail"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v2, "select(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 204
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 213
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c3
    :goto_c3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 212
    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 85
    const-string v4, "h3.h4 > a, h3 > a"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_d9

    goto :goto_104

    :cond_d9
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 87
    move-object v6, v0

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    .line 88
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_e6

    goto :goto_104

    :cond_e6
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 89
    const-string v8, "href"

    invoke-virtual {v4, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_f2

    goto :goto_104

    :cond_f2
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 87
    new-instance v4, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V

    move-object v10, v4

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_104
    if-eqz v5, :cond_c3

    .line 212
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c3

    .line 216
    :cond_10a
    check-cast v2, Ljava/util/List;

    .line 204
    check-cast v2, Ljava/lang/Iterable;

    .line 217
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 218
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 219
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11c
    :goto_11c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_137

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 220
    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/SearchResponse;

    .line 94
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 221
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11c

    .line 222
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11c

    .line 224
    :cond_137
    check-cast v1, Ljava/util/List;

    return-object v1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->hasMainPage:Z

    return v0
.end method

.method public getHasReviews()Z
    .registers 2

    .line 25
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->hasReviews:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 24
    iget v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->name:Ljava/lang/String;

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

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->orderBys:Ljava/util/List;

    return-object v0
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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static/range {p0 .. p5}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadReviews$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-static {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider"
    f = "HiraethTranslationProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x62,
        0x7c
    }
    m = "load$suspendImpl"
    n = {
        "$this",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HiraethTranslationProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->load$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider$load$2"
    f = "HiraethTranslationProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 124
    iget v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->label:I

    if-nez v0, :cond_f4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 125
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v1, "div.author-content > a"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1e
    move-object v0, v1

    :goto_1f
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 127
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.tags-content"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 128
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4c

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    .line 129
    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v4, ", "

    aput-object v4, v3, v0

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->splitToSequence$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v0

    if-eqz v0, :cond_4c

    .line 130
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    goto :goto_4d

    :cond_4c
    move-object v0, v1

    .line 126
    :goto_4d
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 131
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v3, "div.summary_image > a > img.img-responsive"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v3, "src"

    invoke-virtual {v2, v3}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 133
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.summary__content"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_78

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_79

    :cond_78
    move-object v0, v1

    :goto_79
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 134
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.summary-content.vote-details"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_c1

    .line 136
    const-string v2, "span#averagerate"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v2

    const-string v3, "text(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    if-eqz v2, :cond_a9

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/16 v4, 0xc8

    int-to-float v4, v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_aa

    :cond_a9
    move-object v2, v1

    :goto_aa
    invoke-virtual {p1, v2}, Lcom/lagradost/quicknovel/StreamResponse;->setRating(Ljava/lang/Integer;)V

    .line 137
    const-string v2, "span#countrate"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPeopleVoted(Ljava/lang/Integer;)V

    .line 139
    :cond_c1
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v2, "div.summary-content"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    .line 140
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-virtual {v3, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    .line 142
    move-object v3, p1

    check-cast v3, Lcom/lagradost/quicknovel/LoadResponse;

    if-eqz v2, :cond_dd

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_db

    goto :goto_dd

    :cond_db
    move-object v1, v2

    goto :goto_e3

    :cond_dd
    :goto_dd
    if-eqz v0, :cond_e3

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    :cond_e3
    :goto_e3
    invoke-static {v3, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 143
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->access$getRelated(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 144
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 124
    :cond_f4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.C00781 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider"
    f = "HiraethTranslationProvider.kt"
    i = {}
    l = {
        0x43
    }
    m = "loadHtml$suspendImpl"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadHtml$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.C00791 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider"
    f = "HiraethTranslationProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x32
    }
    m = "loadMainPage$suspendImpl"
    n = {
        "$this",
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.C00801 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadReviews$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadReviews$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider"
    f = "HiraethTranslationProvider.kt"
    i = {
        0x0
    }
    l = {
        0xa6
    }
    m = "loadReviews$suspendImpl"
    n = {
        "$this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadReviews$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadReviews$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider.C00811 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "HiraethTranslationProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.HiraethTranslationProvider"
    f = "HiraethTranslationProvider.kt"
    i = {
        0x0
    }
    l = {
        0x52
    }
    m = "search$suspendImpl"
    n = {
        "$this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider$getRelated$1$1 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$getRelated$1$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HiraethTranslationProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->getRelated(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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
.field final synthetic $element:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 151
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$getRelated$1$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HiraethTranslationProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->loadMainPage$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 57
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "div.c-image-hover > a > img, div.item-thumb > a > img, img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 59
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v1, "div.latest-chap > span.chapter > a, span.chapter > a"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setLatestChapter(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.HiraethTranslationProvider$search$2$1 (com.lagradost.quicknovel.providers.HiraethTranslationProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "HiraethTranslationProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;->search$suspendImpl(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 87
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "div.c-image-hover > a > img, img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/HiraethTranslationProvider$search$2$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v1, "div.latest-chap > span.chapter > a, span.chapter > a"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setLatestChapter(Ljava/lang/String;)V

    return-void
.end method
