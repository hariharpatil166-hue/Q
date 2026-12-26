###### Class com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1 (com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1)
.class final Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LnMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LnMTLProvider;->getChapters(Lorg/jsoup/nodes/Document;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLnMTLProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LnMTLProvider.kt\ncom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,237:1\n1559#2:238\n1590#2,4:239\n*S KotlinDebug\n*F\n+ 1 LnMTLProvider.kt\ncom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1\n*L\n92#1:238\n92#1:239,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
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
    c = "com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1"
    f = "LnMTLProvider.kt"
    i = {}
    l = {
        0x65
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

.field final synthetic $volumesArray:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;Lcom/lagradost/quicknovel/providers/LnMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$volumesArray:Ljava/util/List;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$volumesArray:Ljava/util/List;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;Lcom/lagradost/quicknovel/providers/LnMTLProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 91
    iget v1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_77

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 92
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$volumesArray:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    iget-object v9, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    iget-object v10, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

    .line 238
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    move-object v11, v3

    check-cast v11, Ljava/util/Collection;

    .line 240
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, 0x0

    move v4, v3

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_67

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v12, v4, 0x1

    if-gez v4, :cond_4b

    .line 241
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_4b
    move-object v7, v3

    check-cast v7, Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;

    .line 93
    new-instance v13, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;

    const/4 v8, 0x0

    move-object v3, v13

    move-object v5, v9

    move-object v6, v10

    invoke-direct/range {v3 .. v8}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;-><init>(ILcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;Lcom/lagradost/quicknovel/providers/LnMTLProvider;Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;Lkotlin/coroutines/Continuation;)V

    move-object v6, v13

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 241
    invoke-interface {v11, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v4, v12

    goto :goto_3a

    .line 242
    :cond_67
    check-cast v11, Ljava/util/List;

    .line 238
    check-cast v11, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 101
    iput v2, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->label:I

    invoke-static {v11, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_77

    return-object v0

    :cond_77
    :goto_77
    return-object p1
.end method
