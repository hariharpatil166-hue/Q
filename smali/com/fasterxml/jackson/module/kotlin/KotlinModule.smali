###### Class com.fasterxml.jackson.module.kotlin.KotlinModule (com.fasterxml.jackson.module.kotlin.KotlinModule)
.class public final Lcom/fasterxml/jackson/module/kotlin/KotlinModule;
.super Lcom/fasterxml/jackson/databind/module/SimpleModule;
.source "KotlinModule.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;,
        Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;,
        Lcom/fasterxml/jackson/module/kotlin/KotlinModule$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 &2\u00020\u0001:\u0002%&B\u001f\u0008\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007B\'\u0008\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\tB\u000f\u0008\u0012\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cBW\u0008\u0007\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0010\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0011\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0012J\u0010\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0016R\u0018\u0010\u0013\u001a\u000c\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u00150\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0017R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0017R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u000f\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0017R\u0011\u0010\u0011\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0017R\u0011\u0010\u0010\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010\u0017\u00a8\u0006\'"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/KotlinModule;",
        "Lcom/fasterxml/jackson/databind/module/SimpleModule;",
        "reflectionCacheSize",
        "",
        "nullToEmptyCollection",
        "",
        "nullToEmptyMap",
        "(IZZ)V",
        "nullIsSameAsDefault",
        "(IZZZ)V",
        "builder",
        "Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;",
        "(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;)V",
        "singletonSupport",
        "Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;",
        "strictNullChecks",
        "useKotlinPropertyNameForGetter",
        "useJavaDurationConversion",
        "(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZ)V",
        "ignoredClassesForImplyingJsonCreator",
        "",
        "Lkotlin/reflect/KClass;",
        "getNullIsSameAsDefault",
        "()Z",
        "getNullToEmptyCollection",
        "getNullToEmptyMap",
        "getReflectionCacheSize",
        "()I",
        "getSingletonSupport",
        "()Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;",
        "getStrictNullChecks",
        "getUseJavaDurationConversion",
        "getUseKotlinPropertyNameForGetter",
        "setupModule",
        "",
        "context",
        "Lcom/fasterxml/jackson/databind/Module$SetupContext;",
        "Builder",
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
.field public static final Companion:Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;

.field public static final serialVersionUID:J = 0x2L


# instance fields
.field private final ignoredClassesForImplyingJsonCreator:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lkotlin/reflect/KClass<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final nullIsSameAsDefault:Z

.field private final nullToEmptyCollection:Z

.field private final nullToEmptyMap:Z

.field private final reflectionCacheSize:I

.field private final singletonSupport:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

.field private final strictNullChecks:Z

.field private final useJavaDurationConversion:Z

.field private final useKotlinPropertyNameForGetter:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->Companion:Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 12
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->WARNING:Lkotlin/DeprecationLevel;
        message = "Use KotlinModule.Builder instead of named constructor parameters."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "KotlinModule.Builder()\n            .withReflectionCacheSize(reflectionCacheSize)\n            .configure(KotlinFeature.NullToEmptyCollection, nullToEmptyCollection)\n            .configure(KotlinFeature.NullToEmptyMap, nullToEmptyMap)\n            .configure(KotlinFeature.NullIsSameAsDefault, nullIsSameAsDefault)\n            .configure(KotlinFeature.SingletonSupport, singletonSupport)\n            .configure(KotlinFeature.StrictNullChecks, strictNullChecks)\n            .build()"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    const/16 v9, 0xff

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public synthetic constructor <init>(IZZ)V
    .registers 5
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->HIDDEN:Lkotlin/DeprecationLevel;
        message = "For ABI compatibility"
    .end annotation

    .line 85
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;-><init>()V

    .line 86
    invoke-virtual {v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->withReflectionCacheSize(I)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 87
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyCollection:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0, p2}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 88
    sget-object p2, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyMap:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, p2, p3}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 89
    sget-object p2, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullIsSameAsDefault:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, p2}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->disable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 84
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;)V

    return-void
.end method

.method public synthetic constructor <init>(IZZZ)V
    .registers 6
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->HIDDEN:Lkotlin/DeprecationLevel;
        message = "For ABI compatibility"
    .end annotation

    .line 99
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;-><init>()V

    .line 100
    invoke-virtual {v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->withReflectionCacheSize(I)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 101
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyCollection:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0, p2}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 102
    sget-object p2, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyMap:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, p2, p3}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 103
    sget-object p2, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullIsSameAsDefault:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, p2, p4}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    .line 98
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;)V

    return-void
