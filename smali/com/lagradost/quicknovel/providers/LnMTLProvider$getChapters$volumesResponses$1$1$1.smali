###### Class com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1$1$1 (com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1$1$1)
.class final Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LnMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLnMTLProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LnMTLProvider.kt\ncom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1\n+ 2 NiceResponse.kt\ncom/lagradost/nicehttp/NiceResponse\n*L\n1#1,237:1\n47#2:238\n*S KotlinDebug\n*F\n+ 1 LnMTLProvider.kt\ncom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1\n*L\n98#1:238\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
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
    c = "com.lagradost.quicknovel.providers.LnMTLProvider$getChapters$volumesResponses$1$1$1"
    f = "LnMTLProvider.kt"
    i = {}
    l = {
        0x62
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

.field final synthetic $index:I

.field final synthetic $vol:Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;


# direct methods
.method constructor <init>(ILcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;Lcom/lagradost/quicknovel/providers/LnMTLProvider;Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider;",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$index:I

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;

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

    new-instance p1, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;

    iget v1, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$index:I

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;-><init>(ILcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;Lcom/lagradost/quicknovel/providers/LnMTLProvider;Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 93
    iget v2, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    if-ne v2, v3, :cond_13

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_6d

    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1b
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 94
    iget v2, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$index:I

    if-nez v2, :cond_25

    .line 95
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$firstResponse:Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    goto :goto_86

    .line 97
    :cond_25
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->this$0:Lcom/lagradost/quicknovel/providers/LnMTLProvider;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/LnMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->$vol:Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/LnMTLProvider$Vol;->getId()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "/chapter?page=1&volumeId="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 98
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    iput v3, v0, Lcom/lagradost/quicknovel/providers/LnMTLProvider$getChapters$volumesResponses$1$1$1;->label:I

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

    if-ne v2, v1, :cond_6d

    return-object v1

    .line 93
    :cond_6d
    :goto_6d
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 238
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getParser()Lcom/lagradost/nicehttp/ResponseParser;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    invoke-static {v3}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/lagradost/nicehttp/ResponseParser;->parse(Ljava/lang/String;Lkotlin/reflect/KClass;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/LnMTLProvider$VolChapterResponse;

    :goto_86
    return-object v1
.end method
