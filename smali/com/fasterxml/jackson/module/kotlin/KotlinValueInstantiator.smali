###### Class com.fasterxml.jackson.module.kotlin.KotlinValueInstantiator (com.fasterxml.jackson.module.kotlin.KotlinValueInstantiator)
.class public final Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;
.super Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;
.source "KotlinValueInstantiator.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKotlinValueInstantiator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KotlinValueInstantiator.kt\ncom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,201:1\n1#2:202\n1858#3,2:203\n1741#3,3:205\n1860#3:213\n183#4,3:208\n12701#5,2:211\n11418#5:214\n11529#5,4:215\n*S KotlinDebug\n*F\n+ 1 KotlinValueInstantiator.kt\ncom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator\n*L\n66#1:203,2\n114#1:205,3\n66#1:213\n119#1:208,3\n124#1:211,2\n150#1:214\n150#1:215,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\nJ/\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u000e\u0010\u000f\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00110\u00102\u0006\u0010\u0012\u001a\u00020\u0013H\u0016\u00a2\u0006\u0002\u0010\u0014J\u000c\u0010\u0015\u001a\u00020\u0006*\u00020\u0011H\u0002J\u000c\u0010\u0016\u001a\u00020\u0006*\u00020\u0017H\u0002J\u000c\u0010\u0018\u001a\u00020\u0006*\u00020\u0019H\u0002J\u001a\u0010\u001a\u001a\u00020\u0006*\u0008\u0012\u0004\u0012\u00020\u001c0\u001b2\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u000c\u0010\u001f\u001a\u00020\u0006*\u00020 H\u0002J\u000c\u0010!\u001a\u00020\u0006*\u00020\u0011H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    d2 = {
        "Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;",
        "Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;",
        "src",
        "cache",
        "Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;",
        "nullToEmptyCollection",
        "",
        "nullToEmptyMap",
        "nullIsSameAsDefault",
        "strictNullChecks",
        "(Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V",
        "createFromObjectWith",
        "",
        "ctxt",
        "Lcom/fasterxml/jackson/databind/DeserializationContext;",
        "props",
        "",
        "Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;",
        "buffer",
        "Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;",
        "(Lcom/fasterxml/jackson/databind/DeserializationContext;[Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;)Ljava/lang/Object;",
        "hasInjectableValueId",
        "isGenericTypeVar",
        "Lkotlin/reflect/KType;",
        "isPrimitive",
        "Lkotlin/reflect/KParameter;",
        "markedNonNullAt",
        "",
        "Lkotlin/reflect/KTypeProjection;",
        "index",
        "",
        "requireEmptyValue",
        "Lcom/fasterxml/jackson/databind/JavaType;",
        "skipNulls",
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
.field private final cache:Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;

.field private final nullIsSameAsDefault:Z

.field private final nullToEmptyCollection:Z

.field private final nullToEmptyMap:Z

.field private final strictNullChecks:Z


# direct methods
.method public constructor <init>(Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;ZZZZ)V
    .registers 8

    const-string v0, "src"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cache"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;-><init>(Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;)V

    .line 23
    iput-object p2, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->cache:Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;

    .line 24
    iput-boolean p3, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullToEmptyCollection:Z

    .line 25
    iput-boolean p4, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullToEmptyMap:Z

    .line 26
    iput-boolean p5, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullIsSameAsDefault:Z

    .line 27
    iput-boolean p6, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->strictNullChecks:Z

    return-void
.end method

