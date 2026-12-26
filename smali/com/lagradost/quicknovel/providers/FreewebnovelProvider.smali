###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider (com.lagradost.quicknovel.providers.FreewebnovelProvider)
.class public final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;
.super Lcom/lagradost/quicknovel/providers/LibReadProvider;
.source "FreeWebNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFreeWebNovelProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FreeWebNovelProvider.kt\ncom/lagradost/quicknovel/providers/FreewebnovelProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,157:1\n1603#2,9:158\n1855#2:167\n1856#2:170\n1612#2:171\n1655#2,8:172\n1#3:168\n1#3:169\n*S KotlinDebug\n*F\n+ 1 FreeWebNovelProvider.kt\ncom/lagradost/quicknovel/providers/FreewebnovelProvider\n*L\n53#1:158,9\n53#1:167\n53#1:170\n53#1:171\n64#1:172,8\n53#1:169\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\n\n\u0002\u0010\t\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010&\u001a\u0004\u0018\u00010\u00162\u0006\u0010\'\u001a\u00020\u0016H\u0096@\u00a2\u0006\u0002\u0010(J4\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u000e2\u0008\u0010,\u001a\u0004\u0018\u00010\u00162\u0008\u0010-\u001a\u0004\u0018\u00010\u00162\u0008\u0010.\u001a\u0004\u0018\u00010\u0016H\u0096@\u00a2\u0006\u0002\u0010/J\u001c\u00100\u001a\u0008\u0012\u0004\u0012\u0002010\u00142\u0006\u00102\u001a\u00020\u0016H\u0096@\u00a2\u0006\u0002\u0010(R\u001d\u0010\u0003\u001a\u0004\u0018\u00010\u00048BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0007\u0010\u0008\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00160\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0014\u0010\u0019\u001a\u00020\u0016X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0014\u0010\u001c\u001a\u00020\u0016X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001bR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u00160\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018R\u0014\u0010 \u001a\u00020!X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010#R\u0014\u0010$\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010\u000c\u00a8\u00063"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;",
        "Lcom/lagradost/quicknovel/providers/LibReadProvider;",
        "()V",
        "fwnRegex",
        "Lkotlin/text/Regex;",
        "getFwnRegex",
        "()Lkotlin/text/Regex;",
        "fwnRegex$delegate",
        "Lkotlin/Lazy;",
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
        "rateLimitTime",
        "",
        "getRateLimitTime",
        "()J",
        "removeHtml",
        "getRemoveHtml",
        "loadHtml",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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
.field private final fwnRegex$delegate:Lkotlin/Lazy;

.field private final hasMainPage:Z

.field private final iconBackgroundId:I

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

.field private final rateLimitTime:J

.field private final removeHtml:Z