.end method

.method public constructor <init>(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZ)V
    .registers 11
    .annotation runtime Lkotlin/Deprecated;
        level = .enum Lkotlin/DeprecationLevel;->WARNING:Lkotlin/DeprecationLevel;
        message = "Use KotlinModule.Builder instead of named constructor parameters."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "KotlinModule.Builder()\n            .withReflectionCacheSize(reflectionCacheSize)\n            .configure(KotlinFeature.NullToEmptyCollection, nullToEmptyCollection)\n            .configure(KotlinFeature.NullToEmptyMap, nullToEmptyMap)\n            .configure(KotlinFeature.NullIsSameAsDefault, nullIsSameAsDefault)\n            .configure(KotlinFeature.SingletonSupport, singletonSupport)\n            .configure(KotlinFeature.StrictNullChecks, strictNullChecks)\n            .build()"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    const-string v0, "singletonSupport"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    const-class v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/PackageVersion;->VERSION:Lcom/fasterxml/jackson/core/Version;

    invoke-direct {p0, v0, v1}, Lcom/fasterxml/jackson/databind/module/SimpleModule;-><init>(Ljava/lang/String;Lcom/fasterxml/jackson/core/Version;)V

    .line 55
    iput p1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->reflectionCacheSize:I

    .line 56
    iput-boolean p2, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyCollection:Z

    .line 57
    iput-boolean p3, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyMap:Z

    .line 58
    iput-boolean p4, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullIsSameAsDefault:Z

    .line 59
    iput-object p5, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->singletonSupport:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    .line 60
    iput-boolean p6, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->strictNullChecks:Z

    .line 61
    iput-boolean p7, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useKotlinPropertyNameForGetter:Z

    .line 62
    iput-boolean p8, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useJavaDurationConversion:Z

    .line 70
    sget-object p1, Lkotlin/KotlinVersion;->CURRENT:Lkotlin/KotlinVersion;

    const/4 p2, 0x1

    const/4 p3, 0x5

    invoke-virtual {p1, p2, p3}, Lkotlin/KotlinVersion;->isAtLeast(II)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 121
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->ignoredClassesForImplyingJsonCreator:Ljava/util/Set;

    return-void

    .line 72
    :cond_31
    new-instance p1, Lcom/fasterxml/jackson/databind/JsonMappingException;

    .line 74
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "KotlinModule requires Kotlin version >= 1.5 - Found "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p3, Lkotlin/KotlinVersion;->CURRENT:Lkotlin/KotlinVersion;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 72
    invoke-direct {p1, p3, p2}, Lcom/fasterxml/jackson/databind/JsonMappingException;-><init>(Ljava/io/Closeable;Ljava/lang/String;)V

    throw p1
.end method

.method public synthetic constructor <init>(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 20

    move/from16 v0, p9

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_9

    const/16 v1, 0x200

    goto :goto_a

    :cond_9
    move v1, p1

    :goto_a
    and-int/lit8 v2, v0, 0x2

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    move v2, v3

    goto :goto_12

    :cond_11
    move v2, p2

    :goto_12
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_18

    move v4, v3

    goto :goto_19

    :cond_18
    move v4, p3

    :goto_19
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_1f

    move v5, v3

    goto :goto_20

    :cond_1f
    move v5, p4

    :goto_20
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_27

    .line 59
    sget-object v6, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->DISABLED:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    goto :goto_28

    :cond_27
    move-object v6, p5

    :goto_28
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_2e

    move v7, v3

    goto :goto_2f

    :cond_2e
    move v7, p6

    :goto_2f
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_35

    move v8, v3

    goto :goto_37

    :cond_35
    move/from16 v8, p7

    :goto_37
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_3c

    goto :goto_3e

    :cond_3c
    move/from16 v3, p8

    :goto_3e
    move-object p1, p0

    move p2, v1

    move p3, v2

    move p4, v4

    move p5, v5

    move-object p6, v6

    move/from16 p7, v7

    move/from16 p8, v8

    move/from16 p9, v3

    .line 54
    invoke-direct/range {p1 .. p9}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZ)V

    return-void
.end method

