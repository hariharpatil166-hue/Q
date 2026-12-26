###### Class com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2$deferreds$1$1 (com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2$deferreds$1$1)
.class final Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "StandardEbooksProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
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
    c = "com.lagradost.quicknovel.providers.StandardEbooksProvider$loadMainPage$2$deferreds$1$1"
    f = "StandardEbooksProvider.kt"
    i = {}
    l = {
        0x3f
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $url:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->$url:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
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

    new-instance p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->$url:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;-><init>(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 61
    iget v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    :try_start_b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_e} :catch_2d

    goto :goto_2a

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 63
    :try_start_1a
    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->$url:Ljava/lang/String;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider$loadMainPage$2$deferreds$1$1;->label:I

    invoke-static {p1, v1, v3}, Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;->access$parseStandardEbooksHtml(Lcom/lagradost/quicknovel/providers/StandardEbooksProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2a

    return-object v0

    :cond_2a
    :goto_2a
    check-cast p1, Ljava/util/List;
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_2c} :catch_2d

    goto :goto_31

    .line 65
    :catch_2d
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_31
    return-object p1
.end method
