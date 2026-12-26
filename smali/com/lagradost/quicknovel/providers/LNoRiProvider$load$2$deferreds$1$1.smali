###### Class com.lagradost.quicknovel.providers.LNoRiProvider$load$2$deferreds$1$1 (com.lagradost.quicknovel.providers.LNoRiProvider$load$2$deferreds$1$1)
.class final Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LNoRiProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/ChapterData;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLNoRiProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LNoRiProvider.kt\ncom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,193:1\n1603#2,9:194\n1855#2:203\n1856#2:205\n1612#2:206\n1#3:204\n*S KotlinDebug\n*F\n+ 1 LNoRiProvider.kt\ncom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1\n*L\n135#1:194,9\n135#1:203\n135#1:205\n135#1:206\n135#1:204\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/ChapterData;",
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
    c = "com.lagradost.quicknovel.providers.LNoRiProvider$load$2$deferreds$1$1"
    f = "LNoRiProvider.kt"
    i = {
        0x0
    }
    l = {
        0x83
    }
    m = "invokeSuspend"
    n = {
        "volUrl"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $vol:Lcom/lagradost/quicknovel/providers/LNoRiVolume;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LNoRiProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/LNoRiVolume;Lcom/lagradost/quicknovel/providers/LNoRiProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/LNoRiVolume;",
            "Lcom/lagradost/quicknovel/providers/LNoRiProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LNoRiVolume;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LNoRiProvider;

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

    new-instance p1, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LNoRiVolume;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LNoRiProvider;

    invoke-direct {p1, v0, v1, p2}, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;-><init>(Lcom/lagradost/quicknovel/providers/LNoRiVolume;Lcom/lagradost/quicknovel/providers/LNoRiProvider;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/ChapterData;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 128
    iget v2, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1f

    if-ne v2, v3, :cond_17

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    :try_start_11
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_ed

    move-object/from16 v3, p1

    goto :goto_5b

    :cond_17
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1f
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 130
    :try_start_22
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LNoRiVolume;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LNoRiVolume;->getUrl()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 131
    :cond_2f
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LNoRiProvider;

    invoke-static {v5}, Lcom/lagradost/quicknovel/providers/LNoRiProvider;->access$getBaseHeaders$p(Lcom/lagradost/quicknovel/providers/LNoRiProvider;)Ljava/util/Map;

    move-result-object v6

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->label:I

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

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object v5, v2

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_5a

    return-object v1

    :cond_5a
    move-object v1, v2

    .line 128
    :goto_5b
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 132
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 133
    const-string v3, "section.chapter"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 135
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    iget-object v3, v0, Lcom/lagradost/quicknovel/providers/LNoRiProvider$load$2$deferreds$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LNoRiProvider;

    .line 194
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 203
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_79
    :goto_79
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ea

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 202
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 136
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v6, :cond_8f

    goto :goto_e4

    :cond_8f
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 137
    const-string v8, ".chapter-title"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_9e

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    :cond_9e
    if-nez v7, :cond_b4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Page "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_b7

    :cond_b4
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 138
    :goto_b7
    move-object v8, v3

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "#"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v13, 0xc

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v7

    :goto_e4
    if-eqz v7, :cond_79

    .line 202
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_79

    .line 206
    :cond_ea
    check-cast v4, Ljava/util/List;
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_ec} :catch_ed

    goto :goto_f1

    .line 141
    :catch_ed
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_f1
    return-object v4
.end method
