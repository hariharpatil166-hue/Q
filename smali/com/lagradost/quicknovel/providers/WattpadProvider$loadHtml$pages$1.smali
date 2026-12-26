###### Class com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1 (com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1)
.class final Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WattpadProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/WattpadProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/Integer;",
        "+",
        "Ljava/lang/String;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWattpadProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WattpadProvider.kt\ncom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,306:1\n1360#2:307\n1446#2,2:308\n1549#2:310\n1620#2,3:311\n1448#2,3:314\n*S KotlinDebug\n*F\n+ 1 WattpadProvider.kt\ncom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1\n*L\n238#1:307\n238#1:308,2\n239#1:310\n239#1:311,3\n238#1:314,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00040\u00020\u0001*\u00020\u0005H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlin/Pair;",
        "",
        "",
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
    c = "com.lagradost.quicknovel.providers.WattpadProvider$loadHtml$pages$1"
    f = "WattpadProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xf1
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "destination$iv$iv"
    }
    s = {
        "L$0",
        "L$2"
    }
.end annotation


# instance fields
.field final synthetic $textUrlBase:Ljava/lang/String;

.field final synthetic $totalPages:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ILjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$totalPages:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$textUrlBase:Ljava/lang/String;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$totalPages:I

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$textUrlBase:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;-><init>(ILjava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 237
    iget v1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_28

    if-ne v1, v2, :cond_20

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/util/Iterator;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$2:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_ac

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_28
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 238
    new-instance v1, Lkotlin/ranges/IntRange;

    iget v3, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$totalPages:I

    invoke-direct {v1, v2, v3}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v1, Ljava/lang/Iterable;

    const/4 v3, 0x5

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->$textUrlBase:Ljava/lang/String;

    .line 307
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 308
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v13, v4

    move-object v4, v3

    move-object v3, v13

    :goto_4f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 309
    check-cast v5, Ljava/util/List;

    .line 239
    check-cast v5, Ljava/lang/Iterable;

    .line 310
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    move-object v11, v6

    check-cast v11, Ljava/util/Collection;

    .line 311
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6f
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_94

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 312
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 240
    new-instance v6, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1$1$1$1;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v4, v7}, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1$1$1$1;-><init>(ILjava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v8, v6

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v5

    .line 312
    invoke-interface {v11, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6f

    .line 313
    :cond_94
    check-cast v11, Ljava/util/List;

    .line 310
    check-cast v11, Ljava/util/Collection;

    .line 241
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$0:Ljava/lang/Object;

    iput-object v4, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$1:Ljava/lang/Object;

    iput-object v3, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$2:Ljava/lang/Object;

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->L$3:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/WattpadProvider$loadHtml$pages$1;->label:I

    invoke-static {v11, p0}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_a9

    return-object v0

    :cond_a9
    move-object v13, v5

    move-object v5, p1

    move-object p1, v13

    :goto_ac
    check-cast p1, Ljava/util/List;

    .line 309
    check-cast p1, Ljava/lang/Iterable;

    .line 314
    invoke-static {v3, p1}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object p1, v5

    goto :goto_4f

    .line 316
    :cond_b5
    check-cast v3, Ljava/util/List;

    return-object v3
.end method
