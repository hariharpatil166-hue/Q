###### Class com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter (com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter)
.class public final Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;
.super Lcom/fasterxml/jackson/databind/util/StdConverter;
.source "Converters.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<S:",
        "Ljava/lang/Object;",
        "D:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/fasterxml/jackson/databind/util/StdConverter<",
        "TS;TD;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0000\u0018\u0000*\u0004\u0008\u0000\u0010\u0001*\u0008\u0008\u0001\u0010\u0002*\u00020\u00032\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u0002H\u00020\u0004B!\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00028\u00010\u0008\u00a2\u0006\u0002\u0010\tJ\u0015\u0010\u0013\u001a\u00028\u00012\u0006\u0010\u0014\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\u0015R\u0016\u0010\n\u001a\n \u000c*\u0004\u0018\u00010\u000b0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\r\u001a\u00020\u000e8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;",
        "S",
        "D",
        "",
        "Lcom/fasterxml/jackson/databind/util/StdConverter;",
        "unboxedClass",
        "Ljava/lang/Class;",
        "valueClass",
        "Lkotlin/reflect/KClass;",
        "(Ljava/lang/Class;Lkotlin/reflect/KClass;)V",
        "boxMethod",
        "Ljava/lang/reflect/Method;",
        "kotlin.jvm.PlatformType",
        "delegatingSerializer",
        "Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;",
        "getDelegatingSerializer",
        "()Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;",
        "delegatingSerializer$delegate",
        "Lkotlin/Lazy;",
        "convert",
        "value",
        "(Ljava/lang/Object;)Ljava/lang/Object;",
        "jackson-module-kotlin"
    }
    k = 0x1
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final boxMethod:Ljava/lang/reflect/Method;

.field private final delegatingSerializer$delegate:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Ljava/lang/Class;Lkotlin/reflect/KClass;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TS;>;",
            "Lkotlin/reflect/KClass<",
            "TD;>;)V"
        }
    .end annotation

    const-string v0, "unboxedClass"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "valueClass"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-direct {p0}, Lcom/fasterxml/jackson/databind/util/StdConverter;-><init>()V

    .line 53
    invoke-static {p2}, Lkotlin/jvm/JvmClassMappingKt;->getJavaClass(Lkotlin/reflect/KClass;)Ljava/lang/Class;

    move-result-object p2

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "box-impl"

    invoke-virtual {p2, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->isAccessible()Z

    move-result p2

    if-nez p2, :cond_26

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 53
    :cond_26
    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;->boxMethod:Ljava/lang/reflect/Method;

    .line 60
    new-instance p1, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;

    invoke-direct {p1, p0}, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;-><init>(Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;->delegatingSerializer$delegate:Lkotlin/Lazy;

    return-void
.end method


# virtual methods
.method public convert(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TS;)TD;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;->boxMethod:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_e

    return-object p1

    :cond_e
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type D of com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final getDelegatingSerializer()Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;->delegatingSerializer$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;

    return-object v0
.end method

###### Class com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter$delegatingSerializer$2 (com.fasterxml.jackson.module.kotlin.ValueClassBoxConverter$delegatingSerializer$2)
.class final Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Converters.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;-><init>(Ljava/lang/Class;Lkotlin/reflect/KClass;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u0002\"\u0008\u0008\u0001\u0010\u0003*\u00020\u0004H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;",
        "S",
        "D",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter<",
            "TS;TD;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter<",
            "TS;TD;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;->this$0:Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;
    .registers 3

    .line 60
    new-instance v0, Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;

    iget-object v1, p0, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;->this$0:Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter;

    check-cast v1, Lcom/fasterxml/jackson/databind/util/Converter;

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;-><init>(Lcom/fasterxml/jackson/databind/util/Converter;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 60
    invoke-virtual {p0}, Lcom/fasterxml/jackson/module/kotlin/ValueClassBoxConverter$delegatingSerializer$2;->invoke()Lcom/fasterxml/jackson/databind/ser/std/StdDelegatingSerializer;

    move-result-object v0

    return-object v0
.end method
