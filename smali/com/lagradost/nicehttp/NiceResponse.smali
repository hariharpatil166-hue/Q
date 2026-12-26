###### Class com.lagradost.nicehttp.NiceResponse (com.lagradost.nicehttp.NiceResponse)
.class public final Lcom/lagradost/nicehttp/NiceResponse;
.super Ljava/lang/Object;
.source "NiceResponse.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\t\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u001a\u00103\u001a\u0002H4\"\n\u0008\u0000\u00104\u0018\u0001*\u00020\u0001H\u0086\u0008\u00a2\u0006\u0002\u00105J\u001c\u00106\u001a\u0004\u0018\u0001H4\"\n\u0008\u0000\u00104\u0018\u0001*\u00020\u0001H\u0086\u0008\u00a2\u0006\u0002\u00105J\u0008\u00107\u001a\u00020\u0013H\u0016R\u001b\u0010\u0007\u001a\u00020\u00088FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\'\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u00130\u00128FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0016\u0010\u000c\u001a\u0004\u0008\u0014\u0010\u0015R\u001b\u0010\u0017\u001a\u00020\u00188FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\u000c\u001a\u0004\u0008\u0019\u0010\u001aR\u0011\u0010\u001c\u001a\u00020\u001d\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001fR\u0011\u0010 \u001a\u00020!\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\"R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010$R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008%\u0010&R\u001d\u0010\'\u001a\u0004\u0018\u00010(8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008+\u0010\u000c\u001a\u0004\u0008)\u0010*R\u001b\u0010,\u001a\u00020\u00138FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008/\u0010\u000c\u001a\u0004\u0008-\u0010.R\u001b\u00100\u001a\u00020\u00138FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u00082\u0010\u000c\u001a\u0004\u00081\u0010.\u00a8\u00068"
    }
    d2 = {
        "Lcom/lagradost/nicehttp/NiceResponse;",
        "",
        "okhttpResponse",
        "Lokhttp3/Response;",
        "parser",
        "Lcom/lagradost/nicehttp/ResponseParser;",
        "(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V",
        "body",
        "Lokhttp3/ResponseBody;",
        "getBody",
        "()Lokhttp3/ResponseBody;",
        "body$delegate",
        "Lkotlin/Lazy;",
        "code",
        "",
        "getCode",
        "()I",
        "cookies",
        "",
        "",
        "getCookies",
        "()Ljava/util/Map;",
        "cookies$delegate",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "getDocument",
        "()Lorg/jsoup/nodes/Document;",
        "document$delegate",
        "headers",
        "Lokhttp3/Headers;",
        "getHeaders",
        "()Lokhttp3/Headers;",
        "isSuccessful",
        "",
        "()Z",
        "getOkhttpResponse",
        "()Lokhttp3/Response;",
        "getParser",
        "()Lcom/lagradost/nicehttp/ResponseParser;",
        "size",
        "",
        "getSize",
        "()Ljava/lang/Long;",
        "size$delegate",
        "text",
        "getText",
        "()Ljava/lang/String;",
        "text$delegate",
        "url",
        "getUrl",
        "url$delegate",
        "parsed",
        "T",
        "()Ljava/lang/Object;",
        "parsedSafe",
        "toString",
        "library"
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
.field private final body$delegate:Lkotlin/Lazy;

.field private final code:I

.field private final cookies$delegate:Lkotlin/Lazy;

.field private final document$delegate:Lkotlin/Lazy;

.field private final headers:Lokhttp3/Headers;

.field private final isSuccessful:Z

.field private final okhttpResponse:Lokhttp3/Response;

.field private final parser:Lcom/lagradost/nicehttp/ResponseParser;

.field private final size$delegate:Lkotlin/Lazy;

.field private final text$delegate:Lkotlin/Lazy;

.field private final url$delegate:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
    .registers 4

    const-string v0, "okhttpResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse;->okhttpResponse:Lokhttp3/Response;

    .line 17
    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->parser:Lcom/lagradost/nicehttp/ResponseParser;

    .line 20
    new-instance p2, Lcom/lagradost/nicehttp/NiceResponse$text$2;

    invoke-direct {p2, p0}, Lcom/lagradost/nicehttp/NiceResponse$text$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->text$delegate:Lkotlin/Lazy;

    .line 25
    new-instance p2, Lcom/lagradost/nicehttp/NiceResponse$url$2;

    invoke-direct {p2, p0}, Lcom/lagradost/nicehttp/NiceResponse$url$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->url$delegate:Lkotlin/Lazy;

    .line 26
    new-instance p2, Lcom/lagradost/nicehttp/NiceResponse$cookies$2;

    invoke-direct {p2, p0}, Lcom/lagradost/nicehttp/NiceResponse$cookies$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->cookies$delegate:Lkotlin/Lazy;

    .line 28
    new-instance p2, Lcom/lagradost/nicehttp/NiceResponse$body$2;

    invoke-direct {p2, p0}, Lcom/lagradost/nicehttp/NiceResponse$body$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->body$delegate:Lkotlin/Lazy;

    .line 31
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p2

    iput p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->code:I

    .line 32
    invoke-virtual {p1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->headers:Lokhttp3/Headers;

    .line 35
    new-instance p2, Lcom/lagradost/nicehttp/NiceResponse$size$2;

    invoke-direct {p2, p0}, Lcom/lagradost/nicehttp/NiceResponse$size$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p2, Lkotlin/jvm/functions/Function0;

    invoke-static {p2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p2

    iput-object p2, p0, Lcom/lagradost/nicehttp/NiceResponse;->size$delegate:Lkotlin/Lazy;

    .line 40
    invoke-virtual {p1}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    iput-boolean p1, p0, Lcom/lagradost/nicehttp/NiceResponse;->isSuccessful:Z

    .line 43
    new-instance p1, Lcom/lagradost/nicehttp/NiceResponse$document$2;

    invoke-direct {p1, p0}, Lcom/lagradost/nicehttp/NiceResponse$document$2;-><init>(Lcom/lagradost/nicehttp/NiceResponse;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse;->document$delegate:Lkotlin/Lazy;

    return-void
.end method


# virtual methods
.method public final getBody()Lokhttp3/ResponseBody;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->body$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/ResponseBody;

    return-object v0
.end method

.method public final getCode()I
    .registers 2

    .line 31
    iget v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->code:I

    return v0
.end method

.method public final getCookies()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->cookies$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method public final getDocument()Lorg/jsoup/nodes/Document;
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->document$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getValue(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/jsoup/nodes/Document;

    return-object v0
.end method

.method public final getHeaders()Lokhttp3/Headers;
    .registers 2

    .line 32
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->headers:Lokhttp3/Headers;

    return-object v0
.end method

.method public final getOkhttpResponse()Lokhttp3/Response;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->okhttpResponse:Lokhttp3/Response;

    return-object v0
.end method

.method public final getParser()Lcom/lagradost/nicehttp/ResponseParser;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->parser:Lcom/lagradost/nicehttp/ResponseParser;

    return-object v0
.end method

.method public final getSize()Ljava/lang/Long;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->size$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public final getText()Ljava/lang/String;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->text$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->url$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final isSuccessful()Z
    .registers 2

    .line 40
    iget-boolean v0, p0, Lcom/lagradost/nicehttp/NiceResponse;->isSuccessful:Z

    return v0
.end method

.method public final synthetic parsed()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()TT;"
        }
    .end annotation

    .line 47
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse;->getParser()Lcom/lagradost/nicehttp/ResponseParser;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    const-string v3, "T"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    const-class v2, Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/lagradost/nicehttp/ResponseParser;->parse(Ljava/lang/String;Lkotlin/reflect/KClass;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic parsedSafe()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">()TT;"
        }
    .end annotation

    .line 53
    :try_start_0
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse;->getParser()Lcom/lagradost/nicehttp/ResponseParser;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    const-string v2, "T"

    const/4 v3, 0x4

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->reifiedOperationMarker(ILjava/lang/String;)V

    const-class v2, Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/lagradost/nicehttp/ResponseParser;->parseSafe(Ljava/lang/String;Lkotlin/reflect/KClass;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    return-object v0

    :catch_1c
    move-exception v0

    .line 55
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    .line 62
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$body$2 (com.lagradost.nicehttp.NiceResponse$body$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$body$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lokhttp3/ResponseBody;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lokhttp3/ResponseBody;",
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$body$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 28
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$body$2;->invoke()Lokhttp3/ResponseBody;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lokhttp3/ResponseBody;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$body$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getOkhttpResponse()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$cookies$2 (com.lagradost.nicehttp.NiceResponse$cookies$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$cookies$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "",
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$cookies$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 26
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$cookies$2;->invoke()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$cookies$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getOkhttpResponse()Lokhttp3/Response;

    move-result-object v0

    invoke-static {v0}, Lcom/lagradost/nicehttp/NiceResponseKt;->getCookies(Lokhttp3/Response;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$document$2 (com.lagradost.nicehttp.NiceResponse$document$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$document$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lorg/jsoup/nodes/Document;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lorg/jsoup/nodes/Document;",
        "kotlin.jvm.PlatformType",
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$document$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$document$2;->invoke()Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lorg/jsoup/nodes/Document;
    .registers 2

    .line 43
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$document$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$size$2 (com.lagradost.nicehttp.NiceResponse$size$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$size$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001H\n\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "()Ljava/lang/Long;"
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$size$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Long;
    .registers 3

    .line 36
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$size$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getOkhttpResponse()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v0

    const-string v1, "Content-Length"

    invoke-virtual {v0, v1}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_22

    .line 37
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$size$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getOkhttpResponse()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v0

    const-string v1, "content-length"

    invoke-virtual {v0, v1}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_22
    if-eqz v0, :cond_29

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 35
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$size$2;->invoke()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$text$2 (com.lagradost.nicehttp.NiceResponse$text$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$text$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$text$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$text$2;->invoke()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ljava/lang/String;
    .registers 3

    .line 21
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$text$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getBody()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/lagradost/nicehttp/NiceResponse$text$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    .line 22
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getBody()Lokhttp3/ResponseBody;

    move-result-object v1

    check-cast v1, Ljava/io/Closeable;

    invoke-static {v1}, Lokhttp3/internal/_UtilCommonKt;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0
.end method

###### Class com.lagradost.nicehttp.NiceResponse$url$2 (com.lagradost.nicehttp.NiceResponse$url$2)
.class final Lcom/lagradost/nicehttp/NiceResponse$url$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NiceResponse.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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
.field final synthetic this$0:Lcom/lagradost/nicehttp/NiceResponse;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/NiceResponse;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/nicehttp/NiceResponse$url$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0}, Lcom/lagradost/nicehttp/NiceResponse$url$2;->invoke()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ljava/lang/String;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/lagradost/nicehttp/NiceResponse$url$2;->this$0:Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getOkhttpResponse()Lokhttp3/Response;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
