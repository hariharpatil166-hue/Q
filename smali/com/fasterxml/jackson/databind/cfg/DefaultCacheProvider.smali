###### Class com.fasterxml.jackson.databind.cfg.DefaultCacheProvider (com.fasterxml.jackson.databind.cfg.DefaultCacheProvider)
.class public Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;
.super Ljava/lang/Object;
.source "DefaultCacheProvider.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/cfg/CacheProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
    }
.end annotation


# static fields
.field private static final DEFAULT:Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final _maxDeserializerCacheSize:I

.field protected final _maxSerializerCacheSize:I

.field protected final _maxTypeFactoryCacheSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 24
    new-instance v0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;

    const/16 v1, 0xfa0

    const/16 v2, 0xc8

    const/16 v3, 0x7d0

    invoke-direct {v0, v3, v1, v2}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;-><init>(III)V

    sput-object v0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->DEFAULT:Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;

    return-void
.end method

.method protected constructor <init>(III)V
    .registers 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxDeserializerCacheSize:I

    .line 57
    iput p2, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxSerializerCacheSize:I

    .line 58
    iput p3, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxTypeFactoryCacheSize:I

    return-void
.end method

.method public static builder()Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
    .registers 1

    .line 124
    new-instance v0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;

    invoke-direct {v0}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;-><init>()V

    return-object v0
.end method

.method public static defaultInstance()Lcom/fasterxml/jackson/databind/cfg/CacheProvider;
    .registers 1

    .line 71
    sget-object v0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->DEFAULT:Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;

    return-object v0
.end method


# virtual methods
.method protected _buildCache(I)Lcom/fasterxml/jackson/databind/util/LookupCache;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I)",
            "Lcom/fasterxml/jackson/databind/util/LookupCache<",
            "TK;TV;>;"
        }
    .end annotation

    shr-int/lit8 v0, p1, 0x2

    const/16 v1, 0x40

    .line 110
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 111
    new-instance v1, Lcom/fasterxml/jackson/databind/util/LRUMap;

    invoke-direct {v1, v0, p1}, Lcom/fasterxml/jackson/databind/util/LRUMap;-><init>(II)V

    return-object v1
.end method

.method public forDeserializerCache(Lcom/fasterxml/jackson/databind/DeserializationConfig;)Lcom/fasterxml/jackson/databind/util/LookupCache;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/databind/DeserializationConfig;",
            ")",
            "Lcom/fasterxml/jackson/databind/util/LookupCache<",
            "Lcom/fasterxml/jackson/databind/JavaType;",
            "Lcom/fasterxml/jackson/databind/JsonDeserializer<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 88
    iget p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxDeserializerCacheSize:I

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_buildCache(I)Lcom/fasterxml/jackson/databind/util/LookupCache;

    move-result-object p1

    return-object p1
.end method

.method public forSerializerCache(Lcom/fasterxml/jackson/databind/SerializationConfig;)Lcom/fasterxml/jackson/databind/util/LookupCache;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/databind/SerializationConfig;",
            ")",
            "Lcom/fasterxml/jackson/databind/util/LookupCache<",
            "Lcom/fasterxml/jackson/databind/util/TypeKey;",
            "Lcom/fasterxml/jackson/databind/JsonSerializer<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 93
    iget p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxSerializerCacheSize:I

    invoke-virtual {p0, p1}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_buildCache(I)Lcom/fasterxml/jackson/databind/util/LookupCache;

    move-result-object p1

    return-object p1
.end method

.method public forTypeFactory()Lcom/fasterxml/jackson/databind/util/LookupCache;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/databind/util/LookupCache<",
            "Ljava/lang/Object;",
            "Lcom/fasterxml/jackson/databind/JavaType;",
            ">;"
        }
    .end annotation

    .line 98
    iget v0, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_maxTypeFactoryCacheSize:I

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;->_buildCache(I)Lcom/fasterxml/jackson/databind/util/LookupCache;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.databind.cfg.DefaultCacheProvider.Builder (com.fasterxml.jackson.databind.cfg.DefaultCacheProvider$Builder)
.class public Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
.super Ljava/lang/Object;
.source "DefaultCacheProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private _maxDeserializerCacheSize:I

.field private _maxSerializerCacheSize:I

.field private _maxTypeFactoryCacheSize:I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;
    .registers 5

    .line 214
    new-instance v0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;

    iget v1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxDeserializerCacheSize:I

    iget v2, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxSerializerCacheSize:I

    iget v3, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxTypeFactoryCacheSize:I

    invoke-direct {v0, v1, v2, v3}, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider;-><init>(III)V

    return-object v0
.end method

.method public maxDeserializerCacheSize(I)Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
    .registers 3

    if-ltz p1, :cond_5

    .line 167
    iput p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxDeserializerCacheSize:I

    return-object p0

    .line 165
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set maxDeserializerCacheSize to a negative value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public maxSerializerCacheSize(I)Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
    .registers 3

    if-ltz p1, :cond_5

    .line 186
    iput p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxSerializerCacheSize:I

    return-object p0

    .line 184
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set maxSerializerCacheSize to a negative value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public maxTypeFactoryCacheSize(I)Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;
    .registers 3

    if-ltz p1, :cond_5

    .line 204
    iput p1, p0, Lcom/fasterxml/jackson/databind/cfg/DefaultCacheProvider$Builder;->_maxTypeFactoryCacheSize:I

    return-object p0

    .line 202
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot set maxTypeFactoryCacheSize to a negative value"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
