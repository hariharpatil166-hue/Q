###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider (com.lagradost.quicknovel.providers.StandardEbooksProvider)
.class public final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStandardEbooksProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,288:1\n1603#2,9:289\n1855#2:298\n1856#2:301\n1612#2:302\n1603#2,9:303\n1855#2:312\n288#2,2:313\n288#2,2:315\n1856#2:318\n1612#2:319\n288#2,2:320\n288#2,2:322\n1549#2:324\n1620#2,3:325\n1603#2,9:328\n1855#2:337\n1856#2:339\n1612#2:340\n1045#2:341\n1549#2:342\n1620#2,3:343\n1655#2,8:346\n288#2,2:354\n288#2,2:356\n1603#2,9:358\n1855#2:367\n1856#2:369\n1612#2:370\n1045#2:371\n1549#2:372\n1620#2,3:373\n1655#2,8:376\n1#3:299\n1#3:300\n1#3:317\n1#3:338\n1#3:368\n*S KotlinDebug\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider\n*L\n102#1:289,9\n102#1:298\n102#1:301\n102#1:302\n132#1:303,9\n132#1:312\n138#1:313,2\n143#1:315,2\n132#1:318\n132#1:319\n174#1:320,2\n183#1:322,2\n187#1:324\n187#1:325,3\n191#1:328,9\n191#1:337\n191#1:339\n191#1:340\n217#1:341\n219#1:342\n219#1:343,3\n220#1:346,8\n237#1:354,2\n245#1:356,2\n251#1:358,9\n251#1:367\n251#1:369\n251#1:370\n272#1:371\n274#1:372\n274#1:373,3\n275#1:376,8\n102#1:300\n132#1:317\n191#1:338\n251#1:368\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\u001cJ\u0018\u0010\u001d\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@\u00a2\u0006\u0002\u0010\u001cJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001b\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\u001cJ4\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u000c2\u0008\u0010\"\u001a\u0004\u0018\u00010\u00052\u0008\u0010#\u001a\u0004\u0018\u00010\u00052\u0008\u0010$\u001a\u0004\u0018\u00010\u0005H\u0096@\u00a2\u0006\u0002\u0010%J\u001c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\'0\u00152\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@\u00a2\u0006\u0002\u0010\u001cJ\u001c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\'0\u00152\u0006\u0010\u001b\u001a\u00020\u0005H\u0082@\u00a2\u0006\u0002\u0010\u001cJ\u001e\u0010)\u001a\n\u0012\u0004\u0012\u00020\'\u0018\u00010\u00152\u0006\u0010*\u001a\u00020\u0005H\u0096@\u00a2\u0006\u0002\u0010\u001cR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u0007X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u00020\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0014\u0010\u0012\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0011R&\u0010\u0014\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u00160\u0015X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\u00a8\u0006+"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "browserHeaders",
        "",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "headers",
        "iconId",
        "",
        "getIconId",
        "()Ljava/lang/Integer;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
        "tags",
        "",
        "Lkotlin/Pair;",
        "getTags",
        "()Ljava/util/List;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadFromHtmlFallback",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseStandardEbooksHtml",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "parseStandardEbooksOpds",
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
.field private final browserHeaders:Ljava/util/Map;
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

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;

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
    .registers 5

    .line 26
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 27
    const-string v0, "Standard Ebooks"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->name:Ljava/lang/String;

    .line 28
    const-string v0, "https://standardebooks.org"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->hasMainPage:Z

    .line 30
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_placeholder:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->iconId:I

    const/4 v1, 0x2

    .line 33
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 34
    const-string v2, "New Releases"

    const-string v3, "feeds/opds/new-releases"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 32
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->tags:Ljava/util/List;

    .line 37
    const-string v0, "EpistemeReader/1.0 (Android)"

    const-string v1, "User-Agent"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->headers:Ljava/util/Map;

    .line 38
    const-string v0, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->browserHeaders:Ljava/util/Map;

    return-void
.end method