# direct methods
.method public constructor <init>()V
    .registers 7

    .line 15
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/LibReadProvider;-><init>()V

    .line 16
    const-string v0, "FreeWebNovel"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->name:Ljava/lang/String;

    .line 17
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_freewebnovel:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->iconId:I

    .line 18
    const-string v0, "https://freewebnovel.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->hasMainPage:Z

    .line 20
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->iconBackgroundId:I

    .line 21
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->removeHtml:Z

    const-wide/16 v1, 0x320

    .line 22
    iput-wide v1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->rateLimitTime:J

    const/4 v1, 0x2

    .line 25
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "All"

    const-string v4, ""

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 26
    const-string v3, "Completed"

    const-string v5, "completed"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 24
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->mainCategories:Ljava/util/List;

    const/4 v2, 0x3

    .line 30
    new-array v2, v2, [Lkotlin/Pair;

    const-string v3, "Latest Release"

    const-string v5, "latest-release"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 31
    const-string v3, "Latest Novels"

    const-string v4, "latest-novel"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 32
    const-string v0, "Most Popular"

    const-string v3, "most-popular"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v1

    .line 29
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->orderBys:Ljava/util/List;

    .line 126
    sget-object v0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->fwnRegex$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private final getFwnRegex()Lkotlin/text/Regex;
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->fwnRegex$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 19
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 20
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 17
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->iconId:I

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

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->name:Ljava/lang/String;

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

    .line 29
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public getRateLimitTime()J
    .registers 3

    .line 22
    iget-wide v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->rateLimitTime:J

    return-wide v0
.end method

.method public getRemoveHtml()Z
    .registers 2

    .line 21
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->removeHtml:Z

    return v0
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 134
    iget v3, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_66

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 135
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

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

    .line 134
    :goto_66
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 138
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    const/4 v8, 0x0

    .line 139
    const-string v4, "New novel chapters are published on Freewebnovel.com."

    const-string v5, ""

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x4

    const/4 v14, 0x0

    .line 140
    const-string v10, "The source of this content is Freewebn\u1d0fvel.com."

    const-string v11, ""

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 141
    const-string v4, "\u261e We are moving Freewebnovel.com to Libread.com, Please visit libread.com for more chapters! \u261c"

    const-string v5, ""

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 143
    const-string v3, "div.txt>.notice-text"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_99

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->remove()V

    .line 144
    :cond_99
    const-string v3, "div.txt"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a7

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    goto :goto_a8

    :cond_a7
    move-object v1, v3

    :goto_a8
    if-nez v1, :cond_ab

    return-object v3

    .line 145
    :cond_ab
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getFwnRegex()Lkotlin/text/Regex;

    move-result-object v2

    if-eqz v2, :cond_ba

    .line 148
    :try_start_b1
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_ba} :catch_ba

    :catch_ba
    :cond_ba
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

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    instance-of v6, v5, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;

    if-eqz v6, :cond_20

    move-object v6, v5

    check-cast v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;

    iget v7, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    const/high16 v8, -0x80000000

    and-int/2addr v7, v8

    if-eqz v7, :cond_20

    iget v5, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    sub-int/2addr v5, v8

    iput v5, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    goto :goto_25

    :cond_20
    new-instance v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;

    invoke-direct {v6, v0, v5}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_25
    iget-object v5, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    .line 35
    iget v7, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    const/4 v15, 0x1

    const/16 v24, 0x0

    if-eqz v7, :cond_4a

    if-ne v7, v15, :cond_42

    iget-object v1, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move v3, v15

    goto/16 :goto_152

    :cond_42
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4a
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 41
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    const-string v7, "All"

    const-string v9, "none"

    const-string v10, "null"

    if-eqz v5, :cond_75

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_5f

    goto :goto_75

    :cond_5f
    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_75

    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_75

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_72

    goto :goto_75

    :cond_72
    move-object/from16 v16, v4

    goto :goto_77

    :cond_75
    :goto_75
    move-object/from16 v16, v24

    .line 42
    :goto_77
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, "/"

    if-eqz v4, :cond_aa

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_85

    goto :goto_aa

    :cond_85
    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_aa

    invoke-static {v2, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_aa

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    goto :goto_aa

    :cond_98
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_ac

    :cond_aa
    :goto_aa
    const-string v2, ""

    .line 43
    :goto_ac
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_c4

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b8

    goto :goto_c4

    :cond_b8
    invoke-static {v3, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c4

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c6

    :cond_c4
    :goto_c4
    const-string v3, "latest-release"

    :cond_c6
    if-nez v16, :cond_f0

    .line 46
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "/sort/"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_125

    .line 48
    :cond_f0
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    const/16 v20, 0x4

    const/16 v21, 0x0

    const-string v17, " "

    const-string v18, "+"

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/genre/"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 51
    :goto_125
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v7

    iput-object v0, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v15, v6, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v2, 0x0

    move v3, v15

    move-object v15, v2

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0xffe

    const/16 v23, 0x0

    move-object v2, v8

    move-object v8, v1

    move-object/from16 v21, v6

    invoke-static/range {v7 .. v23}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v2, :cond_151

    return-object v2

    :cond_151
    move-object v2, v0

    :goto_152
    check-cast v5, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v5}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 52
    const-string v5, "div.ul-list1 > div.li-row, div.li-row"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    .line 53
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 158
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 167
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_16e
    :goto_16e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1fa

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 166
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 54
    const-string v7, "h3.tit > a, .tit > a, h3 > a"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-nez v7, :cond_186

    :goto_182
    move-object/from16 v6, v24

    goto/16 :goto_1f3

    :cond_186
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 55
    const-string v8, "title"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    xor-int/2addr v9, v3

    if-eqz v9, :cond_19d

    goto :goto_19f

    :cond_19d
    move-object/from16 v8, v24

    :goto_19f
    if-nez v8, :cond_1c3

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v9, "text(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-lez v9, :cond_1be

    goto :goto_1c0

    :cond_1be
    move-object/from16 v8, v24

    :goto_1c0
    if-nez v8, :cond_1c3

    goto :goto_182

    :cond_1c3
    move-object v10, v8

    .line 56
    const-string v8, "href"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    xor-int/2addr v8, v3

    if-eqz v8, :cond_1d8

    goto :goto_1da

    :cond_1d8
    move-object/from16 v7, v24

    :goto_1da
    if-nez v7, :cond_1dd

    goto :goto_182

    .line 57
    :cond_1dd
    move-object v9, v2

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    .line 59
    invoke-static {v9, v7}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 57
    new-instance v7, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v7, v2, v6}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lorg/jsoup/nodes/Element;)V

    move-object v13, v7

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_1f3
    if-eqz v6, :cond_16e

    .line 166
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_16e

    .line 171
    :cond_1fa
    check-cast v5, Ljava/util/List;

    .line 158
    check-cast v5, Ljava/lang/Iterable;

    .line 172
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 173
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 174
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_20c
    :goto_20c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_227

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 175
    move-object v6, v5

    check-cast v6, Lcom/lagradost/quicknovel/SearchResponse;

    .line 64
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 176
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_20c

    .line 177
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20c

    .line 179
    :cond_227
    check-cast v3, Ljava/util/List;

    .line 66
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v3}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 35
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 69
    iget v4, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    const-string v5, "/"

    const-string v15, "Referer"

    const-string v13, "Mozilla/5.0 (Windows NT 10.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/90.0.4430.93 Safari/537.36"

    const-string v14, "User-Agent"

    const/16 v21, 0x0

    const/4 v12, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x1

    if-eqz v4, :cond_7f

    if-eq v4, v9, :cond_4f

    if-ne v4, v10, :cond_47

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/functions/Function1;

    :try_start_42
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_21f

    goto/16 :goto_20d

    :cond_47
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4f
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    :try_start_5b
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_6f

    move-object/from16 v24, v1

    move-object v1, v4

    move-object/from16 v31, v5

    move/from16 v23, v9

    move-object/from16 v28, v13

    move-object/from16 v29, v14

    move-object/from16 v30, v15

    move-object v4, v2

    move-object v2, v6

    goto/16 :goto_13d

    :catch_6f
    move-object/from16 v24, v1

    move-object v1, v4

    move-object/from16 v31, v5

    move-object v2, v6

    move/from16 v23, v9

    move-object/from16 v28, v13

    move-object/from16 v29, v14

    move-object/from16 v30, v15

    goto/16 :goto_154

    :cond_7f
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 70
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "encode(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v26, 0x4

    const/16 v27, 0x0

    const-string v23, "%20"

    const-string v24, "+"

    const/16 v25, 0x0

    move-object/from16 v22, v2

    invoke-static/range {v22 .. v27}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 72
    new-instance v4, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;

    invoke-direct {v4, v0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;)V

    check-cast v4, Lkotlin/jvm/functions/Function1;

    .line 93
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/search?keyword="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 95
    :try_start_c8
    sget-object v7, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v18

    .line 98
    new-array v7, v12, [Lkotlin/Pair;

    invoke-static {v14, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v21

    .line 99
    const-string v8, "Accept"

    const-string v11, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-static {v8, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v9

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v15, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v10

    .line 97
    invoke-static {v7}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v22

    .line 95
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$1:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$2:Ljava/lang/Object;

    iput v9, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_107} :catch_146

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    move/from16 v23, v9

    move-object v9, v11

    const/4 v11, 0x0

    move v10, v11

    const/16 v16, 0x0

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v28, v13

    move-object/from16 v29, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v30, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v24, v4

    move-object/from16 v4, v18

    move-object/from16 v31, v5

    move-object v5, v2

    move-object v2, v6

    move-object/from16 v6, v22

    move-object/from16 v18, v3

    :try_start_135
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_139
    .catch Ljava/lang/Exception; {:try_start_135 .. :try_end_139} :catch_153

    if-ne v4, v2, :cond_13c

    return-object v2

    :cond_13c
    move-object v7, v0

    .line 69
    :goto_13d
    :try_start_13d
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 102
    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v11
    :try_end_143
    .catch Ljava/lang/Exception; {:try_start_13d .. :try_end_143} :catch_154

    move-object/from16 v10, v24

    goto :goto_157

    :catch_146
    move-object/from16 v24, v4

    move-object/from16 v31, v5

    move-object v2, v6

    move/from16 v23, v9

    move-object/from16 v28, v13

    move-object/from16 v29, v14

    move-object/from16 v30, v15

    :catch_153
    move-object v7, v0

    :catch_154
    :goto_154
    move-object/from16 v10, v24

    const/4 v11, 0x0

    :goto_157
    if-eqz v11, :cond_161

    .line 105
    invoke-interface {v10, v11}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-nez v4, :cond_165

    :cond_161
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :cond_165
    move-object v6, v4

    .line 108
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_221

    .line 110
    :try_start_16c
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 111
    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/search/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x3

    .line 113
    new-array v8, v8, [Lkotlin/Pair;

    move-object/from16 v9, v28

    move-object/from16 v11, v29

    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v8, v21

    .line 114
    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v9, v31

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v9, v30

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v8, v23

    .line 115
    const-string v7, "Content-Type"

    const-string v9, "application/x-www-form-urlencoded"

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v9, 0x2

    aput-object v7, v8, v9

    .line 112
    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v22

    .line 117
    const-string v7, "searchkey"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 110
    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$0:Ljava/lang/Object;

    iput-object v6, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$1:Ljava/lang/Object;

    const/4 v7, 0x0

    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->L$2:Ljava/lang/Object;

    iput v9, v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I
    :try_end_1e1
    .catch Ljava/lang/Exception; {:try_start_16c .. :try_end_1e1} :catch_21b

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xffdc

    const/16 v24, 0x0

    move-object/from16 v25, v6

    move-object/from16 v6, v22

    move-object/from16 v26, v10

    move-object v10, v1

    move-object/from16 v22, v3

    :try_start_201
    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_205
    .catch Ljava/lang/Exception; {:try_start_201 .. :try_end_205} :catch_21d

    if-ne v1, v2, :cond_208

    return-object v2

    :cond_208
    move-object v2, v1

    move-object/from16 v1, v25

    move-object/from16 v3, v26

    .line 69
    :goto_20d
    :try_start_20d
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 118
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 119
    invoke-interface {v3, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/util/List;
    :try_end_21a
    .catch Ljava/lang/Exception; {:try_start_20d .. :try_end_21a} :catch_21f

    goto :goto_223

    :catch_21b
    move-object/from16 v25, v6

    :catch_21d
    move-object/from16 v1, v25

    :catch_21f
    move-object v6, v1

    goto :goto_223

    :cond_221
    move-object/from16 v25, v6

    :goto_223
    return-object v6
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.FreewebnovelProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FreeWebNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FreewebnovelProvider"
    f = "FreeWebNovelProvider.kt"
    i = {
        0x0
    }
    l = {
        0x87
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider.C00681 (com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FreeWebNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FreewebnovelProvider"
    f = "FreeWebNovelProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x33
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider.C00691 (com.lagradost.quicknovel.providers.FreewebnovelProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "FreeWebNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.FreewebnovelProvider"
    f = "FreeWebNovelProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x5f,
        0x6e
    }
    m = "search"
    n = {
        "this",
        "query",
        "parseResults",
        "parseResults",
        "results"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider$fwnRegex$2 (com.lagradost.quicknovel.providers.FreewebnovelProvider$fwnRegex$2)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;
.super Lkotlin/jvm/internal/Lambda;
.source "FreeWebNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/text/Regex;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/text/Regex;",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 126
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$fwnRegex$2;->invoke()Lkotlin/text/Regex;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/text/Regex;
    .registers 4

    .line 127
    :try_start_0
    new-instance v0, Lkotlin/text/Regex;

    .line 128
    const-string v1, "(?:\ud835\udc1f|\u1d6e|\ud835\udc53|\ud835\udc87|\ud835\udcbb|\ud835\udcef|\ud835\udd23|\ud835\udd57|\ud835\uddbf|\ud835\uddf3|\ud835\ude5b|<ctrl42>(?:\ud835\ude9b|\uab47|\u18f4|\u213e|\ud835\udeaa|\ud835\udee4|\ud835\udf1e|\ud835\udf58|\ud835\udf92|\u2c84|\u0413|\u13b1|\u14a5|\uab48|\u2c85|\uab81|\u24e1|\uff52|\u0155|\u1e59|\u0159|\u0211|\u0213|\u1e5b|\u1e5d|\u0157|\u0433|\u0550|\u027e|\u196c|\u1e5f|\u024d|\u02b3|\u24ad|\u027c|\u0453|\u1d26|\u1d89|\ud835\udc2b|\ud835\udc5f|\ud835\udc93|\ud835\udcc7|repr|\ud835\udcfb|\ud835\udd2f|\ud835\udd63|<ctrl42>)(?:\u0259|\u04d9|\u2147|\uab32|\ua793|\u22f4|\ud835\udec6|\ud835\udedc|\ud835\udf00|\ud835\udf16|\ud835\udf3a|\ud835\udf50|\ud835\udf74|\ud835\udf8a|\ud835\udfae|\ud835\udfc4|\u2c89|\uab9b|\ud801\udc29|\ua792|\u2c88|\u2377|\ud835\udc52|\ud835\udcee|\ud835\udd56|<ctrl42>)+(?:\ud835\udc30|\ua761|\ud835\udc64|\ud835\udc98|<ctrl42>)(?:\u0259|\u04d9|\u2147|<ctrl42>)(?:\uab9f|\u13cf|\ud835\udc1b|<ctrl42>)(?:\u0578|\u057c|\u05d7|<ctrl42>)(?:\u0c02|\u0c02|\u0d02|<ctrl42>)(?:\u2228|\u2304|[|]<ctrl42>)(?:\u0259|\u04d9|\u2147|<ctrl42>)(?:\u24db|\uff4c|<ctrl42>)(?:.?(?:\ud835\udf4c|\uff43|<ctrl42>)(?:\u0c02|\u0c02|<ctrl42>)(?:\u20a5|\u1d6f|<ctrl42>))?"

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    const/4 v0, 0x0

    :goto_b
    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.FreewebnovelProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FreeWebNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 57
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 6

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "div.pic > a > img, div.pic img, img"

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

    .line 62
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v1, "div.item"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v1, "select(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_47

    const-string v1, "> div > a, a"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_47

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    :cond_47
    invoke-virtual {p1, v2}, Lcom/lagradost/quicknovel/SearchResponse;->setLatestChapter(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1 (com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FreeWebNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lorg/jsoup/nodes/Document;",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFreeWebNovelProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FreeWebNovelProvider.kt\ncom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,157:1\n1603#2,9:158\n1855#2:167\n1856#2:170\n1612#2:171\n1655#2,8:172\n1#3:168\n1#3:169\n*S KotlinDebug\n*F\n+ 1 FreeWebNovelProvider.kt\ncom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1\n*L\n74#1:158,9\n74#1:167\n74#1:170\n74#1:171\n89#1:172,8\n74#1:169\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "document",
        "Lorg/jsoup/nodes/Document;",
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
.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 72
    check-cast p1, Lorg/jsoup/nodes/Document;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;->invoke(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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

    const-string v0, "document"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    const-string v0, "div.li-row > div.li > div.con, div.li-row, div.ul-list1 > div.li-row"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    .line 74
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    .line 158
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 167
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1d
    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 166
    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 75
    const-string v3, "div.txt > h3.tit > a, h3.tit > a, h3 > a"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_34

    goto/16 :goto_c1

    :cond_34
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 76
    const-string v5, "title"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object v5, v4

    :goto_4d
    if-nez v5, :cond_70

    .line 77
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    const-string v6, "text(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_6c

    goto :goto_6d

    :cond_6c
    move-object v5, v4

    :goto_6d
    if-nez v5, :cond_70

    goto :goto_c1

    :cond_70
    move-object v7, v5

    .line 79
    const-string v5, "href"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_86

    goto :goto_87

    :cond_86
    move-object v3, v4

    :goto_87
    if-nez v3, :cond_8a

    goto :goto_c1

    .line 81
    :cond_8a
    const-string v5, "div.pic img, div.pic > a > img, img"

    invoke-virtual {v2, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_ab

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 82
    const-string v4, "data-src"

    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_a9

    const-string v4, "src"

    invoke-virtual {v5, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_a9
    check-cast v4, Ljava/lang/String;

    .line 85
    :cond_ab
    move-object v6, v0

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v6, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v3, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;

    invoke-direct {v3, v0, v4, v2}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;-><init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Ljava/lang/String;Lorg/jsoup/nodes/Element;)V

    move-object v10, v3

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    :goto_c1
    if-eqz v4, :cond_1d

    .line 166
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1d

    .line 171
    :cond_c8
    check-cast v1, Ljava/util/List;

    .line 158
    check-cast v1, Ljava/lang/Iterable;

    .line 172
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 174
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_da
    :goto_da
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 175
    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/SearchResponse;

    .line 89
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/SearchResponse;->getUrl()Ljava/lang/String;

    move-result-object v3

    .line 176
    invoke-virtual {p1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_da

    .line 177
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_da

    .line 179
    :cond_f5
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1$1$1 (com.lagradost.quicknovel.providers.FreewebnovelProvider$search$parseResults$1$1$1)
.class final Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "FreeWebNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1;->invoke(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;Ljava/lang/String;Lorg/jsoup/nodes/Element;)V
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->$poster:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 85
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/FreewebnovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->$poster:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FreewebnovelProvider$search$parseResults$1$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v1, "div.item"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v1, "select(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/List;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/jsoup/nodes/Element;

    if-eqz v0, :cond_37

    const-string v1, "> div > a, a"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    :goto_38
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setLatestChapter(Ljava/lang/String;)V

    return-void
.end method
