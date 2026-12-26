###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$1$1$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$1$1$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/Integer;",
        "+",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0014\u0012\u0004\u0012\u00020\u0002\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00040\u00030\u0001*\u00020\u0005H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "",
        "",
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$1$1$1"
    f = "MvlEmpyrProvider.kt"
    i = {}
    l = {
        0xc5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $newNovelId:J

.field final synthetic $page:I

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(JILcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$newNovelId:J

    iput p3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$page:I

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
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

    new-instance p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;

    iget-wide v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$newNovelId:J

    iget v3, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$page:I

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;-><init>(JILcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "+",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 194
    iget v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    if-ne v2, v3, :cond_13

    :try_start_d
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_10} :catch_88

    move-object/from16 v2, p1

    goto :goto_60

    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1b
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 195
    iget-wide v4, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$newNovelId:J

    iget v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$page:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "https://chap.heliosarchive.online/wp-json/wp/v2/posts?tags="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "&per_page=500&page="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 197
    :try_start_3b
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    iput v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_60

    return-object v1

    :cond_60
    :goto_60
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 198
    iget v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$page:I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    invoke-static {v3}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->access$getMapper$p(Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    const-class v4, [Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;

    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "readValue(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_87} :catch_88

    goto :goto_96

    .line 200
    :catch_88
    iget v1, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;->$page:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    :goto_96
    return-object v1
.end method