.method public static final synthetic access$loadFromHtmlFallback(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseStandardEbooksHtml(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseStandardEbooksOpds(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksOpds(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 234
    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    const/4 v14, 0x1

    const/4 v12, 0x2

    if-eqz v3, :cond_49

    if-eq v3, v14, :cond_3a

    if-ne v3, v12, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_404

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v3

    move-object v5, v4

    move-object v12, v15

    goto :goto_9b

    :cond_49
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 235
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/feeds/opds/new-releases"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->headers:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$1:Ljava/lang/Object;

    iput v14, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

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

    move-object/from16 v21, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v21

    if-ne v3, v12, :cond_98

    return-object v12

    :cond_98
    move-object v5, v0

    move-object v9, v1

    move-object v1, v3

    .line 234
    :goto_9b
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 236
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lorg/jsoup/parser/Parser;->xmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v3

    const-string v4, ""

    invoke-static {v1, v4, v3}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 237
    const-string v3, "entry"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 354
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_bc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v14, 0x0

    const/4 v10, 0x0

    if-eqz v6, :cond_10b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lorg/jsoup/nodes/Element;

    .line 238
    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_e8

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_e8

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_e9

    :cond_e8
    move-object v7, v4

    .line 239
    :cond_e9
    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_109

    const/4 v8, 0x1

    new-array v11, v8, [C

    const/16 v13, 0x2f

    aput-char v13, v11, v14

    invoke-static {v7, v11}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v7

    new-array v11, v8, [C

    aput-char v13, v11, v14

    invoke-static {v9, v11}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_bc

    goto :goto_10d

    :cond_109
    const/4 v8, 0x1

    goto :goto_10d

    :cond_10b
    const/4 v8, 0x1

    move-object v6, v10

    .line 237
    :goto_10d
    check-cast v6, Lorg/jsoup/nodes/Element;

    if-nez v6, :cond_112

    return-object v10

    .line 242
    :cond_112
    const-string v1, "title"

    invoke-virtual {v6, v1}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_12c

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_12c

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_12e

    :cond_12c
    const-string v1, "Unknown Book"

    .line 243
    :cond_12e
    const-string v7, "author name"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_13b

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    goto :goto_13c

    :cond_13b
    move-object v7, v10

    .line 244
    :goto_13c
    const-string v11, "summary"

    invoke-virtual {v6, v11}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v11

    if-eqz v11, :cond_155

    invoke-virtual {v11}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_155

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_156

    :cond_155
    move-object v11, v10

    .line 245
    :goto_156
    const-string v13, "link"

    invoke-virtual {v6, v13}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v15

    invoke-static {v15, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Ljava/lang/Iterable;

    .line 356
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_165
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-string v8, "rel"

    if-eqz v16, :cond_1b9

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, Lorg/jsoup/nodes/Element;

    .line 246
    invoke-virtual {v10, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v0, "attr(...)"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/lang/CharSequence;

    const-string v17, "image"

    move-object/from16 v18, v4

    move-object/from16 v4, v17

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v19, v9

    move-object/from16 v21, v12

    move-object/from16 v17, v15

    const/4 v9, 0x0

    const/4 v12, 0x2

    const/4 v15, 0x0

    invoke-static {v14, v4, v15, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ab

    invoke-virtual {v10, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    const-string v0, "thumbnail"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v4, v0, v15, v12, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ab

    goto :goto_1c2

    :cond_1ab
    move-object/from16 v0, p0

    move-object/from16 v15, v17

    move-object/from16 v4, v18

    move-object/from16 v9, v19

    move-object/from16 v12, v21

    const/4 v8, 0x1

    const/4 v10, 0x0

    const/4 v14, 0x0

    goto :goto_165

    :cond_1b9
    move-object/from16 v18, v4

    move-object/from16 v19, v9

    move-object/from16 v21, v12

    const/4 v12, 0x2

    const/16 v16, 0x0

    .line 245
    :goto_1c2
    move-object/from16 v0, v16

    check-cast v0, Lorg/jsoup/nodes/Element;

    .line 247
    const-string v4, "href"

    if-eqz v0, :cond_1cf

    invoke-virtual {v0, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1d0

    :cond_1cf
    const/4 v0, 0x0

    .line 251
    :goto_1d0
    invoke-virtual {v6, v13}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Iterable;

    .line 358
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 367
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1e4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_34c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 366
    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 252
    invoke-virtual {v9, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 253
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v10, Ljava/lang/CharSequence;

    const-string v13, "acquisition"

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v14, 0x1

    invoke-static {v10, v13, v14}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_213

    :goto_204
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v17, v4

    move-object/from16 v20, v6

    move-object/from16 v22, v8

    const/4 v2, 0x0

    const/4 v6, 0x1

    :goto_210
    const/4 v8, 0x0

    goto/16 :goto_33b

    .line 254
    :cond_213
    invoke-virtual {v9, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v10

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-lez v13, :cond_224

    goto :goto_225

    :cond_224
    const/4 v10, 0x0

    :goto_225
    if-nez v10, :cond_228

    goto :goto_204

    .line 255
    :cond_228
    const-string v13, "type"

    invoke-virtual {v9, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_233

    move-object/from16 v9, v18

    goto :goto_236

    :cond_233
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 256
    :goto_236
    move-object v13, v9

    check-cast v13, Ljava/lang/CharSequence;

    const-string v14, "xhtml"

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v15, 0x1

    invoke-static {v13, v14, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-eqz v14, :cond_251

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v17, v4

    move-object/from16 v20, v6

    move-object/from16 v22, v8

    move v6, v15

    const/4 v2, 0x0

    goto :goto_210

    .line 257
    :cond_251
    const-string v14, "epub"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v13, v14, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    const-string v16, "kepub"

    if-nez v14, :cond_26a

    move-object/from16 v14, v16

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v13, v14, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v14

    if-eqz v14, :cond_268

    goto :goto_26a

    :cond_268
    const/4 v14, 0x0

    goto :goto_26b

    :cond_26a
    :goto_26a
    const/4 v14, 0x1

    .line 259
    :goto_26b
    const-string v15, "advanced"

    if-eqz v14, :cond_291

    move-object/from16 v17, v4

    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v20, v6

    move-object v6, v15

    check-cast v6, Ljava/lang/CharSequence;

    move-object/from16 v23, v1

    move-object/from16 v22, v8

    const/4 v1, 0x0

    const/4 v8, 0x0

    invoke-static {v4, v6, v8, v12, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29b

    move-object/from16 v6, v16

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v8, v12, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_29b

    move v1, v8

    goto :goto_2ba

    :cond_291
    move-object/from16 v23, v1

    move-object/from16 v17, v4

    move-object/from16 v20, v6

    move-object/from16 v22, v8

    const/4 v1, 0x0

    const/4 v8, 0x0

    :cond_29b
    if-eqz v14, :cond_2ab

    .line 260
    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    move-object v6, v15

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v8, v12, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2ab

    const/4 v1, 0x1

    goto :goto_2ba

    .line 261
    :cond_2ab
    move-object/from16 v1, v16

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    invoke-static {v13, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_2b8

    move v1, v12

    goto :goto_2ba

    :cond_2b8
    const/16 v1, 0x32

    :goto_2ba
    if-eqz v14, :cond_2da

    .line 265
    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    move-object v6, v15

    check-cast v6, Ljava/lang/CharSequence;

    move-object/from16 v24, v2

    const/4 v2, 0x0

    const/4 v8, 0x0

    invoke-static {v4, v6, v8, v12, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2de

    move-object/from16 v6, v16

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v4, v6, v8, v12, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2de

    const-string v4, "EPUB"

    const/4 v6, 0x1

    goto :goto_32f

    :cond_2da
    move-object/from16 v24, v2

    const/4 v2, 0x0

    const/4 v8, 0x0

    .line 266
    :cond_2de
    move-object v4, v10

    check-cast v4, Ljava/lang/CharSequence;

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v4, v15, v8, v12, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2ef

    if-eqz v14, :cond_2ef

    const-string v4, "EPUB (Advanced)"

    const/4 v6, 0x1

    goto :goto_2fc

    .line 267
    :cond_2ef
    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    invoke-static {v13, v2, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_2fe

    const-string v4, "EPUB (Kobo)"

    :goto_2fc
    const/4 v8, 0x0

    goto :goto_32f

    .line 268
    :cond_2fe
    const-string v2, ".azw3"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v8, 0x0

    const/4 v13, 0x0

    invoke-static {v4, v2, v8, v12, v13}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30d

    const-string v4, "AZW3 (Kindle)"

    goto :goto_32f

    .line 269
    :cond_30d
    const-string v2, "/"

    invoke-static {v9, v2, v13, v12, v13}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "toUpperCase(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_328

    goto :goto_329

    :cond_328
    const/4 v2, 0x0

    :goto_329
    if-nez v2, :cond_32e

    const-string v4, "Download"

    goto :goto_32f

    :cond_32e
    move-object v4, v2

    .line 271
    :goto_32f
    new-instance v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    move-object v9, v5

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v9, v10}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v1, v4, v9}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :goto_33b
    if-eqz v2, :cond_340

    .line 366
    invoke-interface {v3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_340
    move-object/from16 v4, v17

    move-object/from16 v6, v20

    move-object/from16 v8, v22

    move-object/from16 v1, v23

    move-object/from16 v2, v24

    goto/16 :goto_1e4

    :cond_34c
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    .line 370
    check-cast v3, Ljava/util/List;

    .line 358
    check-cast v3, Ljava/lang/Iterable;

    .line 371
    new-instance v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v3, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 274
    check-cast v1, Ljava/lang/Iterable;

    .line 372
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 373
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_372
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 374
    check-cast v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    .line 274
    new-instance v4, Lcom/lagradost/quicknovel/DownloadLink;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->getHref()Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->getName()Ljava/lang/String;

    move-result-object v27

    const/16 v34, 0x7c

    const/16 v35, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v32, 0x0

    move-object/from16 v25, v4

    invoke-direct/range {v25 .. v35}, Lcom/lagradost/quicknovel/DownloadLink;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 374
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_372

    .line 375
    :cond_39f
    check-cast v2, Ljava/util/List;

    .line 372
    check-cast v2, Ljava/lang/Iterable;

    .line 376
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 377
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 378
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3b1
    :goto_3b1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3cc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 379
    move-object v6, v4

    check-cast v6, Lcom/lagradost/quicknovel/DownloadLink;

    .line 275
    invoke-virtual {v6}, Lcom/lagradost/quicknovel/DownloadLink;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 380
    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3b1

    .line 381
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b1

    .line 383
    :cond_3cc
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 276
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3d7

    const/4 v2, 0x0

    return-object v2

    .line 278
    :cond_3d7
    move-object v2, v5

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v9, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;

    const/4 v8, 0x0

    move-object v3, v9

    move-object v4, v7

    move-object v6, v0

    move-object v7, v11

    invoke-direct/range {v3 .. v8}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v9

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object/from16 v0, v24

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->L$1:Ljava/lang/Object;

    iput v12, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v2

    move-object/from16 v4, v23

    move-object/from16 v5, v19

    move-object v6, v1

    move-object v9, v0

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newEpubResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v0, v21

    if-ne v1, v0, :cond_404

    return-object v0

    :cond_404
    :goto_404
    return-object v1
.end method

.method private final parseStandardEbooksHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 98
    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    const/4 v6, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v6, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_67

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 99
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->browserHeaders:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->L$0:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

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

    const/16 v18, 0xffc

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

    .line 98
    :goto_67
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 100
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 102
    const-string v3, "ol.ebooks-list li[about]"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 289
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 298
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_89
    :goto_89
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_fd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 297
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 103
    const-string v5, "about"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_a9

    goto :goto_aa

    :cond_a9
    move-object v5, v7

    :goto_aa
    if-nez v5, :cond_ad

    goto :goto_f7

    .line 104
    :cond_ad
    const-string v6, "p a[property=\'schema:name\']"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-nez v6, :cond_bb

    const-string v6, "p a"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    :cond_bb
    if-eqz v6, :cond_f7

    .line 105
    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_f7

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_d3

    goto :goto_f7

    .line 106
    :cond_d3
    const-string v6, "img[src*=images/covers]"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_e1

    const-string v6, "src"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 108
    :cond_e1
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v8, v5}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v4, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;

    invoke-direct {v4, v2, v7}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;)V

    move-object v12, v4

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :cond_f7
    :goto_f7
    if-eqz v7, :cond_89

    .line 297
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_89

    .line 302
    :cond_fd
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

.method private final parseStandardEbooksOpds(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 128
    iget v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v15, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_68

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 129
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->headers:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->L$0:Ljava/lang/Object;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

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

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object v1, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_66

    return-object v1

    :cond_66
    move-object v1, v2

    move-object v2, v0

    .line 128
    :goto_68
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 130
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-static {}, Lorg/jsoup/parser/Parser;->xmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 132
    const-string v3, "entry"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 303
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 312
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_90
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1af

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 311
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 133
    const-string v6, "title"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_19f

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_19f

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_bb

    goto/16 :goto_19f

    .line 135
    :cond_bb
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const-string v8, "href"

    if-eqz v6, :cond_dd

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_dd

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_db

    goto :goto_dd

    :cond_db
    move-object v10, v6

    goto :goto_f3

    .line 136
    :cond_dd
    :goto_dd
    const-string v6, "link[rel=alternate]"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_ea

    invoke-virtual {v6, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_eb

    :cond_ea
    const/4 v6, 0x0

    :goto_eb
    if-nez v6, :cond_db

    move-object/from16 p2, v1

    const/4 v0, 0x0

    const/4 v7, 0x1

    goto/16 :goto_1a4

    .line 138
    :goto_f3
    const-string v6, "link"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Ljava/lang/Iterable;

    .line 313
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_102
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const-string v13, "thumbnail"

    const-string v14, "rel"

    if-eqz v12, :cond_140

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lorg/jsoup/nodes/Element;

    .line 139
    invoke-virtual {v15, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 140
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "image"

    move-object/from16 v7, v16

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    move-object/from16 p2, v1

    const/4 v1, 0x2

    move-object/from16 v16, v11

    const/4 v11, 0x0

    invoke-static {v15, v7, v0, v1, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_139

    move-object v7, v13

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v15, v7, v0, v1, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_139

    goto :goto_144

    :cond_139
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v11, v16

    goto :goto_102

    :cond_140
    move-object/from16 p2, v1

    const/4 v11, 0x0

    move-object v12, v11

    .line 138
    :goto_144
    check-cast v12, Lorg/jsoup/nodes/Element;

    if-eqz v12, :cond_150

    .line 142
    invoke-virtual {v12, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_150

    const/4 v7, 0x1

    goto :goto_18c

    .line 143
    :cond_150
    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 315
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_180

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 144
    invoke-virtual {v5, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "attr(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    move-object v6, v13

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_15d

    goto :goto_182

    :cond_180
    const/4 v7, 0x1

    move-object v1, v11

    .line 143
    :goto_182
    check-cast v1, Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_18b

    .line 145
    invoke-virtual {v1, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_18c

    :cond_18b
    move-object v0, v11

    .line 147
    :goto_18c
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;)V

    move-object v12, v1

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v0

    goto :goto_1a4

    :cond_19f
    :goto_19f
    move-object/from16 p2, v1

    const/4 v7, 0x1

    const/4 v11, 0x0

    move-object v0, v11

    :goto_1a4
    if-eqz v0, :cond_1a9

    .line 311
    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1a9
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    goto/16 :goto_90

    .line 319
    :cond_1af
    check-cast v4, Ljava/util/List;

    return-object v4
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 29
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 30
    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->name:Ljava/lang/String;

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
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 44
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

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 166
    iget v4, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    const-string v13, "/"

    const/16 v21, 0x2f

    const/4 v14, 0x3

    const/4 v12, 0x0

    const/4 v11, 0x2

    const/4 v10, 0x1

    const/4 v9, 0x0

    if-eqz v4, :cond_5a

    if-eq v4, v10, :cond_4a

    if-eq v4, v11, :cond_45

    if-ne v4, v14, :cond_3d

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4d5

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_144

    :cond_4a
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v4

    move-object v4, v2

    move-object v2, v13

    move-object v13, v15

    goto :goto_c0

    :cond_5a
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 168
    new-array v2, v10, [C

    aput-char v21, v2, v12

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v13, v9, v11, v9}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 169
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    const-string v5, "utf-8"

    invoke-static {v2, v5}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/feeds/opds/all?query="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 170
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->headers:Ljava/util/Map;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$1:Ljava/lang/Object;

    iput v10, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, 0x0

    move-object v9, v2

    const/4 v2, 0x0

    move v10, v2

    move v11, v2

    const/4 v2, 0x0

    move-object v12, v2

    const-wide/16 v16, 0x0

    move-object v2, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v22, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v13, v22

    if-ne v4, v13, :cond_bf

    return-object v13

    :cond_bf
    move-object v7, v0

    .line 166
    :goto_c0
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    .line 171
    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lorg/jsoup/parser/Parser;->xmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v5

    const-string v6, ""

    invoke-static {v4, v6, v5}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 174
    const-string v5, "entry"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    const-string v5, "select(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 320
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v8, v9

    check-cast v8, Lorg/jsoup/nodes/Element;

    .line 175
    const-string v10, "id"

    invoke-virtual {v8, v10}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_10b

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_10b

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_10c

    :cond_10b
    move-object v8, v6

    .line 176
    :cond_10c
    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12b

    const/4 v10, 0x1

    new-array v11, v10, [C

    const/4 v12, 0x0

    aput-char v21, v11, v12

    invoke-static {v8, v11}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v8

    new-array v11, v10, [C

    aput-char v21, v11, v12

    invoke-static {v1, v11}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e1

    goto :goto_131

    :cond_12b
    const/4 v10, 0x1

    const/4 v12, 0x0

    goto :goto_131

    :cond_12e
    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v9, 0x0

    .line 174
    :goto_131
    check-cast v9, Lorg/jsoup/nodes/Element;

    if-nez v9, :cond_145

    const/4 v4, 0x0

    .line 177
    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    invoke-direct {v7, v1, v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_144

    return-object v13

    :cond_144
    :goto_144
    return-object v2

    :cond_145
    const/4 v4, 0x0

    const/4 v8, 0x2

    .line 179
    const-string v11, "title"

    invoke-virtual {v9, v11}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v14

    if-eqz v14, :cond_161

    invoke-virtual {v14}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_161

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_163

    :cond_161
    const-string v14, "Unknown Book"

    .line 180
    :cond_163
    const-string v15, "author name"

    invoke-virtual {v9, v15}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v15

    if-eqz v15, :cond_170

    invoke-virtual {v15}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v15

    goto :goto_171

    :cond_170
    move-object v15, v4

    .line 181
    :goto_171
    const-string v10, "summary"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_18b

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_18b

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1a5

    .line 182
    :cond_18b
    const-string v10, "content"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_1a4

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1a4

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_1a5

    :cond_1a4
    move-object v10, v4

    .line 183
    :cond_1a5
    :goto_1a5
    const-string v4, "link"

    invoke-virtual {v9, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/Iterable;

    .line 322
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1b4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-string v12, "rel"

    if-eqz v16, :cond_1fb

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    check-cast v0, Lorg/jsoup/nodes/Element;

    .line 184
    invoke-virtual {v0, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/CharSequence;

    const-string v17, "image"

    move-object/from16 p1, v6

    move-object/from16 v6, v17

    check-cast v6, Ljava/lang/CharSequence;

    move-object/from16 v18, v1

    move-object/from16 v17, v8

    move-object/from16 v22, v13

    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x2

    invoke-static {v0, v6, v8, v13, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1ef

    const-string v6, "thumbnail"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v0, v6, v8, v13, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ef

    goto :goto_203

    :cond_1ef
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v8, v17

    move-object/from16 v1, v18

    move-object/from16 v13, v22

    const/4 v12, 0x0

    goto :goto_1b4

    :cond_1fb
    move-object/from16 v18, v1

    move-object/from16 p1, v6

    move-object/from16 v22, v13

    const/16 v16, 0x0

    .line 183
    :goto_203
    move-object/from16 v0, v16

    check-cast v0, Lorg/jsoup/nodes/Element;

    .line 186
    const-string v1, "href"

    if-eqz v0, :cond_211

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_212

    :cond_211
    const/4 v8, 0x0

    .line 187
    :goto_212
    const-string v0, "category[scheme*=vocab/subjects]"

    invoke-virtual {v9, v0}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 324
    new-instance v6, Ljava/util/ArrayList;

    const/16 v13, 0xa

    move-object/from16 v16, v14

    invoke-static {v0, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v6, v14}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 325
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_230
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_248

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 326
    check-cast v14, Lorg/jsoup/nodes/Element;

    .line 187
    const-string v13, "term"

    invoke-virtual {v14, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 326
    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v13, 0xa

    goto :goto_230

    .line 327
    :cond_248
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 191
    invoke-virtual {v9, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 328
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 337
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_419

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 336
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 192
    invoke-virtual {v6, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 193
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v9, Ljava/lang/CharSequence;

    const-string v13, "acquisition"

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v14, 0x1

    invoke-static {v9, v13, v14}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-nez v9, :cond_293

    :goto_27f
    move-object/from16 v28, v0

    move-object/from16 v20, v1

    move-object/from16 v27, v3

    move-object/from16 v19, v4

    move-object/from16 v29, v10

    move-object/from16 v25, v11

    move-object/from16 v26, v12

    :goto_28d
    const/4 v4, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    goto/16 :goto_404

    .line 194
    :cond_293
    invoke-virtual {v6, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v9

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-lez v13, :cond_2a4

    goto :goto_2a5

    :cond_2a4
    const/4 v9, 0x0

    :goto_2a5
    if-nez v9, :cond_2a8

    goto :goto_27f

    .line 195
    :cond_2a8
    const-string v13, "type"

    invoke-virtual {v6, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_2b3

    move-object/from16 v13, p1

    goto :goto_2b6

    :cond_2b3
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 196
    :goto_2b6
    invoke-virtual {v6, v11}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_2bf

    move-object/from16 v6, p1

    goto :goto_2c2

    :cond_2bf
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 197
    :goto_2c2
    move-object v14, v13

    check-cast v14, Ljava/lang/CharSequence;

    const-string v19, "epub"

    move-object/from16 v20, v1

    move-object/from16 v1, v19

    check-cast v1, Ljava/lang/CharSequence;

    move-object/from16 v19, v4

    const/4 v4, 0x1

    invoke-static {v14, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    const-string v21, "kepub"

    if-nez v1, :cond_2e5

    move-object/from16 v1, v21

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v14, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_2e3

    goto :goto_2e5

    :cond_2e3
    const/4 v1, 0x0

    goto :goto_2e6

    :cond_2e5
    :goto_2e5
    const/4 v1, 0x1

    .line 199
    :goto_2e6
    const-string v4, "xhtml"

    const-string v23, ".azw3"

    const-string v24, "advanced"

    if-eqz v1, :cond_314

    move-object/from16 v25, v11

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    move-object/from16 v26, v12

    move-object/from16 v12, v24

    check-cast v12, Ljava/lang/CharSequence;

    move-object/from16 v28, v0

    move-object/from16 v27, v3

    move-object/from16 v29, v10

    const/4 v0, 0x2

    const/4 v3, 0x0

    const/4 v10, 0x0

    invoke-static {v11, v12, v3, v0, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_321

    move-object/from16 v12, v21

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v3, v0, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_321

    move v0, v3

    goto :goto_331

    :cond_314
    move-object/from16 v28, v0

    move-object/from16 v27, v3

    move-object/from16 v29, v10

    move-object/from16 v25, v11

    move-object/from16 v26, v12

    const/4 v0, 0x2

    const/4 v3, 0x0

    const/4 v10, 0x0

    :cond_321
    if-eqz v1, :cond_333

    .line 200
    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    move-object/from16 v12, v24

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v3, v0, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_333

    const/4 v0, 0x1

    :goto_331
    const/4 v3, 0x1

    goto :goto_36d

    .line 201
    :cond_333
    move-object/from16 v0, v21

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v14, v0, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_340

    const/4 v0, 0x2

    goto :goto_36d

    .line 202
    :cond_340
    const-string v0, "mobipocket"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v14, v0, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_36c

    move-object v0, v9

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v10, v23

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x2

    invoke-static {v0, v10, v11, v12, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35c

    const/4 v3, 0x1

    goto :goto_36c

    .line 203
    :cond_35c
    move-object v0, v4

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v14, v0, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_369

    const/16 v0, 0x63

    goto :goto_36d

    :cond_369
    const/16 v0, 0x32

    goto :goto_36d

    :cond_36c
    :goto_36c
    const/4 v0, 0x3

    .line 207
    :goto_36d
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v14, v4, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_377

    goto/16 :goto_28d

    :cond_377
    if-eqz v1, :cond_397

    .line 209
    move-object v3, v9

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v4, v24

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static {v3, v4, v10, v11, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_39a

    move-object/from16 v4, v21

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v10, v11, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39a

    const-string v6, "EPUB"

    const/4 v4, 0x1

    goto :goto_3f7

    :cond_397
    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    .line 210
    :cond_39a
    move-object v3, v9

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v4, v24

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v10, v11, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3ad

    if-eqz v1, :cond_3ad

    const-string v6, "EPUB (Advanced)"

    const/4 v4, 0x1

    goto :goto_3ba

    .line 211
    :cond_3ad
    move-object/from16 v1, v21

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    invoke-static {v14, v1, v4}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_3bd

    const-string v6, "EPUB (Kobo)"

    :goto_3ba
    const/4 v10, 0x0

    const/4 v11, 0x2

    goto :goto_3f7

    .line 212
    :cond_3bd
    move-object/from16 v1, v23

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static {v3, v1, v10, v11, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3cd

    const-string v6, "AZW3 (Kindle)"

    goto :goto_3f7

    .line 213
    :cond_3cd
    move-object v1, v6

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_3d7

    goto :goto_3f7

    .line 214
    :cond_3d7
    invoke-static {v13, v2, v12, v11, v12}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "toUpperCase(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_3f0

    goto :goto_3f1

    :cond_3f0
    const/4 v1, 0x0

    :goto_3f1
    if-nez v1, :cond_3f6

    const-string v6, "Download"

    goto :goto_3f7

    :cond_3f6
    move-object v6, v1

    .line 216
    :goto_3f7
    new-instance v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    move-object v3, v7

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v3, v9}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v6, v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    move-object v9, v1

    :goto_404
    if-eqz v9, :cond_409

    .line 336
    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_409
    move-object/from16 v4, v19

    move-object/from16 v1, v20

    move-object/from16 v11, v25

    move-object/from16 v12, v26

    move-object/from16 v3, v27

    move-object/from16 v0, v28

    move-object/from16 v10, v29

    goto/16 :goto_25f

    :cond_419
    move-object/from16 v28, v0

    move-object/from16 v27, v3

    move-object/from16 v29, v10

    .line 340
    check-cast v5, Ljava/util/List;

    .line 328
    check-cast v5, Ljava/lang/Iterable;

    .line 341
    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v5, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 219
    check-cast v0, Ljava/lang/Iterable;

    .line 342
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 343
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_441
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 344
    check-cast v2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    .line 219
    new-instance v3, Lcom/lagradost/quicknovel/DownloadLink;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->getHref()Ljava/lang/String;

    move-result-object v31

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->getName()Ljava/lang/String;

    move-result-object v32

    const/16 v39, 0x7c

    const/16 v40, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const-wide/16 v37, 0x0

    move-object/from16 v30, v3

    invoke-direct/range {v30 .. v40}, Lcom/lagradost/quicknovel/DownloadLink;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 344
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_441

    .line 345
    :cond_46e
    check-cast v1, Ljava/util/List;

    .line 342
    check-cast v1, Ljava/lang/Iterable;

    .line 346
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 347
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 348
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_480
    :goto_480
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_49b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 349
    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/DownloadLink;

    .line 220
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/DownloadLink;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 350
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_480

    .line 351
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_480

    .line 353
    :cond_49b
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 221
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4a6

    const/4 v1, 0x0

    return-object v1

    .line 223
    :cond_4a6
    move-object v4, v7

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;

    const/4 v11, 0x0

    move-object v5, v1

    move-object v6, v15

    move-object/from16 v9, v29

    move-object/from16 v10, v28

    invoke-direct/range {v5 .. v11}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v3, v27

    const/4 v1, 0x0

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v3, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object/from16 v5, v16

    move-object/from16 v6, v18

    move-object v7, v0

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newEpubResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v0, v22

    if-ne v2, v0, :cond_4d5

    return-object v0

    :cond_4d5
    :goto_4d5
    return-object v2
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

    const/4 p1, 0x0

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

    .line 45
    new-instance p2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;

    const/4 p3, 0x0

    invoke-direct {p2, p4, p1, p0, p3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;-><init>(Ljava/lang/String;ILcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    check-cast p2, Lkotlin/jvm/functions/Function2;

    invoke-static {p2, p5}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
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

    .line 78
    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider"
    f = "StandardEbooksProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xaa,
        0xb1,
        0xdf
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.StandardEbooksProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/lagradost/quicknovel/EpubResponse;",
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
        "Lcom/lagradost/quicknovel/EpubResponse;"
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$load$2"
    f = "StandardEbooksProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorName:Ljava/lang/String;

.field final synthetic $coverUrl:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field final synthetic $tagsList:Ljava/util/List;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$authorName:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$coverUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$tagsList:Ljava/util/List;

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

    new-instance v7, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$authorName:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$coverUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$tagsList:Ljava/util/List;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public final invoke(Lcom/lagradost/quicknovel/EpubResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/EpubResponse;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->invoke(Lcom/lagradost/quicknovel/EpubResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 223
    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->label:I

    if-nez v0, :cond_4e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    .line 224
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$authorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setAuthor(Ljava/lang/String;)V

    .line 225
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 226
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$synopsis:Ljava/lang/String;

    if-nez v0, :cond_26

    const-string v0, ""

    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[Download-Only Ebook Provider]\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setSynopsis(Ljava/lang/String;)V

    .line 227
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$2;->$tagsList:Ljava/util/List;

    if-nez v0, :cond_40

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    :cond_40
    check-cast v0, Ljava/util/Collection;

    const-string v1, "Download-Only"

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setTags(Ljava/util/List;)V

    .line 228
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 223
    :cond_4e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.load.LinkEntry (com.lagradost.quicknovel.providers.StandardEbooksProvider$load$LinkEntry)
.class public final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;
.super Ljava/lang/Object;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LinkEntry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J,\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "com/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry",
        "",
        "priority",
        "",
        "name",
        "",
        "href",
        "(ILjava/lang/String;Ljava/lang/String;)V",
        "getHref",
        "()Ljava/lang/String;",
        "getName",
        "getPriority",
        "()I",
        "component1",
        "component2",
        "component3",
        "copy",
        "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;",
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
.field private final href:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final priority:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;ILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getHref()Ljava/lang/String;
    .registers 2

    .line 189
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 189
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPriority()I
    .registers 2

    .line 189
    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->priority:I

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->href:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LinkEntry(priority="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", name="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", href="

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

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01851 (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider"
    f = "StandardEbooksProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xeb,
        0x116
    }
    m = "loadFromHtmlFallback"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->access$loadFromHtmlFallback(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01862 (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$2)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/lagradost/quicknovel/EpubResponse;",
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
        "Lcom/lagradost/quicknovel/EpubResponse;"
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$2"
    f = "StandardEbooksProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorName:Ljava/lang/String;

.field final synthetic $coverUrl:Ljava/lang/String;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$authorName:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$coverUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$synopsis:Ljava/lang/String;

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

    new-instance v6, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$authorName:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$coverUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$synopsis:Ljava/lang/String;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public final invoke(Lcom/lagradost/quicknovel/EpubResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/EpubResponse;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->invoke(Lcom/lagradost/quicknovel/EpubResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 278
    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->label:I

    if-nez v0, :cond_44

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    .line 279
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$authorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setAuthor(Ljava/lang/String;)V

    .line 280
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$2;->$synopsis:Ljava/lang/String;

    if-nez v0, :cond_26

    const-string v0, ""

    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[Download-Only Ebook Provider]\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setSynopsis(Ljava/lang/String;)V

    .line 282
    const-string v0, "Download-Only"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setTags(Ljava/util/List;)V

    .line 283
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 278
    :cond_44
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C0187LinkEntry (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$LinkEntry)
.class public final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;
.super Ljava/lang/Object;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LinkEntry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J,\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "com/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry",
        "",
        "priority",
        "",
        "name",
        "",
        "href",
        "(ILjava/lang/String;Ljava/lang/String;)V",
        "getHref",
        "()Ljava/lang/String;",
        "getName",
        "getPriority",
        "()I",
        "component1",
        "component2",
        "component3",
        "copy",
        "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;",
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
.field private final href:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final priority:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;ILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "href"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getHref()Ljava/lang/String;
    .registers 2

    .line 249
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 249
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPriority()I
    .registers 2

    .line 249
    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->priority:I

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->href:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LinkEntry(priority="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", name="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", href="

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

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01882 (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStandardEbooksProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,288:1\n1549#2:289\n1620#2,3:290\n*S KotlinDebug\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2\n*L\n60#1:289\n60#1:290,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2"
    f = "StandardEbooksProvider.kt"
    i = {
        0x0,
        0x1
    }
    l = {
        0x45,
        0x49
    }
    m = "invokeSuspend"
    n = {
        "urls",
        "url"
    }
    s = {
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $page:I

.field final synthetic $tag:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    iput p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$page:I

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    iget v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$page:I

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;-><init>(Ljava/lang/String;ILcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 45
    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_28

    if-eq v1, v3, :cond_1f

    if-ne v1, v2, :cond_17

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_154

    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1f
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_113

    :cond_28
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 46
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    const-string v4, "ebooks"

    if-eqz v1, :cond_60

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_60

    :cond_3e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    const-string v5, "null"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    const-string v5, "All"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    const-string v5, "none"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    goto :goto_60

    .line 49
    :cond_5d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$tag:Ljava/lang/String;

    goto :goto_61

    :cond_60
    :goto_60
    move-object v1, v4

    .line 52
    :goto_61
    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_125

    .line 54
    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->$page:I

    mul-int/lit8 v4, v1, 0x2

    sub-int/2addr v4, v3

    mul-int/2addr v1, v2

    .line 57
    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "/ebooks?page="

    if-le v4, v3, :cond_8b

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-virtual {v6}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    goto :goto_a0

    :cond_8b
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/ebooks"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    :goto_a0
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v2, v6

    .line 58
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v3

    .line 56
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 60
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    .line 289
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v11, v4

    check-cast v11, Ljava/util/Collection;

    .line 290
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_df
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_100

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 291
    check-cast v4, Ljava/lang/String;

    .line 61
    new-instance v5, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;

    const/4 v6, 0x0

    invoke-direct {v5, v10, v4, v6}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v7, v5

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v4

    .line 291
    invoke-interface {v11, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_df

    .line 292
    :cond_100
    check-cast v11, Ljava/util/List;

    .line 69
    check-cast v11, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->label:I

    invoke-static {v11, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_112

    return-object v0

    :cond_112
    move-object v0, v1

    :goto_113
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 70
    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v1, v0, p1}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_15b

    .line 72
    :cond_125
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 73
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->label:I

    invoke-static {v1, p1, v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->access$parseStandardEbooksOpds(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_152

    return-object v0

    :cond_152
    move-object v0, p1

    move-object p1, v1

    .line 45
    :goto_154
    check-cast p1, Ljava/util/List;

    .line 74
    new-instance v1, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v1, v0, p1}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    :goto_15b
    return-object v1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01891 (com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksHtml$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider"
    f = "StandardEbooksProvider.kt"
    i = {
        0x0
    }
    l = {
        0x63
    }
    m = "parseStandardEbooksHtml"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->access$parseStandardEbooksHtml(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01901 (com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "StandardEbooksProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksOpds(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider"
    f = "StandardEbooksProvider.kt"
    i = {
        0x0
    }
    l = {
        0x81
    }
    m = "parseStandardEbooksOpds"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->access$parseStandardEbooksOpds(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider.C01912 (com.lagradost.quicknovel.providers.StandardEbooksProvider$search$2)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/SearchResponse;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStandardEbooksProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,288:1\n1549#2:289\n1620#2,3:290\n1#3:293\n*S KotlinDebug\n*F\n+ 1 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2\n*L\n81#1:289\n81#1:290,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$search$2"
    f = "StandardEbooksProvider.kt"
    i = {}
    l = {
        0x5b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $query:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->$query:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->$query:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 78
    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_18

    if-ne v1, v3, :cond_10

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_75

    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 79
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->$query:Ljava/lang/String;

    const-string v4, "utf-8"

    invoke-static {v1, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 81
    new-instance v4, Lkotlin/ranges/IntRange;

    const/4 v5, 0x3

    invoke-direct {v4, v3, v5}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v4, Ljava/lang/Iterable;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    .line 289
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v11, v5

    check-cast v11, Ljava/util/Collection;

    .line 290
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_43
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_65

    move-object v4, v12

    check-cast v4, Lkotlin/collections/IntIterator;

    invoke-virtual {v4}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v4

    .line 82
    new-instance v5, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2$deferreds$1$1;

    invoke-direct {v5, v10, v1, v4, v2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2$deferreds$1$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    move-object v7, v5

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v4

    .line 291
    invoke-interface {v11, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_43

    .line 292
    :cond_65
    check-cast v11, Ljava/util/List;

    .line 91
    check-cast v11, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$search$2;->label:I

    invoke-static {v11, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_75

    return-object v0

    :cond_75
    :goto_75
    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 92
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v3

    if-eqz v0, :cond_86

    move-object v2, p1

    :cond_86
    return-object v2
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider$load$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$load$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider\n*L\n1#1,328:1\n217#2:329\n*E\n"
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
    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->getPriority()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$load$LinkEntry;->getPriority()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->loadFromHtmlFallback(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 StandardEbooksProvider.kt\ncom/lagradost/quicknovel/providers/StandardEbooksProvider\n*L\n1#1,328:1\n272#2:329\n*E\n"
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
    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->getPriority()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadFromHtmlFallback$LinkEntry;->getPriority()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksHtml$2$1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksHtml$2$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $coverUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;->$coverUrl:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 108
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksHtml$2$1;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$2$1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$parseStandardEbooksOpds$2$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->parseStandardEbooksOpds(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $coverUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;->$coverUrl:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 147
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$parseStandardEbooksOpds$2$1;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
