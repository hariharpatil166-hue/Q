###### Class com.lagradost.quicknovel.providers.GutenbergProvider (com.lagradost.quicknovel.providers.GutenbergProvider)
.class public final Lcom/lagradost/quicknovel/providers/GutenbergProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "GutenbergProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGutenbergProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GutenbergProvider.kt\ncom/lagradost/quicknovel/providers/GutenbergProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,165:1\n1603#2,9:166\n1855#2:175\n288#2,2:176\n1856#2:180\n1612#2:181\n288#2,2:182\n1603#2,9:184\n1855#2:193\n1856#2:195\n1612#2:196\n1045#2:197\n1549#2:198\n1620#2,3:199\n1655#2,8:202\n1#3:178\n1#3:179\n1#3:194\n*S KotlinDebug\n*F\n+ 1 GutenbergProvider.kt\ncom/lagradost/quicknovel/providers/GutenbergProvider\n*L\n70#1:166,9\n70#1:175\n74#1:176,2\n70#1:180\n70#1:181\n114#1:182,2\n125#1:184,9\n125#1:193\n125#1:195\n125#1:196\n149#1:197\n151#1:198\n151#1:199,3\n152#1:202,8\n70#1:179\n125#1:194\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\tH\u0096@\u00a2\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\t2\u0006\u0010\u001a\u001a\u00020\tH\u0096@\u00a2\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u000b2\u0008\u0010 \u001a\u0004\u0018\u00010\t2\u0008\u0010!\u001a\u0004\u0018\u00010\t2\u0008\u0010\"\u001a\u0004\u0018\u00010\tH\u0096@\u00a2\u0006\u0002\u0010#J\u001c\u0010$\u001a\u0008\u0012\u0004\u0012\u00020%0\u00142\u0006\u0010\u001a\u001a\u00020\tH\u0082@\u00a2\u0006\u0002\u0010\u001bJ\u001e\u0010&\u001a\n\u0012\u0004\u0012\u00020%\u0018\u00010\u00142\u0006\u0010\'\u001a\u00020\tH\u0096@\u00a2\u0006\u0002\u0010\u001bR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u00020\u000bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0014\u0010\u000e\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\t0\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006("
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/GutenbergProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "headers",
        "",
        "",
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
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseGutenbergCatalog",
        "Lcom/lagradost/quicknovel/SearchResponse;",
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

    .line 20
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 21
    const-string v0, "Project Gutenberg"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->name:Ljava/lang/String;

    .line 22
    const-string v0, "https://www.gutenberg.org"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->hasMainPage:Z

    .line 24
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_placeholder:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->iconId:I

    const/4 v1, 0x3

    .line 28
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 29
    const-string v2, "Popular"

    const-string v3, "ebooks/search.opds/?sort_order=downloads"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 30
    const-string v0, "New"

    const-string v2, "ebooks/search.opds/?sort_order=release_date"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 27
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->tags:Ljava/util/List;

    .line 33
    const-string v0, "User-Agent"

    const-string v1, "EpistemeReader/1.0 (Android)"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->headers:Ljava/util/Map;

    return-void
.end method

