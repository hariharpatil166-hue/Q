###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1)
.class final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MvlEmpyrProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMvlEmpyrProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,247:1\n1360#2:248\n1446#2,2:249\n1549#2:251\n1620#2,3:252\n1045#2:255\n1360#2:256\n1446#2,5:257\n1448#2,3:262\n*S KotlinDebug\n*F\n+ 1 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1\n*L\n192#1:248\n192#1:249,2\n193#1:251\n193#1:252,3\n203#1:255\n203#1:256\n203#1:257,5\n192#1:262,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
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
    c = "com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1"
    f = "MvlEmpyrProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xcb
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
.field final synthetic $newNovelId:J

.field final synthetic $pages:I

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;


# direct methods
.method constructor <init>(IJLcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$pages:I

    iput-wide p2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$newNovelId:J

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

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

    new-instance v6, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$pages:I

    iget-wide v2, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$newNovelId:J

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;-><init>(IJLcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$WpPost;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 191
    iget v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_32

    if-ne v2, v3, :cond_2a

    iget-wide v4, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->J$0:J

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$3:Ljava/lang/Object;

    check-cast v2, Ljava/util/Iterator;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Collection;

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$1:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    iget-object v8, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide v10, v4

    move-object v12, v6

    move-object v13, v7

    move-object v14, v8

    move-object/from16 v4, p1

    goto/16 :goto_c6

    :cond_2a
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_32
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 192
    new-instance v4, Lkotlin/ranges/IntRange;

    const/4 v5, 0x2

    iget v6, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$pages:I

    invoke-direct {v4, v5, v6}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    const/16 v5, 0x8

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    iget-wide v5, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->$newNovelId:J

    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->this$0:Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider;

    .line 248
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .line 249
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v14, v2

    move-object v2, v4

    move-wide v10, v5

    move-object v13, v7

    move-object v12, v8

    :goto_65
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_101

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 250
    check-cast v4, Ljava/util/List;

    .line 193
    check-cast v4, Ljava/lang/Iterable;

    .line 251
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v15, v5

    check-cast v15, Ljava/util/Collection;

    .line 252
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_85
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_af

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 253
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 194
    new-instance v17, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;

    const/4 v9, 0x0

    move-object/from16 v4, v17

    move-wide v5, v10

    move-object v8, v13

    invoke-direct/range {v4 .. v9}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$1$1$1;-><init>(JILcom/lagradost/quicknovel/providers/MvlEmpyrProvider;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v7, v17

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v14

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v4

    .line 253
    invoke-interface {v15, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_85

    .line 254
    :cond_af
    check-cast v15, Ljava/util/List;

    .line 251
    check-cast v15, Ljava/util/Collection;

    .line 203
    iput-object v14, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$0:Ljava/lang/Object;

    iput-object v13, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$1:Ljava/lang/Object;

    iput-object v12, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$2:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->L$3:Ljava/lang/Object;

    iput-wide v10, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->J$0:J

    iput v3, v0, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->label:I

    invoke-static {v15, v0}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_c6

    return-object v1

    .line 191
    :cond_c6
    :goto_c6
    check-cast v4, Ljava/lang/Iterable;

    .line 255
    new-instance v5, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$invokeSuspend$lambda$3$$inlined$sortedBy$1;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$invokeSuspend$lambda$3$$inlined$sortedBy$1;-><init>()V

    check-cast v5, Ljava/util/Comparator;

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 256
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 257
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 258
    check-cast v6, Lkotlin/Pair;

    .line 203
    invoke-virtual {v6}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    .line 258
    check-cast v6, Ljava/lang/Iterable;

    .line 259
    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_e0

    .line 261
    :cond_f8
    check-cast v5, Ljava/util/List;

    .line 250
    check-cast v5, Ljava/lang/Iterable;

    .line 262
    invoke-static {v12, v5}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto/16 :goto_65

    .line 264
    :cond_101
    check-cast v12, Ljava/util/List;

    return-object v12
.end method

###### Class com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$invokeSuspend$lambda$3$$inlined$sortedBy$1 (com.lagradost.quicknovel.providers.MvlEmpyrProvider$load$additionalPosts$1$invokeSuspend$lambda$3$$inlined$sortedBy$1)
.class public final Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1$invokeSuspend$lambda$3$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 MvlEmpyrProvider.kt\ncom/lagradost/quicknovel/providers/MvlEmpyrProvider$load$additionalPosts$1\n*L\n1#1,328:1\n203#2:329\n*E\n"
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