.method private constructor <init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;)V
    .registers 11

    .line 108
    invoke-virtual {p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->getReflectionCacheSize()I

    move-result v1

    .line 109
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyCollection:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v2

    .line 110
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyMap:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v3

    .line 111
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullIsSameAsDefault:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v4

    .line 113
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->SingletonSupport:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->CANONICALIZE:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    goto :goto_23

    .line 114
    :cond_21
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->DISABLED:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    :goto_23
    move-object v5, v0

    .line 116
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->StrictNullChecks:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v6

    .line 117
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->KotlinPropertyNameAsImplicitName:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v7

    .line 118
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->UseJavaDurationConversion:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p1, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v8

    move-object v0, p0

    .line 107
    invoke-direct/range {v0 .. v8}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(IZZZLcom/fasterxml/jackson/module/kotlin/SingletonSupport;ZZZ)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;)V

    return-void
.end method

.method private static final setupModule$addMixIn(Lcom/fasterxml/jackson/databind/Module$SetupContext;Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/databind/Module$SetupContext;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 163
    invoke-interface {p0, p1, p2}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->setMixInAnnotations(Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public final getNullIsSameAsDefault()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullIsSameAsDefault:Z

    return v0
.end method

.method public final getNullToEmptyCollection()Z
    .registers 2

    .line 56
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyCollection:Z

    return v0
.end method

.method public final getNullToEmptyMap()Z
    .registers 2

    .line 57
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyMap:Z

    return v0
.end method

.method public final getReflectionCacheSize()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->reflectionCacheSize:I

    return v0
.end method

.method public final getSingletonSupport()Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->singletonSupport:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    return-object v0
.end method

.method public final getStrictNullChecks()Z
    .registers 2

    .line 60
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->strictNullChecks:Z

    return v0
.end method

.method public final getUseJavaDurationConversion()Z
    .registers 2

    .line 62
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useJavaDurationConversion:Z

    return v0
.end method

.method public final getUseKotlinPropertyNameForGetter()Z
    .registers 2

    .line 61
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useKotlinPropertyNameForGetter:Z

    return v0
.end method

.method public setupModule(Lcom/fasterxml/jackson/databind/Module$SetupContext;)V
    .registers 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 124
    invoke-super {p0, p1}, Lcom/fasterxml/jackson/databind/module/SimpleModule;->setupModule(Lcom/fasterxml/jackson/databind/Module$SetupContext;)V

    .line 126
    sget-object v0, Lcom/fasterxml/jackson/databind/MapperFeature;->USE_ANNOTATIONS:Lcom/fasterxml/jackson/databind/MapperFeature;

    invoke-interface {p1, v0}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->isEnabled(Lcom/fasterxml/jackson/databind/MapperFeature;)Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 130
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;

    iget v1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->reflectionCacheSize:I

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;-><init>(I)V

    .line 132
    new-instance v7, Lcom/fasterxml/jackson/module/kotlin/KotlinInstantiators;

    iget-boolean v3, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyCollection:Z

    iget-boolean v4, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyMap:Z

    iget-boolean v5, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullIsSameAsDefault:Z

    iget-boolean v6, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->strictNullChecks:Z

    move-object v1, v7

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/fasterxml/jackson/module/kotlin/KotlinInstantiators;-><init>(Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V

    check-cast v7, Lcom/fasterxml/jackson/databind/deser/ValueInstantiators;

    invoke-interface {p1, v7}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addValueInstantiators(Lcom/fasterxml/jackson/databind/deser/ValueInstantiators;)V

    .line 134
    iget-object v1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->singletonSupport:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    sget-object v2, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_39

    goto :goto_40

    .line 137
    :cond_39
    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/KotlinBeanDeserializerModifier;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/KotlinBeanDeserializerModifier;

    check-cast v1, Lcom/fasterxml/jackson/databind/deser/BeanDeserializerModifier;

    invoke-interface {p1, v1}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addBeanDeserializerModifier(Lcom/fasterxml/jackson/databind/deser/BeanDeserializerModifier;)V

    .line 141
    :goto_40
    new-instance v8, Lcom/fasterxml/jackson/module/kotlin/KotlinAnnotationIntrospector;

    .line 144
    iget-boolean v4, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyCollection:Z

    .line 145
    iget-boolean v5, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullToEmptyMap:Z

    .line 146
    iget-boolean v6, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->nullIsSameAsDefault:Z

    .line 147
    iget-boolean v7, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useJavaDurationConversion:Z

    move-object v1, v8

    move-object v2, p1

    move-object v3, v0

    .line 141
    invoke-direct/range {v1 .. v7}, Lcom/fasterxml/jackson/module/kotlin/KotlinAnnotationIntrospector;-><init>(Lcom/fasterxml/jackson/databind/Module$SetupContext;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V

    check-cast v8, Lcom/fasterxml/jackson/databind/AnnotationIntrospector;

    invoke-interface {p1, v8}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->insertAnnotationIntrospector(Lcom/fasterxml/jackson/databind/AnnotationIntrospector;)V

    .line 150
    new-instance v1, Lcom/fasterxml/jackson/module/kotlin/KotlinNamesAnnotationIntrospector;

    .line 153
    iget-object v2, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->ignoredClassesForImplyingJsonCreator:Ljava/util/Set;

    .line 154
    iget-boolean v3, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useKotlinPropertyNameForGetter:Z

    .line 150
    invoke-direct {v1, p0, v0, v2, v3}, Lcom/fasterxml/jackson/module/kotlin/KotlinNamesAnnotationIntrospector;-><init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;Ljava/util/Set;Z)V

    check-cast v1, Lcom/fasterxml/jackson/databind/AnnotationIntrospector;

    .line 149
    invoke-interface {p1, v1}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->appendAnnotationIntrospector(Lcom/fasterxml/jackson/databind/AnnotationIntrospector;)V

    .line 157
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinDeserializers;

    iget-boolean v1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->useJavaDurationConversion:Z

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinDeserializers;-><init>(Z)V

    check-cast v0, Lcom/fasterxml/jackson/databind/deser/Deserializers;

    invoke-interface {p1, v0}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addDeserializers(Lcom/fasterxml/jackson/databind/deser/Deserializers;)V

    .line 158
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinKeyDeserializers;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/KotlinKeyDeserializers;

    check-cast v0, Lcom/fasterxml/jackson/databind/deser/KeyDeserializers;

    invoke-interface {p1, v0}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addKeyDeserializers(Lcom/fasterxml/jackson/databind/deser/KeyDeserializers;)V

    .line 159
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinSerializers;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinSerializers;-><init>()V

    check-cast v0, Lcom/fasterxml/jackson/databind/ser/Serializers;

    invoke-interface {p1, v0}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addSerializers(Lcom/fasterxml/jackson/databind/ser/Serializers;)V

    .line 160
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinKeySerializers;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinKeySerializers;-><init>()V

    check-cast v0, Lcom/fasterxml/jackson/databind/ser/Serializers;

    invoke-interface {p1, v0}, Lcom/fasterxml/jackson/databind/Module$SetupContext;->addKeySerializers(Lcom/fasterxml/jackson/databind/ser/Serializers;)V

    .line 167
    const-class v0, Lkotlin/ranges/IntRange;

    const-class v1, Lcom/fasterxml/jackson/module/kotlin/ClosedRangeMixin;

    invoke-static {p1, v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->setupModule$addMixIn(Lcom/fasterxml/jackson/databind/Module$SetupContext;Ljava/lang/Class;Ljava/lang/Class;)V

    .line 168
    const-class v0, Lkotlin/ranges/CharRange;

    const-class v1, Lcom/fasterxml/jackson/module/kotlin/ClosedRangeMixin;

    invoke-static {p1, v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->setupModule$addMixIn(Lcom/fasterxml/jackson/databind/Module$SetupContext;Ljava/lang/Class;Ljava/lang/Class;)V

    .line 169
    const-class v0, Lkotlin/ranges/LongRange;

    const-class v1, Lcom/fasterxml/jackson/module/kotlin/ClosedRangeMixin;

    invoke-static {p1, v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->setupModule$addMixIn(Lcom/fasterxml/jackson/databind/Module$SetupContext;Ljava/lang/Class;Ljava/lang/Class;)V

    .line 170
    const-class v0, Lkotlin/ranges/ClosedRange;

    const-class v1, Lcom/fasterxml/jackson/module/kotlin/ClosedRangeMixin;

    invoke-static {p1, v0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;->setupModule$addMixIn(Lcom/fasterxml/jackson/databind/Module$SetupContext;Ljava/lang/Class;Ljava/lang/Class;)V

    return-void

    .line 127
    :cond_a7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "The Jackson Kotlin module requires USE_ANNOTATIONS to be true or it cannot function"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.fasterxml.jackson.module.kotlin.KotlinModule.Builder (com.fasterxml.jackson.module.kotlin.KotlinModule$Builder)
.class public final Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
.super Ljava/lang/Object;
.source "KotlinModule.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/KotlinModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\n\u001a\u00020\u000bJ\u0016\u0010\u000c\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u000e\u0010\u0011\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u0012\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u000eJ\u0008\u0010\u0013\u001a\u00020\u0010H\u0007J\u0008\u0010\u0014\u001a\u00020\u0010H\u0007J\u0008\u0010\u0015\u001a\u00020\u0010H\u0007J\u0008\u0010\u0016\u001a\u00020\u0017H\u0007J\u0008\u0010\u0018\u001a\u00020\u0010H\u0007J\u000e\u0010\u0019\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000eJ\u0010\u0010\u001a\u001a\u00020\u00002\u0006\u0010\u001a\u001a\u00020\u0010H\u0007J\u0010\u0010\u001b\u001a\u00020\u00002\u0006\u0010\u001b\u001a\u00020\u0010H\u0007J\u0010\u0010\u001c\u001a\u00020\u00002\u0006\u0010\u001c\u001a\u00020\u0010H\u0007J\u0010\u0010\u0007\u001a\u00020\u00002\u0006\u0010\u0007\u001a\u00020\u0006H\u0007J\u0010\u0010\u001d\u001a\u00020\u00002\u0006\u0010\u001d\u001a\u00020\u0017H\u0007J\u0010\u0010\u001e\u001a\u00020\u00002\u0006\u0010\u001e\u001a\u00020\u0010H\u0007J\u000e\u0010\u001f\u001a\u00020\u00002\u0006\u0010\u0007\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0006@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006 "
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;",
        "",
        "()V",
        "bitSet",
        "Ljava/util/BitSet;",
        "<set-?>",
        "",
        "reflectionCacheSize",
        "getReflectionCacheSize",
        "()I",
        "build",
        "Lcom/fasterxml/jackson/module/kotlin/KotlinModule;",
        "configure",
        "feature",
        "Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;",
        "enabled",
        "",
        "disable",
        "enable",
        "getNullIsSameAsDefault",
        "getNullToEmptyCollection",
        "getNullToEmptyMap",
        "getSingletonSupport",
        "Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;",
        "getStrictNullChecks",
        "isEnabled",
        "nullIsSameAsDefault",
        "nullToEmptyCollection",
        "nullToEmptyMap",
        "singletonSupport",
        "strictNullChecks",
        "withReflectionCacheSize",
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
.field private final bitSet:Ljava/util/BitSet;

.field private reflectionCacheSize:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x200

    .line 174
    iput v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->reflectionCacheSize:I

    .line 177
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->Companion:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature$Companion;

    invoke-virtual {v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature$Companion;->getDefaults$jackson_module_kotlin()Ljava/util/BitSet;

    move-result-object v0

    iput-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->bitSet:Ljava/util/BitSet;

    return-void
.end method


# virtual methods
.method public final build()Lcom/fasterxml/jackson/module/kotlin/KotlinModule;
    .registers 3

    .line 314
    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule;-><init>(Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public final configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 4

    const-string v0, "feature"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_c

    .line 193
    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->enable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    goto :goto_10

    .line 194
    :cond_c
    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->disable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    :goto_10
    return-object p1
.end method

.method public final disable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3

    const-string v0, "feature"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    move-object v0, p0

    check-cast v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    .line 188
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->bitSet:Ljava/util/BitSet;

    invoke-virtual {p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->getBitSet$jackson_module_kotlin()Ljava/util/BitSet;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/BitSet;->andNot(Ljava/util/BitSet;)V

    return-object p0
.end method

.method public final enable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3

    const-string v0, "feature"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    move-object v0, p0

    check-cast v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    .line 184
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->bitSet:Ljava/util/BitSet;

    invoke-virtual {p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->getBitSet$jackson_module_kotlin()Ljava/util/BitSet;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    return-object p0
.end method

.method public final getNullIsSameAsDefault()Z
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use isEnabled(NullIsSameAsDefault) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "isEnabled(KotlinFeature.NullIsSameAsDefault)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 255
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullIsSameAsDefault:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    return v0
.end method

.method public final getNullToEmptyCollection()Z
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use isEnabled(NullToEmptyCollection) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "isEnabled(KotlinFeature.NullToEmptyCollection)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 215
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyCollection:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    return v0
.end method

.method public final getNullToEmptyMap()Z
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use isEnabled(NullToEmptyMap) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "isEnabled(KotlinFeature.NullToEmptyMap)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 235
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyMap:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    return v0
.end method

.method public final getReflectionCacheSize()I
    .registers 2

    .line 174
    iget v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->reflectionCacheSize:I

    return v0
.end method

.method public final getSingletonSupport()Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use isEnabled(SingletonSupport) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "isEnabled(KotlinFeature.SingletonSupport)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 276
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->SingletonSupport:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->CANONICALIZE:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    goto :goto_d

    .line 277
    :cond_b
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->DISABLED:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    :goto_d
    return-object v0
.end method

.method public final getStrictNullChecks()Z
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use isEnabled(StrictNullChecks) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "isEnabled(KotlinFeature.StrictNullChecks)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 301
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->StrictNullChecks:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z

    move-result v0

    return v0
.end method

.method public final isEnabled(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Z
    .registers 3

    const-string v0, "feature"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    iget-object v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->bitSet:Ljava/util/BitSet;

    invoke-virtual {p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->getBitSet$jackson_module_kotlin()Ljava/util/BitSet;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/BitSet;->intersects(Ljava/util/BitSet;)Z

    move-result p1

    return p1
.end method

.method public final nullIsSameAsDefault(Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use configure(NullIsSameAsDefault, enabled) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "configure(KotlinFeature.NullIsSameAsDefault, nullIsSameAsDefault)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 265
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullIsSameAsDefault:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final nullToEmptyCollection(Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use configure(NullToEmptyCollection, enabled) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "configure(KotlinFeature.NullToEmptyCollection, nullToEmptyCollection)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 225
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyCollection:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final nullToEmptyMap(Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use configure(NullToEmptyMap, enabled) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "configure(KotlinFeature.NullToEmptyMap, nullToEmptyMap)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 245
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->NullToEmptyMap:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final reflectionCacheSize(I)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 2
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use withReflectionCacheSize(reflectionCacheSize) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "withReflectionCacheSize(reflectionCacheSize)"
            imports = {}
        .end subannotation
    .end annotation

    .line 205
    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->withReflectionCacheSize(I)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final singletonSupport(Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use configure(SingletonSupport, enabled) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "configure(KotlinFeature.SingletonSupport, singletonSupport)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    const-string v0, "singletonSupport"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_17

    .line 289
    sget-object p1, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->SingletonSupport:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->enable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    goto :goto_1d

    .line 290
    :cond_17
    sget-object p1, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->SingletonSupport:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->disable(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    :goto_1d
    return-object p1
.end method

.method public final strictNullChecks(Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3
    .annotation runtime Lkotlin/Deprecated;
        message = "Deprecated, use configure(StrictNullChecks, enabled) instead."
        replaceWith = .subannotation Lkotlin/ReplaceWith;
            expression = "configure(KotlinFeature.StrictNullChecks, strictNullChecks)"
            imports = {
                "com.fasterxml.jackson.module.kotlin.KotlinFeature"
            }
        .end subannotation
    .end annotation

    .line 311
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;->StrictNullChecks:Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;

    invoke-virtual {p0, v0, p1}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->configure(Lcom/fasterxml/jackson/module/kotlin/KotlinFeature;Z)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final withReflectionCacheSize(I)Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
    .registers 3

    .line 179
    move-object v0, p0

    check-cast v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;

    .line 180
    iput p1, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;->reflectionCacheSize:I

    return-object p0
.end method

###### Class com.fasterxml.jackson.module.kotlin.KotlinModule.Builder.WhenMappings (com.fasterxml.jackson.module.kotlin.KotlinModule$Builder$WhenMappings)
.class public final synthetic Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder$WhenMappings;
.super Ljava/lang/Object;
.source "KotlinModule.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->values()[Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->CANONICALIZE:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    invoke-virtual {v1}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Builder$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method

###### Class com.fasterxml.jackson.module.kotlin.KotlinModule.Companion (com.fasterxml.jackson.module.kotlin.KotlinModule$Companion)
.class public final Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;
.super Ljava/lang/Object;
.source "KotlinModule.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/KotlinModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;",
        "",
        "()V",
        "serialVersionUID",
        "",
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

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$Companion;-><init>()V

    return-void
.end method

###### Class com.fasterxml.jackson.module.kotlin.KotlinModule.WhenMappings (com.fasterxml.jackson.module.kotlin.KotlinModule$WhenMappings)
.class public final synthetic Lcom/fasterxml/jackson/module/kotlin/KotlinModule$WhenMappings;
.super Ljava/lang/Object;
.source "KotlinModule.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/KotlinModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x6,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->values()[Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->DISABLED:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    invoke-virtual {v1}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->CANONICALIZE:Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;

    invoke-virtual {v1}, Lcom/fasterxml/jackson/module/kotlin/SingletonSupport;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/KotlinModule$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