.method public static final synthetic access$parseGutenbergCatalog(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;-><init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 66
    iget v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v15, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_68

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 67
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->headers:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->L$0:Ljava/lang/Object;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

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

    .line 66
    :goto_68
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 68
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-static {}, Lorg/jsoup/parser/Parser;->xmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 70
    const-string v3, "entry"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 166
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 175
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_90
    :goto_90
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 174
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 71
    const-string v6, "title"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_183

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_183

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_bc

    goto/16 :goto_183

    .line 74
    :cond_bc
    const-string v6, "link"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    .line 176
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_cb
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v8, 0x2

    const/4 v10, 0x0

    if-eqz v6, :cond_112

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lorg/jsoup/nodes/Element;

    .line 75
    const-string v12, "rel"

    invoke-virtual {v11, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 76
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v12, Ljava/lang/CharSequence;

    const-string v13, "subsection"

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v10, v8, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_110

    .line 77
    const-string v12, "type"

    invoke-virtual {v11, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 78
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v11, Ljava/lang/CharSequence;

    const-string v12, "profile=opds-catalog"

    check-cast v12, Ljava/lang/CharSequence;

    const/4 v15, 0x1

    invoke-static {v11, v12, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-nez v12, :cond_114

    .line 79
    const-string v12, "application/atom+xml"

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-eqz v11, :cond_cb

    goto :goto_114

    :cond_110
    const/4 v15, 0x1

    goto :goto_114

    :cond_112
    const/4 v15, 0x1

    move-object v6, v7

    .line 74
    :cond_114
    :goto_114
    check-cast v6, Lorg/jsoup/nodes/Element;

    if-eqz v6, :cond_184

    .line 81
    const-string v5, "href"

    invoke-virtual {v6, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_184

    move-object v6, v5

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_12a

    goto :goto_12b

    :cond_12a
    move-object v5, v7

    :goto_12b
    if-eqz v5, :cond_184

    .line 84
    new-instance v6, Lkotlin/text/Regex;

    const-string v11, "/ebooks/(\\d+)"

    invoke-direct {v6, v11}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v6, v11, v10, v8, v7}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_14a

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_14a

    invoke-interface {v6, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_14b

    :cond_14a
    move-object v6, v7

    :goto_14b
    if-eqz v6, :cond_16c

    .line 86
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "https://www.gutenberg.org/cache/epub/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/pg"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".cover.medium.jpg"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 91
    :cond_16c
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v8, v5}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v5, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;

    invoke-direct {v5, v2, v7}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;-><init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;)V

    move-object v12, v5

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    goto :goto_184

    :cond_183
    :goto_183
    const/4 v15, 0x1

    :cond_184
    :goto_184
    if-eqz v7, :cond_90

    .line 174
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_90

    .line 181
    :cond_18b
    check-cast v4, Ljava/util/List;

    return-object v4
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 23
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 24
    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->name:Ljava/lang/String;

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

    .line 27
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 37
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 102
    iget v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    const/4 v15, 0x1

    const/4 v14, 0x2

    if-eqz v3, :cond_48

    if-eq v3, v15, :cond_3a

    if-ne v3, v14, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3ac

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v9, v3

    move-object v12, v4

    goto :goto_83

    :cond_48
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 103
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->headers:Ljava/util/Map;

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$1:Ljava/lang/Object;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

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

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v22, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v22

    if-ne v3, v12, :cond_80

    return-object v12

    :cond_80
    move-object v5, v0

    move-object v9, v1

    move-object v1, v3

    .line 102
    :goto_83
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 104
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lorg/jsoup/parser/Parser;->xmlParser()Lorg/jsoup/parser/Parser;

    move-result-object v3

    const-string v4, ""

    invoke-static {v1, v4, v3}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;Lorg/jsoup/parser/Parser;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 105
    const-string v3, "entry"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    const/4 v10, 0x0

    if-nez v1, :cond_9d

    return-object v10

    .line 107
    :cond_9d
    const-string v3, "title"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_b7

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_b7

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_b9

    :cond_b7
    const-string v6, "Unknown Book"

    :cond_b9
    move-object v11, v6

    .line 108
    const-string v6, "author name"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_c8

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_d6

    .line 109
    :cond_c8
    const-string v6, "author"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_d5

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_d6

    :cond_d5
    move-object v6, v10

    .line 110
    :cond_d6
    :goto_d6
    const-string v7, "content"

    invoke-virtual {v1, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_e4

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_f2

    .line 111
    :cond_e4
    const-string v7, "summary"

    invoke-virtual {v1, v7}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_f1

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    goto :goto_f2

    :cond_f1
    move-object v7, v10

    .line 114
    :cond_f2
    :goto_f2
    const-string v8, "link"

    invoke-virtual {v1, v8}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v13

    const-string v14, "select(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/lang/Iterable;

    .line 182
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_103
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const-string v10, "rel"

    const-string v0, "href"

    move-object/from16 p2, v4

    if-eqz v15, :cond_16a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v4, v15

    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 115
    invoke-virtual {v4, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 116
    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 117
    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v18, v13

    move-object/from16 v13, v17

    check-cast v13, Ljava/lang/CharSequence;

    const-string v17, "image"

    move-object/from16 v19, v15

    move-object/from16 v15, v17

    check-cast v15, Ljava/lang/CharSequence;

    move-object/from16 v17, v9

    move-object/from16 v20, v11

    move-object/from16 v22, v12

    const/4 v9, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static {v13, v15, v12, v9, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_148

    const-string v15, "thumbnail"

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v13, v15, v12, v9, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_15c

    .line 118
    :cond_148
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v13, "data:"

    invoke-static {v4, v13, v12, v9, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_15c

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_15c

    goto :goto_173

    :cond_15c
    move-object/from16 v0, p0

    move-object/from16 v4, p2

    move-object/from16 v9, v17

    move-object/from16 v13, v18

    move-object/from16 v11, v20

    move-object/from16 v12, v22

    const/4 v10, 0x0

    goto :goto_103

    :cond_16a
    move-object/from16 v17, v9

    move-object/from16 v20, v11

    move-object/from16 v22, v12

    const/4 v9, 0x2

    const/16 v19, 0x0

    .line 114
    :goto_173
    move-object/from16 v4, v19

    check-cast v4, Lorg/jsoup/nodes/Element;

    if-eqz v4, :cond_17f

    .line 119
    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v11, v4

    goto :goto_180

    :cond_17f
    const/4 v11, 0x0

    .line 125
    :goto_180
    invoke-virtual {v1, v8}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-static {v1, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 184
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 193
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_194
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2f6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 192
    check-cast v8, Lorg/jsoup/nodes/Element;

    .line 126
    invoke-virtual {v8, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 127
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v12, Ljava/lang/CharSequence;

    const-string v13, "acquisition"

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v14, 0x1

    invoke-static {v12, v13, v14}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-nez v12, :cond_1c3

    :goto_1b4
    move-object/from16 v25, v0

    move-object/from16 v26, v1

    move-object/from16 v16, v2

    move-object/from16 v27, v3

    move-object/from16 v28, v10

    move v2, v14

    const/4 v1, 0x0

    const/4 v10, 0x0

    goto/16 :goto_2e4

    .line 128
    :cond_1c3
    invoke-virtual {v8, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-lez v13, :cond_1d4

    goto :goto_1d5

    :cond_1d4
    const/4 v12, 0x0

    :goto_1d5
    if-nez v12, :cond_1d8

    goto :goto_1b4

    .line 129
    :cond_1d8
    const-string v13, "type"

    invoke-virtual {v8, v13}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_1e3

    move-object/from16 v13, p2

    goto :goto_1e6

    :cond_1e3
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 130
    :goto_1e6
    invoke-virtual {v8, v3}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_1ef

    move-object/from16 v8, p2

    goto :goto_1f2

    :cond_1ef
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 131
    :goto_1f2
    move-object v15, v13

    check-cast v15, Ljava/lang/CharSequence;

    const-string v18, "epub"

    move-object/from16 v9, v18

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v15, v9, v14}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    .line 133
    const-string v18, "pdf"

    const-string v21, "txt"

    const-string v23, "noimages"

    if-eqz v9, :cond_221

    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    move-object/from16 v25, v0

    move-object/from16 v0, v23

    check-cast v0, Ljava/lang/CharSequence;

    move-object/from16 v26, v1

    move-object/from16 v27, v3

    move-object/from16 v28, v10

    const/4 v1, 0x0

    const/4 v3, 0x2

    const/4 v10, 0x0

    invoke-static {v14, v0, v1, v3, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22c

    move v0, v1

    goto :goto_262

    :cond_221
    move-object/from16 v25, v0

    move-object/from16 v26, v1

    move-object/from16 v27, v3

    move-object/from16 v28, v10

    const/4 v1, 0x0

    const/4 v3, 0x2

    const/4 v10, 0x0

    :cond_22c
    if-eqz v9, :cond_247

    .line 134
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    const-string v14, "kindle"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v0, v14, v1, v3, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_247

    const-string v14, "kf8"

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v0, v14, v1, v3, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_247

    const/4 v0, 0x1

    goto :goto_262

    .line 135
    :cond_247
    move-object/from16 v0, v21

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v15, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_254

    const/4 v0, 0x2

    goto :goto_262

    .line 136
    :cond_254
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v15, v0, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_260

    const/4 v0, 0x3

    goto :goto_262

    :cond_260
    const/16 v0, 0x63

    :goto_262
    if-eqz v9, :cond_279

    .line 140
    move-object v1, v12

    check-cast v1, Ljava/lang/CharSequence;

    move-object/from16 v3, v23

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v10, 0x0

    const/4 v14, 0x2

    invoke-static {v1, v3, v10, v14, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27c

    const-string v8, "EPUB (no images)"

    goto :goto_280

    :cond_279
    move-object/from16 v16, v2

    const/4 v10, 0x0

    :cond_27c
    if-eqz v9, :cond_282

    .line 141
    const-string v8, "EPUB"

    :goto_280
    const/4 v2, 0x1

    goto :goto_2d8

    .line 142
    :cond_282
    move-object/from16 v1, v18

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v15, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_290

    const-string v8, "PDF"

    goto :goto_2d8

    .line 143
    :cond_290
    const-string v1, "mobi"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v15, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_29d

    const-string v8, "MOBI"

    goto :goto_2d8

    .line 144
    :cond_29d
    move-object/from16 v1, v21

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v15, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_2aa

    const-string v8, "TXT"

    goto :goto_2d8

    .line 145
    :cond_2aa
    move-object v1, v8

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_2b4

    goto :goto_2d8

    .line 146
    :cond_2b4
    const-string v1, "/"

    const/4 v3, 0x2

    const/4 v8, 0x0

    invoke-static {v13, v1, v8, v3, v8}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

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

    if-lez v3, :cond_2d1

    goto :goto_2d2

    :cond_2d1
    const/4 v1, 0x0

    :goto_2d2
    if-nez v1, :cond_2d7

    const-string v8, "Download"

    goto :goto_2d8

    :cond_2d7
    move-object v8, v1

    .line 148
    :goto_2d8
    new-instance v1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    move-object v3, v5

    check-cast v3, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v3, v12}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v8, v3}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    :goto_2e4
    if-eqz v1, :cond_2e9

    .line 192
    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2e9
    move-object/from16 v2, v16

    move-object/from16 v0, v25

    move-object/from16 v1, v26

    move-object/from16 v3, v27

    move-object/from16 v10, v28

    const/4 v9, 0x2

    goto/16 :goto_194

    :cond_2f6
    move-object/from16 v16, v2

    .line 196
    check-cast v4, Ljava/util/List;

    .line 184
    check-cast v4, Ljava/lang/Iterable;

    .line 197
    new-instance v0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$$inlined$sortedBy$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$$inlined$sortedBy$1;-><init>()V

    check-cast v0, Ljava/util/Comparator;

    invoke-static {v4, v0}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 151
    check-cast v0, Ljava/lang/Iterable;

    .line 198
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 199
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_31a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_347

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 200
    check-cast v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    .line 151
    new-instance v3, Lcom/lagradost/quicknovel/DownloadLink;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->getUrl()Ljava/lang/String;

    move-result-object v24

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->getName()Ljava/lang/String;

    move-result-object v25

    const/16 v32, 0x7c

    const/16 v33, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    move-object/from16 v23, v3

    invoke-direct/range {v23 .. v33}, Lcom/lagradost/quicknovel/DownloadLink;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 200
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_31a

    .line 201
    :cond_347
    check-cast v1, Ljava/util/List;

    .line 198
    check-cast v1, Ljava/lang/Iterable;

    .line 202
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 203
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 204
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_359
    :goto_359
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_374

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 205
    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/DownloadLink;

    .line 152
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/DownloadLink;->getUrl()Ljava/lang/String;

    move-result-object v4

    .line 206
    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_359

    .line 207
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_359

    .line 209
    :cond_374
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 153
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_37f

    const/4 v1, 0x0

    return-object v1

    .line 155
    :cond_37f
    move-object v1, v5

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;

    const/4 v8, 0x0

    move-object v3, v2

    move-object v4, v6

    move-object v6, v11

    invoke-direct/range {v3 .. v8}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v2

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object/from16 v2, v16

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v3, 0x2

    iput v3, v2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v1

    move-object/from16 v4, v20

    move-object/from16 v5, v17

    move-object v6, v0

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newEpubResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v0, v22

    if-ne v1, v0, :cond_3ac

    return-object v0

    :cond_3ac
    :goto_3ac
    return-object v1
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
    .registers 12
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

    instance-of p2, p5, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;

    if-eqz p2, :cond_14

    move-object p2, p5

    check-cast p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;

    iget p3, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    and-int/2addr p3, v0

    if-eqz p3, :cond_14

    iget p3, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    sub-int/2addr p3, v0

    iput p3, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    goto :goto_19

    :cond_14
    new-instance p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;

    invoke-direct {p2, p0, p5}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p3, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p5

    .line 35
    iget v0, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    const/4 v1, 0x1

    if-eqz v0, :cond_37

    if-ne v0, v1, :cond_2f

    iget-object p1, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c7

    :cond_2f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_37
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 41
    move-object p3, p4

    check-cast p3, Ljava/lang/CharSequence;

    if-eqz p3, :cond_5e

    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_46

    goto :goto_5e

    :cond_46
    const-string p3, "null"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5e

    const-string p3, "All"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5e

    const-string p3, "none"

    invoke-static {p4, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_60

    .line 42
    :cond_5e
    :goto_5e
    const-string p4, "ebooks/search.opds/?sort_order=downloads"

    .line 46
    :cond_60
    move-object p3, p4

    check-cast p3, Ljava/lang/CharSequence;

    const-string v0, "?"

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {p3, v2, v5, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_73

    const-string v0, "&"

    .line 47
    :cond_73
    const-string p3, "/"

    if-le p1, v1, :cond_a3

    sub-int/2addr p1, v1

    mul-int/lit8 p1, p1, 0x19

    add-int/2addr p1, v1

    .line 49
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "start_index="

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_bc

    .line 51
    :cond_a3
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 53
    :goto_bc
    iput-object p1, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput v1, p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, p5, :cond_c7

    return-object p5

    .line 35
    :cond_c7
    :goto_c7
    check-cast p3, Ljava/util/List;

    .line 54
    new-instance p2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {p2, p1, p3}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p2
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

    .line 58
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "utf-8"

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/ebooks/search.opds/?query="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.GutenbergProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "GutenbergProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.GutenbergProvider"
    f = "GutenbergProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x67,
        0x9b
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.GutenbergProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GutenbergProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.GutenbergProvider$load$2"
    f = "GutenbergProvider.kt"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$authorName:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$coverUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$synopsis:Ljava/lang/String;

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

    new-instance v6, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$authorName:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$coverUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$synopsis:Ljava/lang/String;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->invoke(Lcom/lagradost/quicknovel/EpubResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 155
    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->label:I

    if-nez v0, :cond_44

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/EpubResponse;

    .line 156
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$authorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setAuthor(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$2;->$synopsis:Ljava/lang/String;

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

    .line 159
    const-string v0, "Download-Only"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/EpubResponse;->setTags(Ljava/util/List;)V

    .line 160
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 155
    :cond_44
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider.load.LinkEntry (com.lagradost.quicknovel.providers.GutenbergProvider$load$LinkEntry)
.class public final Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;
.super Ljava/lang/Object;
.source "GutenbergProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LinkEntry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J,\u0010\u0010\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0017"
    }
    d2 = {
        "com/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry",
        "",
        "priority",
        "",
        "name",
        "",
        "url",
        "(ILjava/lang/String;Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "getPriority",
        "()I",
        "getUrl",
        "component1",
        "component2",
        "component3",
        "copy",
        "(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;",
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
.field private final name:Ljava/lang/String;

.field private final priority:I

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;ILjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(ILjava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;
    .registers 5

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    invoke-direct {v0, p1, p2, p3}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    iget v3, p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    return v2

    :cond_29
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPriority()I
    .registers 2

    .line 123
    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    return v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 123
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->priority:I

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->url:Ljava/lang/String;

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

    const-string v1, ", url="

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

###### Class com.lagradost.quicknovel.providers.GutenbergProvider.C00761 (com.lagradost.quicknovel.providers.GutenbergProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "GutenbergProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.GutenbergProvider"
    f = "GutenbergProvider.kt"
    i = {
        0x0
    }
    l = {
        0x35
    }
    m = "loadMainPage"
    n = {
        "url"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider.C00771 (com.lagradost.quicknovel.providers.GutenbergProvider$parseGutenbergCatalog$1)
.class final Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "GutenbergProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.GutenbergProvider"
    f = "GutenbergProvider.kt"
    i = {
        0x0
    }
    l = {
        0x43
    }
    m = "parseGutenbergCatalog"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider;->access$parseGutenbergCatalog(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider$load$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.GutenbergProvider$load$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 GutenbergProvider.kt\ncom/lagradost/quicknovel/providers/GutenbergProvider\n*L\n1#1,328:1\n149#2:329\n*E\n"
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
    check-cast p1, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    .line 329
    invoke-virtual {p1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->getPriority()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;

    .line 329
    invoke-virtual {p2}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$load$LinkEntry;->getPriority()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.lagradost.quicknovel.providers.GutenbergProvider$parseGutenbergCatalog$2$1 (com.lagradost.quicknovel.providers.GutenbergProvider$parseGutenbergCatalog$2$1)
.class final Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "GutenbergProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/GutenbergProvider;->parseGutenbergCatalog(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/GutenbergProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;->$coverUrl:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 91
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;->this$0:Lcom/lagradost/quicknovel/providers/GutenbergProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/GutenbergProvider$parseGutenbergCatalog$2$1;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
