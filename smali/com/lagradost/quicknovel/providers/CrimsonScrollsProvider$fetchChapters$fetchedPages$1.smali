###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1)
.class final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "CrimsonScrollsProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;->fetchChapters(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrimsonScrollsProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrimsonScrollsProvider.kt\ncom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,190:1\n1360#2:191\n1446#2,2:192\n1549#2:194\n1620#2,3:195\n1045#2:198\n1448#2,3:199\n*S KotlinDebug\n*F\n+ 1 CrimsonScrollsProvider.kt\ncom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1\n*L\n120#1:191\n120#1:192,2\n121#1:194\n121#1:195,3\n125#1:198\n120#1:199,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0016\u0012\u0012\u0012\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0006\u0012\u0004\u0018\u00010\u00040\u00020\u0001*\u00020\u0005H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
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
    c = "com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1"
    f = "CrimsonScrollsProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x7d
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
.field final synthetic $novelId:I

.field final synthetic $remainingPages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$remainingPages:Ljava/util/List;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iput p3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$novelId:I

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$remainingPages:Ljava/util/List;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget v3, p0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$novelId:I

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;-><init>(Ljava/util/List;Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$CrimsonChapterPage;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 119
    iget v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2f

    if-ne v2, v3, :cond_27

    iget v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->I$0:I

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/util/Collection;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$1:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v7

    move-object/from16 v7, p1

    goto/16 :goto_b0

    :cond_27
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2f
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 120
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$remainingPages:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    const/4 v5, 0x6

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->this$0:Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;

    iget v6, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->$novelId:I

    .line 191
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 192
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v13, v2

    move v2, v6

    move-object v6, v5

    move-object v5, v7

    :goto_54
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 193
    check-cast v7, Ljava/util/List;

    .line 121
    check-cast v7, Ljava/lang/Iterable;

    .line 194
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v7, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    move-object v14, v8

    check-cast v14, Ljava/util/Collection;

    .line 195
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_74
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_99

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 196
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 122
    new-instance v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;

    const/4 v9, 0x0

    invoke-direct {v8, v7, v6, v2, v9}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$1$1$1;-><init>(ILcom/lagradost/quicknovel/providers/CrimsonScrollsProvider;ILkotlin/coroutines/Continuation;)V

    move-object v10, v8

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    move-object v7, v13

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v7

    .line 196
    invoke-interface {v14, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_74

    .line 197
    :cond_99
    check-cast v14, Ljava/util/List;

    .line 194
    check-cast v14, Ljava/util/Collection;

    .line 125
    iput-object v13, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$0:Ljava/lang/Object;

    iput-object v6, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$1:Ljava/lang/Object;

    iput-object v5, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$2:Ljava/lang/Object;

    iput-object v4, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->L$3:Ljava/lang/Object;

    iput v2, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->I$0:I

    iput v3, v0, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->label:I

    invoke-static {v14, v0}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_b0

    return-object v1

    .line 119
    :cond_b0
    :goto_b0
    check-cast v7, Ljava/lang/Iterable;

    .line 198
    new-instance v8, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1;

    invoke-direct {v8}, Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1;-><init>()V

    check-cast v8, Ljava/util/Comparator;

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v7

    .line 193
    check-cast v7, Ljava/lang/Iterable;

    .line 199
    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_54

    .line 201
    :cond_c3
    check-cast v5, Ljava/util/List;

    return-object v5
.end method

###### Class com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1$invokeSuspend$lambda$2$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 CrimsonScrollsProvider.kt\ncom/lagradost/quicknovel/providers/CrimsonScrollsProvider$fetchChapters$fetchedPages$1\n*L\n1#1,328:1\n125#2:329\n*E\n"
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
    check-cast p1, Lkotlin/Pair;

    .line 329
    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lkotlin/Pair;

    .line 329
    invoke-virtual {p2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
