###### Class com.fasterxml.jackson.module.kotlin.JavaToKotlinDurationConverter (com.fasterxml.jackson.module.kotlin.JavaToKotlinDurationConverter)
.class public final Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;
.super Lcom/fasterxml/jackson/databind/util/StdConverter;
.source "Converters.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/databind/util/StdConverter<",
        "Ljava/time/Duration;",
        "Lkotlin/time/Duration;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u00c0\u0002\u0018\u00002\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0004J \u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\u0002H\u0016\u00f8\u0001\u0000\u00f8\u0001\u0001\u00f8\u0001\u0002\u00a2\u0006\u0004\u0008\r\u0010\u000eR$\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u00068FX\u0086\u0084\u0002\u00f8\u0001\u0000\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008\u00f8\u0001\u0000\u0082\u0002\u000f\n\u0002\u0008\u0019\n\u0002\u0008!\n\u0005\u0008\u00a1\u001e0\u0001\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;",
        "Lcom/fasterxml/jackson/databind/util/StdConverter;",
        "Ljava/time/Duration;",
        "Lkotlin/time/Duration;",
        "()V",
        "delegatingDeserializer",
        "Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;",
        "getDelegatingDeserializer",
        "()Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;",
        "delegatingDeserializer$delegate",
        "Lkotlin/Lazy;",
        "convert",
        "value",
        "convert-5sfh64U",
        "(Ljava/time/Duration;)J",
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
.field public static final INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;

.field private static final delegatingDeserializer$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;-><init>()V

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;

    .line 42
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;->delegatingDeserializer$delegate:Lkotlin/Lazy;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/fasterxml/jackson/databind/util/StdConverter;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic convert(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 39
    check-cast p1, Ljava/time/Duration;

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;->convert-5sfh64U(Ljava/time/Duration;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lkotlin/time/Duration;->box-impl(J)Lkotlin/time/Duration;

    move-result-object p1

    return-object p1
.end method

.method public convert-5sfh64U(Ljava/time/Duration;)J
    .registers 6

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p1}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v0

    sget-object v2, Lkotlin/time/DurationUnit;->SECONDS:Lkotlin/time/DurationUnit;

    invoke-static {v0, v1, v2}, Lkotlin/time/DurationKt;->toDuration(JLkotlin/time/DurationUnit;)J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/time/Duration;->getNano()I

    move-result p1

    sget-object v2, Lkotlin/time/DurationUnit;->NANOSECONDS:Lkotlin/time/DurationUnit;

    invoke-static {p1, v2}, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lkotlin/time/Duration;->plus-LRDsOJo(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final getDelegatingDeserializer()Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer<",
            "Lkotlin/time/Duration;",
            ">;"
        }
    .end annotation

    .line 42
    sget-object v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;->delegatingDeserializer$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;

    return-object v0
.end method

###### Class com.fasterxml.jackson.module.kotlin.JavaToKotlinDurationConverter$delegatingDeserializer$2 (com.fasterxml.jackson.module.kotlin.JavaToKotlinDurationConverter$delegatingDeserializer$2)
.class final Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Converters.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer<",
        "Lkotlin/time/Duration;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u0010\u0012\u000c\u0012\n \u0003*\u0004\u0018\u00010\u00020\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;",
        "Lkotlin/time/Duration;",
        "kotlin.jvm.PlatformType",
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


# static fields
.field public static final INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;

    invoke-direct {v0}, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;-><init>()V

    sput-object v0, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer<",
            "Lkotlin/time/Duration;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;

    sget-object v1, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;->INSTANCE:Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter;

    check-cast v1, Lcom/fasterxml/jackson/databind/util/Converter;

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;-><init>(Lcom/fasterxml/jackson/databind/util/Converter;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 42
    invoke-virtual {p0}, Lcom/fasterxml/jackson/module/kotlin/JavaToKotlinDurationConverter$delegatingDeserializer$2;->invoke()Lcom/fasterxml/jackson/databind/deser/std/StdDelegatingDeserializer;

    move-result-object v0

    return-object v0
.end method
