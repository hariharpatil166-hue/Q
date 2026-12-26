###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider)
.class public final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "LightNovelTranslationsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLightNovelTranslationsProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LightNovelTranslationsProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelTranslationsProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,151:1\n1603#2,9:152\n1855#2:161\n1856#2:163\n1612#2:164\n1855#2,2:165\n1603#2,9:167\n1855#2:176\n1856#2:178\n1612#2:179\n1#3:162\n1#3:177\n*S KotlinDebug\n*F\n+ 1 LightNovelTranslationsProvider.kt\ncom/lagradost/quicknovel/providers/LightNovelTranslationsProvider\n*L\n58#1:152,9\n58#1:161\n58#1:163\n58#1:164\n99#1:165,2\n139#1:167,9\n139#1:176\n139#1:178\n139#1:179\n58#1:162\n139#1:177\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001c\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00082\u0008\u0010\"\u001a\u0004\u0018\u00010\u000e2\u0008\u0010#\u001a\u0004\u0018\u00010\u000e2\u0008\u0010$\u001a\u0004\u0018\u00010\u000eH\u0096@\u00a2\u0006\u0002\u0010%J\u001c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\'0\u000c2\u0006\u0010(\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0014\u0010\u0014\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0010R&\u0010\u0018\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0010\u00a8\u0006)"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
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
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "",
        "getMainCategories",
        "()Ljava/util/List;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
        "orderBys",
        "getOrderBys",
        "tags",
        "getTags",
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

