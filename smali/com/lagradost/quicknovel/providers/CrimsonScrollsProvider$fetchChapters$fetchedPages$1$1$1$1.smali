###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CrimsonScrollsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0001*\u00020\u0004H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "",
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1"
    f = "CrimsonScrollsProvider.kt"
    i = {}
    l = {
        0x7b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $novelId:I

.field final synthetic $page:I

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(ILcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$page:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iput p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$novelId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;

    iget v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$page:I

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$novelId:I

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;-><init>(ILcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 122
    iget v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    if-ne v1, v2, :cond_13

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3a

    :cond_13
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 123
    iget p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$page:I

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget v3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$novelId:I

    iget v4, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->$page:I

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;->label:I

    invoke-static {v1, v3, v4, v5}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->access$fetchChapterPage(Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_38

    return-object v0

    :cond_38
    move-object v0, p1

    move-object p1, v1

    :goto_3a
    invoke-static {v0, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method
