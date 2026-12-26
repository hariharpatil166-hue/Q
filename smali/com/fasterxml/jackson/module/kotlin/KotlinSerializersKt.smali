###### Class com.fasterxml.jackson.module.kotlin.KotlinSerializersKt (com.fasterxml.jackson.module.kotlin.KotlinSerializersKt)
.class public final Lcom/fasterxml/jackson/module/kotlin/KotlinSerializersKt;
.super Ljava/lang/Object;
.source "KotlinSerializers.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKotlinSerializers.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KotlinSerializers.kt\ncom/fasterxml/jackson/module/kotlin/KotlinSerializersKt\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,125:1\n12701#2,2:126\n*S KotlinDebug\n*F\n+ 1 KotlinSerializers.kt\ncom/fasterxml/jackson/module/kotlin/KotlinSerializersKt\n*L\n61#1:126,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u0006\u0012\u0002\u0008\u00030\u0002H\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "getStaticJsonValueGetter",
        "Ljava/lang/reflect/Method;",
        "Ljava/lang/Class;",
        "jackson-module-kotlin"
    }
    k = 0x2
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$getStaticJsonValueGetter(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/fasterxml/jackson/module/kotlin/KotlinSerializersKt;->getStaticJsonValueGetter(Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method private static final getStaticJsonValueGetter(Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    const-string v0, "this.declaredMethods"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, [Ljava/lang/Object;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_e
    if-ge v2, v0, :cond_45

    aget-object v3, p0, v2

    move-object v4, v3

    check-cast v4, Ljava/lang/reflect/Method;

    .line 61
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_42

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getAnnotations()[Ljava/lang/annotation/Annotation;

    move-result-object v4

    const-string v5, "method.annotations"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, [Ljava/lang/Object;

    .line 126
    array-length v5, v4

    move v6, v1

    :goto_2c
    if-ge v6, v5, :cond_42

    aget-object v7, v4, v6

    check-cast v7, Ljava/lang/annotation/Annotation;

    .line 61
    instance-of v8, v7, Lcom/fasterxml/jackson/annotation/JsonValue;

    if-eqz v8, :cond_3f

    check-cast v7, Lcom/fasterxml/jackson/annotation/JsonValue;

    invoke-interface {v7}, Lcom/fasterxml/jackson/annotation/JsonValue;->value()Z

    move-result v7

    if-eqz v7, :cond_3f

    goto :goto_46

    :cond_3f
    add-int/lit8 v6, v6, 0x1

    goto :goto_2c

    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_45
    const/4 v3, 0x0

    .line 60
    :goto_46
    check-cast v3, Ljava/lang/reflect/Method;

    return-object v3
.end method