.method private final hasInjectableValueId(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Z
    .registers 2

    .line 167
    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getInjectableValueId()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method private final isGenericTypeVar(Lkotlin/reflect/KType;)Z
    .registers 2

    .line 32
    invoke-static {p1}, Lkotlin/reflect/jvm/ReflectJvmMapping;->getJavaType(Lkotlin/reflect/KType;)Ljava/lang/reflect/Type;

    move-result-object p1

    instance-of p1, p1, Ljava/lang/reflect/TypeVariable;

    return p1
.end method

.method private final isPrimitive(Lkotlin/reflect/KParameter;)Z
    .registers 3

    .line 161
    invoke-interface {p1}, Lkotlin/reflect/KParameter;->getType()Lkotlin/reflect/KType;

    move-result-object p1

    invoke-static {p1}, Lkotlin/reflect/jvm/ReflectJvmMapping;->getJavaType(Lkotlin/reflect/KType;)Ljava/lang/reflect/Type;

    move-result-object p1

    .line 162
    instance-of v0, p1, Ljava/lang/Class;

    if-eqz v0, :cond_13

    check-cast p1, Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result p1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    return p1
.end method

.method private final markedNonNullAt(Ljava/util/List;I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/reflect/KTypeProjection;",
            ">;I)Z"
        }
    .end annotation

    .line 34
    invoke-static {p1, p2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/reflect/KTypeProjection;

    const/4 p2, 0x0

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Lkotlin/reflect/KTypeProjection;->getType()Lkotlin/reflect/KType;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lkotlin/reflect/KType;->isMarkedNullable()Z

    move-result p1

    if-nez p1, :cond_16

    const/4 p2, 0x1

    :cond_16
    return p2
.end method

.method private final requireEmptyValue(Lcom/fasterxml/jackson/databind/JavaType;)Z
    .registers 3

    .line 30
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullToEmptyCollection:Z

    if-eqz v0, :cond_a

    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/JavaType;->isCollectionLikeType()Z

    move-result v0

    if-nez v0, :cond_14

    :cond_a
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullToEmptyMap:Z

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/JavaType;->isMapLikeType()Z

    move-result p1

    if-eqz p1, :cond_16

    :cond_14
    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method private final skipNulls(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Z
    .registers 3

    .line 37
    iget-boolean v0, p0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->nullIsSameAsDefault:Z

    if-nez v0, :cond_13

    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getMetadata()Lcom/fasterxml/jackson/databind/PropertyMetadata;

    move-result-object p1

    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/PropertyMetadata;->getValueNulls()Lcom/fasterxml/jackson/annotation/Nulls;

    move-result-object p1

    sget-object v0, Lcom/fasterxml/jackson/annotation/Nulls;->SKIP:Lcom/fasterxml/jackson/annotation/Nulls;

    if-ne p1, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p1, 0x1

    :goto_14
    return p1
.end method


# virtual methods
.method public createFromObjectWith(Lcom/fasterxml/jackson/databind/DeserializationContext;[Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;)Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "ctxt"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "props"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "buffer"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget-object v4, v0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->cache:Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;

    iget-object v5, v0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->_withArgsCreator:Lcom/fasterxml/jackson/databind/introspect/AnnotatedWithParams;

    const-string v6, "_withArgsCreator"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/module/kotlin/ReflectionCache;->valueCreatorFromJava(Lcom/fasterxml/jackson/databind/introspect/AnnotatedWithParams;)Lcom/fasterxml/jackson/module/kotlin/ValueCreator;

    move-result-object v4

    if-nez v4, :cond_2b

    .line 45
    invoke-super/range {p0 .. p3}, Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;->createFromObjectWith(Lcom/fasterxml/jackson/databind/DeserializationContext;[Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 52
    :cond_2b
    instance-of v5, v4, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_48

    .line 53
    array-length v5, v2

    add-int/2addr v5, v6

    .line 55
    new-array v8, v5, [Lkotlin/reflect/KParameter;

    .line 56
    move-object v9, v4

    check-cast v9, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;

    invoke-virtual {v9}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->getInstanceParameter()Lkotlin/reflect/KParameter;

    move-result-object v10

    aput-object v10, v8, v7

    .line 57
    new-array v5, v5, [Ljava/lang/Object;

    .line 58
    invoke-virtual {v9}, Lcom/fasterxml/jackson/module/kotlin/MethodValueCreator;->getCompanionObjectInstance()Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v5, v7

    move v9, v6

    goto :goto_4e

    .line 60
    :cond_48
    array-length v5, v2

    .line 62
    new-array v8, v5, [Lkotlin/reflect/KParameter;

    .line 63
    new-array v5, v5, [Ljava/lang/Object;

    move v9, v7

    .line 66
    :goto_4e
    invoke-virtual {v4}, Lcom/fasterxml/jackson/module/kotlin/ValueCreator;->getValueParameters()Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .line 204
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v11, v7

    :goto_59
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_28c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v11, 0x1

    if-gez v11, :cond_6a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_6a
    check-cast v12, Lkotlin/reflect/KParameter;

    .line 67
    aget-object v11, v2, v11

    .line 68
    invoke-virtual {v3, v11}, Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;->hasParameter(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Z

    move-result v14

    xor-int/2addr v14, v6

    if-eqz v14, :cond_7c

    .line 70
    invoke-interface {v12}, Lkotlin/reflect/KParameter;->isOptional()Z

    move-result v15

    if-eqz v15, :cond_7c

    goto :goto_b7

    .line 74
    :cond_7c
    invoke-interface {v12}, Lkotlin/reflect/KParameter;->getType()Lkotlin/reflect/KType;

    move-result-object v15

    const/16 v16, 0x0

    if-eqz v14, :cond_a5

    .line 75
    invoke-direct {v0, v12}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->isPrimitive(Lkotlin/reflect/KParameter;)Z

    move-result v17

    if-nez v17, :cond_a5

    invoke-direct {v0, v11}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->hasInjectableValueId(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Z

    move-result v17

    if-eqz v17, :cond_91

    goto :goto_a5

    .line 82
    :cond_91
    invoke-interface {v15}, Lkotlin/reflect/KType;->isMarkedNullable()Z

    move-result v17

    if-eqz v17, :cond_9a

    :cond_97
    move-object/from16 v6, v16

    goto :goto_ba

    .line 87
    :cond_9a
    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getValueDeserializer()Lcom/fasterxml/jackson/databind/JsonDeserializer;

    move-result-object v6

    if-eqz v6, :cond_97

    invoke-virtual {v6, v1}, Lcom/fasterxml/jackson/databind/JsonDeserializer;->getAbsentValue(Lcom/fasterxml/jackson/databind/DeserializationContext;)Ljava/lang/Object;

    move-result-object v6

    goto :goto_ba

    .line 76
    :cond_a5
    :goto_a5
    invoke-virtual {v3, v11}, Lcom/fasterxml/jackson/databind/deser/impl/PropertyValueBuffer;->getParameter(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_ba

    .line 77
    invoke-direct {v0, v11}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->skipNulls(Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;)Z

    move-result v18

    if-eqz v18, :cond_ba

    invoke-interface {v12}, Lkotlin/reflect/KParameter;->isOptional()Z

    move-result v18

    if-eqz v18, :cond_ba

    :goto_b7
    move v11, v13

    const/4 v6, 0x1

    goto :goto_59

    .line 91
    :cond_ba
    :goto_ba
    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getType()Lcom/fasterxml/jackson/databind/JavaType;

    move-result-object v7

    .line 93
    const-string v2, "MissingKotlinParameterEx\u2026alueClass, jsonProp.name)"

    const-string v3, "jsonProp.name"

    move-object/from16 v19, v10

    const-string v10, "Instantiation of "

    if-nez v6, :cond_14e

    move/from16 v20, v13

    .line 94
    const-string v13, "propType"

    invoke-static {v7, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v7}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->requireEmptyValue(Lcom/fasterxml/jackson/databind/JavaType;)Z

    move-result v7

    if-eqz v7, :cond_e5

    .line 95
    new-instance v2, Lcom/fasterxml/jackson/databind/deser/impl/NullsAsEmptyProvider;

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getValueDeserializer()Lcom/fasterxml/jackson/databind/JsonDeserializer;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/fasterxml/jackson/databind/deser/impl/NullsAsEmptyProvider;-><init>(Lcom/fasterxml/jackson/databind/JsonDeserializer;)V

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/deser/impl/NullsAsEmptyProvider;->getNullValue(Lcom/fasterxml/jackson/databind/DeserializationContext;)Ljava/lang/Object;

    move-result-object v6

    const/4 v1, 0x0

    goto/16 :goto_278

    :cond_e5
    if-eqz v14, :cond_ed

    .line 97
    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->isRequired()Z

    move-result v7

    if-nez v7, :cond_fb

    .line 100
    :cond_ed
    invoke-interface {v15}, Lkotlin/reflect/KType;->isMarkedNullable()Z

    move-result v7

    if-nez v7, :cond_273

    invoke-direct {v0, v15}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->isGenericTypeVar(Lkotlin/reflect/KType;)Z

    move-result v7

    if-eqz v7, :cond_fb

    goto/16 :goto_273

    .line 101
    :cond_fb
    new-instance v4, Lcom/fasterxml/jackson/module/kotlin/MissingKotlinParameterException;

    .line 103
    invoke-virtual/range {p1 .. p1}, Lcom/fasterxml/jackson/databind/DeserializationContext;->getParser()Lcom/fasterxml/jackson/core/JsonParser;

    move-result-object v1

    .line 104
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->getValueTypeDesc()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " value failed for JSON property "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " due to missing (therefore NULL) value for creator parameter "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v12}, Lkotlin/reflect/KParameter;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " which is a non-nullable type"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 101
    invoke-direct {v4, v12, v1, v5}, Lcom/fasterxml/jackson/module/kotlin/MissingKotlinParameterException;-><init>(Lkotlin/reflect/KParameter;Lcom/fasterxml/jackson/core/JsonParser;Ljava/lang/String;)V

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonMappingException;

    .line 105
    invoke-virtual/range {p0 .. p0}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->getValueClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v1, v5}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->wrapWithPath(Lcom/fasterxml/jackson/databind/JsonMappingException;Ljava/lang/Object;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonMappingException;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Throwable;

    throw v1

    :cond_14e
    move/from16 v20, v13

    .line 108
    iget-boolean v13, v0, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->strictNullChecks:Z

    if-eqz v13, :cond_273

    .line 109
    invoke-interface {v15}, Lkotlin/reflect/KType;->getArguments()Ljava/util/List;

    move-result-object v13

    .line 114
    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JavaType;->isCollectionLikeType()Z

    move-result v14

    if-eqz v14, :cond_19c

    const/4 v14, 0x0

    invoke-direct {v0, v13, v14}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->markedNonNullAt(Ljava/util/List;I)Z

    move-result v21

    if-eqz v21, :cond_19c

    move-object v14, v6

    check-cast v14, Ljava/util/Collection;

    check-cast v14, Ljava/lang/Iterable;

    .line 205
    instance-of v1, v14, Ljava/util/Collection;

    if-eqz v1, :cond_178

    move-object v1, v14

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_178

    goto :goto_19c

    .line 206
    :cond_178
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_17c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_19c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_17c

    const/4 v14, 0x0

    .line 116
    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KTypeProjection;

    invoke-virtual {v1}, Lkotlin/reflect/KTypeProjection;->getType()Lkotlin/reflect/KType;

    move-result-object v16

    const-string v1, "collection"

    move-object/from16 v23, v16

    move-object/from16 v16, v1

    move-object/from16 v1, v23

    goto :goto_19e

    :cond_19c
    :goto_19c
    move-object/from16 v1, v16

    .line 119
    :goto_19e
    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JavaType;->isMapLikeType()Z

    move-result v14

    if-eqz v14, :cond_1dd

    const/4 v14, 0x1

    invoke-direct {v0, v13, v14}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->markedNonNullAt(Ljava/util/List;I)Z

    move-result v21

    if-eqz v21, :cond_1dd

    move-object v14, v6

    check-cast v14, Ljava/util/Map;

    .line 208
    invoke-interface {v14}, Ljava/util/Map;->isEmpty()Z

    move-result v21

    if-eqz v21, :cond_1b5

    goto :goto_1dd

    .line 209
    :cond_1b5
    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_1bd
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_1dd

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/util/Map$Entry;

    .line 119
    invoke-interface/range {v21 .. v21}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v21

    if-nez v21, :cond_1bd

    const/4 v1, 0x1

    .line 121
    invoke-interface {v13, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lkotlin/reflect/KTypeProjection;

    invoke-virtual {v14}, Lkotlin/reflect/KTypeProjection;->getType()Lkotlin/reflect/KType;

    move-result-object v14

    const-string v16, "map"

    goto :goto_1e2

    :cond_1dd
    :goto_1dd
    move-object/from16 v21, v1

    const/4 v1, 0x1

    move-object/from16 v14, v21

    .line 124
    :goto_1e2
    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JavaType;->isArrayType()Z

    move-result v7

    if-eqz v7, :cond_216

    const/4 v7, 0x0

    invoke-direct {v0, v13, v7}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->markedNonNullAt(Ljava/util/List;I)Z

    move-result v17

    if-eqz v17, :cond_212

    move-object v1, v6

    check-cast v1, [Ljava/lang/Object;

    .line 211
    array-length v7, v1

    move-object/from16 v21, v6

    const/4 v6, 0x0

    :goto_1f6
    if-ge v6, v7, :cond_218

    aget-object v22, v1, v6

    if-nez v22, :cond_20a

    const/4 v1, 0x0

    .line 126
    invoke-interface {v13, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlin/reflect/KTypeProjection;

    invoke-virtual {v6}, Lkotlin/reflect/KTypeProjection;->getType()Lkotlin/reflect/KType;

    move-result-object v14

    const-string v16, "array"

    goto :goto_219

    :cond_20a
    move-object/from16 v22, v1

    const/4 v1, 0x0

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, v22

    goto :goto_1f6

    :cond_212
    move-object/from16 v21, v6

    move v1, v7

    goto :goto_219

    :cond_216
    move-object/from16 v21, v6

    :cond_218
    const/4 v1, 0x0

    :goto_219
    if-eqz v16, :cond_276

    if-nez v14, :cond_21e

    goto :goto_276

    .line 130
    :cond_21e
    new-instance v1, Lcom/fasterxml/jackson/module/kotlin/MissingKotlinParameterException;

    .line 132
    invoke-virtual/range {p1 .. p1}, Lcom/fasterxml/jackson/databind/DeserializationContext;->getParser()Lcom/fasterxml/jackson/core/JsonParser;

    move-result-object v4

    .line 133
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " failed for JSON property "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " due to null value in a "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " that does not allow null values"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 130
    invoke-direct {v1, v12, v4, v5}, Lcom/fasterxml/jackson/module/kotlin/MissingKotlinParameterException;-><init>(Lkotlin/reflect/KParameter;Lcom/fasterxml/jackson/core/JsonParser;Ljava/lang/String;)V

    check-cast v1, Lcom/fasterxml/jackson/databind/JsonMappingException;

    .line 134
    invoke-virtual/range {p0 .. p0}, Lcom/fasterxml/jackson/module/kotlin/KotlinValueInstantiator;->getValueClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/deser/SettableBeanProperty;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v4, v5}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->wrapWithPath(Lcom/fasterxml/jackson/databind/JsonMappingException;Ljava/lang/Object;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonMappingException;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Throwable;

    throw v1

    :cond_273
    :goto_273
    move-object/from16 v21, v6

    const/4 v1, 0x0

    :cond_276
    :goto_276
    move-object/from16 v6, v21

    .line 138
    :goto_278
    aput-object v6, v5, v9

    .line 139
    aput-object v12, v8, v9

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move v7, v1

    move-object/from16 v10, v19

    move/from16 v11, v20

    const/4 v6, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_59

    :cond_28c
    move v1, v7

    .line 143
    array-length v2, v5

    if-ne v9, v2, :cond_29b

    instance-of v2, v4, Lcom/fasterxml/jackson/module/kotlin/ConstructorValueCreator;

    if-eqz v2, :cond_29b

    move-object/from16 v2, p1

    .line 145
    invoke-super {v0, v2, v5}, Lcom/fasterxml/jackson/databind/deser/std/StdValueInstantiator;->createFromObjectWith(Lcom/fasterxml/jackson/databind/DeserializationContext;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2d0

    :cond_29b
    move-object/from16 v2, p1

    .line 147
    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/module/kotlin/ValueCreator;->checkAccessibility(Lcom/fasterxml/jackson/databind/DeserializationContext;)V

    .line 149
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 214
    new-instance v3, Ljava/util/ArrayList;

    array-length v6, v8

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 216
    array-length v6, v8

    move v7, v1

    :goto_2af
    if-ge v7, v6, :cond_2c8

    aget-object v9, v8, v7

    add-int/lit8 v10, v1, 0x1

    if-eqz v9, :cond_2bf

    .line 152
    move-object v11, v2

    check-cast v11, Ljava/util/Map;

    aget-object v1, v5, v1

    invoke-interface {v11, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    :cond_2bf
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-interface {v3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move v1, v10

    goto :goto_2af

    .line 218
    :cond_2c8
    check-cast v3, Ljava/util/List;

    .line 155
    check-cast v2, Ljava/util/Map;

    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/module/kotlin/ValueCreator;->callBy(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v1

    :goto_2d0
    return-object v1
.end method
