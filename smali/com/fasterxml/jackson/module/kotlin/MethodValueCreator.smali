###### Class com.fasterxml.jackson.module.kotlin.MethodValueCreator (com.fasterxml.jackson.module.kotlin.MethodValueCreator)
.class public final Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;
.super Lcom/fasterxml/jackson/module/kotlin/ValueCreator;
.source "MethodValueCreator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/fasterxml/jackson/module/kotlin/ValueCreator<",
        "TT;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0000\u0018\u0000 \u0014*\u0004\u0008\u0000\u0010\u00012\u0008\u0012\u0004\u0012\u0002H\u00010\u0002:\u0001\u0014B%\u0008\u0002\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tR\u0014\u0010\u0005\u001a\u00020\u0006X\u0094\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001a\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004X\u0094\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;",
        "T",
        "Lcom/fasterxml/jackson/module/kotlin/ValueCreator;",
        "callable",
        "Lkotlin/reflect/KFunction;",
        "accessible",
        "",
        "companionObjectInstance",
        "",
        "(Lkotlin/reflect/KFunction;ZLjava/lang/Object;)V",
        "getAccessible",
        "()Z",
        "getCallable",
        "()Lkotlin/reflect/KFunction;",
        "getCompanionObjectInstance",
        "()Ljava/lang/Object;",
        "instanceParameter",
        "Lkotlin/reflect/KParameter;",
        "getInstanceParameter",
        "()Lkotlin/reflect/KParameter;",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;


# instance fields
.field private final accessible:Z

.field private final callable:Lkotlin/reflect/KFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/reflect/KFunction<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final companionObjectInstance:Ljava/lang/Object;

.field private final instanceParameter:Lkotlin/reflect/KParameter;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->Companion:Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;

    return-void
.end method

.method private constructor <init>(Lkotlin/reflect/KFunction;ZLjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/reflect/KFunction<",
            "+TT;>;Z",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 13
    invoke-direct {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/ValueCreator;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 10
    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->callable:Lkotlin/reflect/KFunction;

    .line 11
    iput-boolean p2, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->accessible:Z

    .line 12
    iput-object p3, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->companionObjectInstance:Ljava/lang/Object;

    .line 14
    invoke-virtual {p0}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->getCallable()Lkotlin/reflect/KFunction;

    move-result-object p1

    check-cast p1, Lkotlin/reflect/KCallable;

    invoke-static {p1}, Lkotlin/reflect/full/KCallables;->getInstanceParameter(Lkotlin/reflect/KCallable;)Lkotlin/reflect/KParameter;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->instanceParameter:Lkotlin/reflect/KParameter;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/reflect/KFunction;ZLjava/lang/Object;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;-><init>(Lkotlin/reflect/KFunction;ZLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected getAccessible()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->accessible:Z

    return v0
.end method

.method protected getCallable()Lkotlin/reflect/KFunction;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/reflect/KFunction<",
            "TT;>;"
        }
    .end annotation

    .line 10
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->callable:Lkotlin/reflect/KFunction;

    return-object v0
.end method

.method public final getCompanionObjectInstance()Ljava/lang/Object;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->companionObjectInstance:Ljava/lang/Object;

    return-object v0
.end method

.method public final getInstanceParameter()Lkotlin/reflect/KParameter;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->instanceParameter:Lkotlin/reflect/KParameter;

    return-object v0
.end method

###### Class com.fasterxml.jackson.module.kotlin.MethodValueCreator.Companion (com.fasterxml.jackson.module.kotlin.MethodValueCreator$Companion)
.class public final Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;
.super Ljava/lang/Object;
.source "MethodValueCreator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMethodValueCreator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MethodValueCreator.kt\ncom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,52:1\n1275#2,2:53\n*S KotlinDebug\n*F\n+ 1 MethodValueCreator.kt\ncom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion\n*L\n39#1:53,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\"\u0010\u0003\u001a\n\u0012\u0004\u0012\u0002H\u0005\u0018\u00010\u0004\"\u0004\u0008\u0001\u0010\u00052\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u0002H\u00050\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;",
        "",
        "()V",
        "of",
        "Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;",
        "T",
        "callable",
        "Lkotlin/reflect/KFunction;",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final of(Lkotlin/reflect/KFunction;)Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lkotlin/reflect/KFunction<",
            "+TT;>;)",
            "Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "callable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    move-object v0, p1

    check-cast v0, Lkotlin/reflect/KCallable;

    invoke-static {v0}, Lkotlin/reflect/full/KCallables;->getExtensionReceiverParameter(Lkotlin/reflect/KCallable;)Lkotlin/reflect/KParameter;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    return-object v2

    .line 21
    :cond_10
    invoke-static {v0}, Lkotlin/reflect/full/KCallables;->getInstanceParameter(Lkotlin/reflect/KCallable;)Lkotlin/reflect/KParameter;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v1}, Lkotlin/reflect/KParameter;->getType()Lkotlin/reflect/KType;

    move-result-object v1

    invoke-static {v1}, Lcom/fasterxml/jackson/module/kotlin/TypesKt;->erasedType(Lkotlin/reflect/KType;)Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/JvmClassMappingKt;->getKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v1

    .line 24
    invoke-interface {v1}, Lkotlin/reflect/KClass;->isCompanion()Z

    move-result v3

    if-nez v3, :cond_2a

    return-object v2

    .line 27
    :cond_2a
    invoke-static {v0}, Lkotlin/reflect/jvm/KCallablesJvm;->isAccessible(Lkotlin/reflect/KCallable;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_34

    .line 28
    invoke-static {v0, v4}, Lkotlin/reflect/jvm/KCallablesJvm;->setAccessible(Lkotlin/reflect/KCallable;Z)V

    .line 32
    :cond_34
    :try_start_34
    invoke-interface {v1}, Lkotlin/reflect/KClass;->getObjectInstance()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 35
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0
    :try_end_43
    .catch Ljava/lang/IllegalAccessException; {:try_start_34 .. :try_end_43} :catch_44

    goto :goto_90

    :catch_44
    move-exception v0

    .line 38
    invoke-static {v1}, Lkotlin/jvm/JvmClassMappingKt;->getJavaClass(Lkotlin/reflect/KClass;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    const-string v3, "possibleCompanion.java.e\u2026osingClass.declaredFields"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    .line 53
    array-length v3, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_5b
    if-ge v6, v3, :cond_79

    aget-object v7, v1, v6

    move-object v8, v7

    check-cast v8, Ljava/lang/reflect/Field;

    .line 39
    invoke-virtual {v8}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "it.type"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Lkotlin/jvm/JvmClassMappingKt;->getKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v8

    invoke-interface {v8}, Lkotlin/reflect/KClass;->isCompanion()Z

    move-result v8

    if-eqz v8, :cond_76

    goto :goto_7a

    :cond_76
    add-int/lit8 v6, v6, 0x1

    goto :goto_5b

    :cond_79
    move-object v7, v2

    :goto_7a
    check-cast v7, Ljava/lang/reflect/Field;

    if-eqz v7, :cond_a4

    .line 41
    invoke-virtual {v7, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 44
    invoke-virtual {v7, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    if-eqz v1, :cond_a4

    move-object v0, v1

    .line 30
    :goto_90
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 48
    new-instance v3, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;

    invoke-direct {v3, p1, v0, v1, v2}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;-><init>(Lkotlin/reflect/KFunction;ZLjava/lang/Object;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 45
    :cond_a4
    throw v0
.end method