.field private final iconId:I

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
    .registers 7

    .line 19
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 20
    const-string v0, "Light Novel Translations"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->name:Ljava/lang/String;

    .line 21
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_lightnoveltranslations:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->iconId:I

    .line 22
    const-string v0, "https://lightnovelstranslations.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 24
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->hasMainPage:Z

    const/4 v1, 0x2

    .line 28
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "Most Liked"

    const-string v4, "most-liked"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 29
    const-string v3, "Most Recent"

    const-string v5, "most-recent"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 27
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->mainCategories:Ljava/util/List;

    const/4 v2, 0x3

    .line 33
    new-array v2, v2, [Lkotlin/Pair;

    const-string v3, "All"

    const-string v5, "all"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 34
    const-string v3, "Ongoing"

    const-string v4, "ongoing"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 35
    const-string v0, "Completed"

    const-string v3, "completed"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v1

    .line 32
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->tags:Ljava/util/List;

    .line 38
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->orderBys:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 24
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 21
    iget v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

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

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->name:Ljava/lang/String;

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

    .line 38
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->orderBys:Ljava/util/List;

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

    .line 32
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->tags:Ljava/util/List;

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

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    instance-of v2, v0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v0

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    sub-int/2addr v0, v4

    iput v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;

    invoke-direct {v2, v1, v0}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 73
    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    const/4 v15, 0x3

    const/4 v14, 0x2

    const/4 v5, 0x1

    const-string v20, ""

    const/4 v12, 0x0

    if-eqz v3, :cond_73

    if-eq v3, v5, :cond_66

    if-eq v3, v14, :cond_40

    if-ne v3, v15, :cond_38

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2a9

    :cond_38
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lorg/jsoup/nodes/Document;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    :try_start_5c
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_62

    move-object v12, v4

    goto/16 :goto_18c

    :catchall_62
    move-exception v0

    move-object v12, v4

    goto/16 :goto_1d8

    :cond_66
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v5

    goto :goto_b2

    :cond_73
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 75
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v0, p1

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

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

    move-object/from16 v22, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v22

    if-ne v3, v4, :cond_ac

    return-object v4

    :cond_ac
    move-object v15, v1

    move-object/from16 v28, v3

    move-object v3, v0

    move-object/from16 v0, v28

    :goto_b2
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v14

    .line 77
    const-string v0, "div.novel_title h3"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_d1

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_d2

    :cond_d1
    const/4 v12, 0x0

    :goto_d2
    if-nez v12, :cond_d6

    move-object/from16 v12, v20

    .line 78
    :cond_d6
    const-string v0, "div.novel_detail_info li:contains(Author)"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_ef

    .line 79
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ef

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f0

    :cond_ef
    const/4 v0, 0x0

    :goto_f0
    if-nez v0, :cond_f5

    move-object/from16 v13, v20

    goto :goto_f6

    :cond_f5
    move-object v13, v0

    .line 80
    :goto_f6
    const-string v0, "div.novel-image img"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_106

    const-string v5, "src"

    invoke-virtual {v0, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_107

    :cond_106
    const/4 v11, 0x0

    .line 81
    :goto_107
    const-string v0, "div.novel_status"

    invoke-virtual {v14, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_121

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_121

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_122

    :cond_121
    const/4 v10, 0x0

    .line 84
    :goto_122
    :try_start_122
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v0

    const-string v6, "?tab=table_contents"

    const-string v7, ""
    :try_end_12c
    .catchall {:try_start_122 .. :try_end_12c} :catchall_1bc

    const/4 v9, 0x4

    const/16 v16, 0x0

    const/4 v8, 0x0

    move-object v5, v3

    move-object v1, v10

    move-object/from16 v10, v16

    :try_start_134
    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I
    :try_end_149
    .catchall {:try_start_134 .. :try_end_149} :catchall_1b8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v11

    move-object/from16 v11, v16

    const-wide/16 v18, 0x0

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move-wide/from16 v12, v18

    move-object/from16 v24, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v25, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v26, v3

    move-object v3, v0

    move-object/from16 v27, v4

    move-object/from16 v4, v17

    move-object/from16 v17, v2

    :try_start_176
    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_17a
    .catchall {:try_start_176 .. :try_end_17a} :catchall_1b4

    move-object/from16 v12, v27

    if-ne v0, v12, :cond_17f

    return-object v12

    :cond_17f
    move-object v3, v1

    move-object/from16 v5, v21

    move-object/from16 v7, v22

    move-object/from16 v6, v23

    move-object/from16 v8, v24

    move-object/from16 v10, v25

    move-object/from16 v9, v26

    :goto_18c
    :try_start_18c
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 85
    const-string v1, "div.novel_text p"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_1ab

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1ab

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1aa
    .catchall {:try_start_18c .. :try_end_1aa} :catchall_1b2

    goto :goto_1ac

    :cond_1ab
    const/4 v0, 0x0

    :goto_1ac
    if-nez v0, :cond_1af

    goto :goto_1db

    :cond_1af
    move-object/from16 v20, v0

    goto :goto_1db

    :catchall_1b2
    move-exception v0

    goto :goto_1d8

    :catchall_1b4
    move-exception v0

    move-object/from16 v12, v27

    goto :goto_1cb

    :catchall_1b8
    move-exception v0

    move-object/from16 v26, v3

    goto :goto_1c0

    :catchall_1bc
    move-exception v0

    move-object/from16 v26, v3

    move-object v1, v10

    :goto_1c0
    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move-object/from16 v24, v14

    move-object/from16 v25, v15

    move-object v12, v4

    :goto_1cb
    move-object v3, v1

    move-object/from16 v5, v21

    move-object/from16 v7, v22

    move-object/from16 v6, v23

    move-object/from16 v8, v24

    move-object/from16 v10, v25

    move-object/from16 v9, v26

    .line 87
    :goto_1d8
    invoke-static {v0}, Lcom/lagradost/quicknovel/MainAPIKt;->logError(Ljava/lang/Throwable;)V

    :goto_1db
    move-object v4, v7

    move-object v0, v8

    move-object v1, v9

    move-object v7, v10

    move-object/from16 v9, v20

    move-object v8, v5

    if-eqz v3, :cond_218

    .line 91
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const v10, -0x7f2d954e

    if-eq v5, v10, :cond_20b

    const v10, 0x14a0df5b

    if-eq v5, v10, :cond_201

    const v10, 0x23d3162b

    if-eq v5, v10, :cond_1f8

    goto :goto_218

    :cond_1f8
    const-string v5, "Completed"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_209

    goto :goto_218

    :cond_201
    const-string v5, "Ongoing"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_218

    :cond_209
    move-object v10, v5

    goto :goto_219

    :cond_20b
    const-string v5, "Hiatus"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_214

    goto :goto_218

    .line 93
    :cond_214
    const-string v3, "On Hiatus"

    move-object v10, v3

    goto :goto_219

    :cond_218
    :goto_218
    const/4 v10, 0x0

    .line 98
    :goto_219
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v13, v3

    check-cast v13, Ljava/util/List;

    .line 99
    const-string v3, "li.chapter-item.unlock"

    invoke-virtual {v0, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v3, "select(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 165
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_232
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_279

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 100
    const-string v5, "a"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-nez v3, :cond_247

    goto :goto_232

    :cond_247
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 101
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    const-string v11, "text(...)"

    invoke-static {v5, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    .line 102
    const-string v5, "href"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 105
    move-object v14, v7

    check-cast v14, Lcom/lagradost/quicknovel/MainAPI;

    .line 107
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v19, 0xc

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    .line 105
    invoke-static/range {v14 .. v20}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v3

    .line 104
    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_232

    .line 112
    :cond_279
    move-object v3, v7

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v3, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;

    const/4 v11, 0x0

    move-object v5, v1

    invoke-direct/range {v5 .. v11}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v1

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v1, 0x0

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->L$6:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    move-object v5, v0

    move-object v6, v13

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_2a9

    return-object v12

    :cond_2a9
    :goto_2a9
    return-object v0
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 120
    iget v3, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    const/16 v20, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_3c

    if-ne v3, v5, :cond_34

    :try_start_2e
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_65

    :catchall_32
    move-exception v0

    goto :goto_87

    :cond_34
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3c
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 122
    :try_start_3f
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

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

    if-ne v1, v0, :cond_64

    return-object v0

    :cond_64
    move-object v0, v1

    :goto_65
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 123
    const-string v1, "div.text_story"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_7e

    .line 124
    const-string v1, "div.ads_content"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    if-eqz v1, :cond_7e

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    :cond_7e
    if-eqz v0, :cond_8a

    .line 125
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0
    :try_end_84
    .catchall {:try_start_3f .. :try_end_84} :catchall_32

    move-object/from16 v20, v0

    goto :goto_8a

    .line 127
    :goto_87
    invoke-static {v0}, Lcom/lagradost/quicknovel/MainAPIKt;->logError(Ljava/lang/Throwable;)V

    :cond_8a
    :goto_8a
    return-object v20
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 34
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

    move/from16 v0, p1

    move-object/from16 v1, p5

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;

    if-eqz v2, :cond_1a

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_1a

    iget v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    move-object/from16 v3, p0

    goto :goto_21

    :cond_1a
    new-instance v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 40
    iget v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    const/4 v6, 0x1

    if-eqz v5, :cond_5b

    if-ne v5, v6, :cond_53

    iget v0, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->I$1:I

    iget v5, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->I$0:I

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v24, v7

    move-object v14, v8

    move-object v13, v11

    move v7, v5

    move-object v5, v2

    move v2, v0

    move-object v0, v10

    goto/16 :goto_105

    :cond_53
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5b
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    if-ne v0, v6, :cond_67

    .line 48
    new-instance v0, Lkotlin/ranges/IntRange;

    const/4 v1, 0x3

    invoke-direct {v0, v6, v1}, Lkotlin/ranges/IntRange;-><init>(II)V

    goto :goto_6f

    :cond_67
    add-int/lit8 v0, v0, 0x2

    .line 51
    new-instance v1, Lkotlin/ranges/IntRange;

    invoke-direct {v1, v0, v0}, Lkotlin/ranges/IntRange;-><init>(II)V

    move-object v0, v1

    .line 53
    :goto_6f
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 55
    invoke-virtual {v0}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v5

    invoke-virtual {v0}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v0

    if-gt v5, v0, :cond_188

    move-object v14, v1

    move-object v13, v3

    move v15, v5

    move-object/from16 v1, p4

    move-object v5, v2

    move v2, v0

    move-object/from16 v0, p2

    .line 56
    :goto_89
    invoke-virtual {v13}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/read/page/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "?sortby="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&status="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object v8, v12

    .line 57
    sget-object v7, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v7

    iput-object v13, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$2:Ljava/lang/Object;

    iput-object v14, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$3:Ljava/lang/Object;

    iput-object v12, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->L$4:Ljava/lang/Object;

    iput v15, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->I$0:I

    iput v2, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->I$1:I

    iput v6, v5, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v24, v12

    move-object/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v25, v13

    move/from16 v13, v16

    move-object/from16 v26, v14

    move/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v27, v15

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0xffe

    const/16 v23, 0x0

    move-object/from16 v21, v5

    invoke-static/range {v7 .. v23}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_fd

    return-object v4

    :cond_fd
    move-object v9, v1

    move-object v1, v7

    move-object/from16 v13, v25

    move-object/from16 v14, v26

    move/from16 v7, v27

    :goto_105
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 58
    const-string v8, "div.read_list-story-item"

    invoke-virtual {v1, v8}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v8, "select(...)"

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 152
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 161
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_123
    :goto_123
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_178

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 160
    check-cast v10, Lorg/jsoup/nodes/Element;

    .line 59
    const-string v11, ".item_thumb a"

    invoke-virtual {v10, v11}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v11

    const/4 v12, 0x0

    if-nez v11, :cond_139

    goto :goto_172

    :cond_139
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 60
    const-string v15, ".item_thumb img"

    invoke-virtual {v10, v15}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_14a

    const-string v12, "src"

    invoke-virtual {v10, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 61
    :cond_14a
    const-string v10, "title"

    invoke-virtual {v11, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 62
    const-string v10, "href"

    invoke-virtual {v11, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 64
    move-object v15, v13

    check-cast v15, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v10, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;

    invoke-direct {v10, v13, v12}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;)V

    move-object/from16 v19, v10

    check-cast v19, Lkotlin/jvm/functions/Function1;

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v21}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v12

    :goto_172
    if-eqz v12, :cond_123

    .line 160
    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_123

    .line 164
    :cond_178
    check-cast v8, Ljava/util/List;

    .line 152
    check-cast v8, Ljava/util/Collection;

    .line 58
    invoke-interface {v14, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eq v7, v2, :cond_186

    add-int/lit8 v15, v7, 0x1

    move-object v1, v9

    goto/16 :goto_89

    :cond_186
    move-object v1, v14

    goto :goto_18a

    .line 55
    :cond_188
    const-string v24, ""

    :goto_18a
    move-object/from16 v0, v24

    .line 70
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 132
    iget v4, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    const/4 v6, 0x1

    if-eqz v4, :cond_3c

    if-ne v4, v6, :cond_34

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_9d

    :cond_34
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3c
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 133
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 135
    :cond_4d
    const-string v2, "field-search"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    .line 136
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/read"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->L$0:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object v2, v15

    move v15, v1

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xffde

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_9b

    return-object v2

    :cond_9b
    move-object v2, v1

    move-object v1, v0

    .line 132
    :goto_9d
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 137
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 139
    const-string v3, "div.read_list-story-item"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    const-string v3, "select(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 167
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 176
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_bb
    :goto_bb
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_112

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 175
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 140
    const-string v5, ".item_thumb a"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_d1

    goto :goto_10c

    :cond_d1
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 141
    const-string v7, ".item_thumb img"

    invoke-virtual {v4, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_e2

    const-string v6, "src"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 142
    :cond_e2
    const-string v4, "title"

    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, ""

    if-nez v4, :cond_ee

    move-object v9, v7

    goto :goto_ef

    :cond_ee
    move-object v9, v4

    .line 143
    :goto_ef
    const-string v4, "href"

    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_f9

    move-object v10, v7

    goto :goto_fa

    :cond_f9
    move-object v10, v4

    .line 145
    :goto_fa
    move-object v8, v1

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v4, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;

    invoke-direct {v4, v1, v6}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;)V

    move-object v12, v4

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_10c
    if-eqz v6, :cond_bb

    .line 175
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_bb

    .line 179
    :cond_112
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelTranslationsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider"
    f = "LightNovelTranslationsProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x4b,
        0x54,
        0x70
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "document",
        "title",
        "author",
        "cover",
        "statusText"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$3)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LightNovelTranslationsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$load$3"
    f = "LightNovelTranslationsProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $status:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$author:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$cover:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$synopsis:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$status:Ljava/lang/String;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$author:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$cover:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$synopsis:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$status:Ljava/lang/String;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 112
    iget v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->label:I

    if-nez v0, :cond_2f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 113
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 115
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 116
    check-cast p1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$load$3;->$status:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 117
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 112
    :cond_2f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.C00961 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelTranslationsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider"
    f = "LightNovelTranslationsProvider.kt"
    i = {}
    l = {
        0x7a
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.C00971 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelTranslationsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider"
    f = "LightNovelTranslationsProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x39
    }
    m = "loadMainPage"
    n = {
        "this",
        "mainCategory",
        "tag",
        "novels",
        "url",
        "i"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider.C00981 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "LightNovelTranslationsProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.LightNovelTranslationsProvider"
    f = "LightNovelTranslationsProvider.kt"
    i = {
        0x0
    }
    l = {
        0x88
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadMainPage$2$1 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$loadMainPage$2$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelTranslationsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $img:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;->$img:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 64
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$loadMainPage$2$1;->$img:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$search$2$1 (com.lagradost.quicknovel.providers.LightNovelTranslationsProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "LightNovelTranslationsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $img:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;->$img:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 145
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LightNovelTranslationsProvider$search$2$1;->$img:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
