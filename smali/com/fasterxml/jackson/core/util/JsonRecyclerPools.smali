###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools (com.fasterxml.jackson.core.util.JsonRecyclerPools)
.class public final Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.super Ljava/lang/Object;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;,
        Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;,
        Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;,
        Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;,
        Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static defaultPool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 26
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;->threadLocalPool()Lcom/fasterxml/jackson/core/util/RecyclerPool;

    move-result-object v0

    return-object v0
.end method

.method public static newBoundedPool(I)Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 102
    invoke-static {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->construct(I)Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    move-result-object p0

    return-object p0
.end method

.method public static newConcurrentDequePool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    move-result-object v0

    return-object v0
.end method

.method public static newLockFreePool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 82
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    move-result-object v0

    return-object v0
.end method

.method public static nonRecyclingPool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 46
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;

    return-object v0
.end method

.method public static sharedBoundedPool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 91
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    return-object v0
.end method

.method public static sharedConcurrentDequePool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 55
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    return-object v0
.end method

.method public static sharedLockFreePool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 73
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    return-object v0
.end method

.method public static threadLocalPool()Lcom/fasterxml/jackson/core/util/RecyclerPool;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
            ">;"
        }
    .end annotation

    .line 36
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools.BoundedPool (com.fasterxml.jackson.core.util.JsonRecyclerPools$BoundedPool)
.class public Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BoundedPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase<",
        "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
        ">;"
    }
.end annotation


# static fields
.field protected static final GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 242
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;-><init>(I)V

    sput-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    return-void
.end method

.method protected constructor <init>(I)V
    .registers 2

    .line 247
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;-><init>(I)V

    return-void
.end method

.method public static construct(I)Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;
    .registers 4

    if-lez p0, :cond_8

    .line 254
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    invoke-direct {v0, p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;-><init>(I)V

    return-object v0

    .line 252
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "capacity must be > 0, was: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;
    .registers 2

    .line 259
    new-instance v0, Lcom/fasterxml/jackson/core/util/BufferRecycler;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/BufferRecycler;-><init>()V

    return-object v0
.end method

.method public bridge synthetic createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2

    .line 238
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$readResolve$0$com-fasterxml-jackson-core-util-JsonRecyclerPools$BoundedPool()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
    .registers 2

    .line 266
    iget v0, p0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->_serialization:I

    invoke-static {v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->construct(I)Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    move-result-object v0

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .registers 3

    .line 266
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->_resolveToShared(Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0;-><init>(Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;)V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0 (com.fasterxml.jackson.core.util.JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;


# direct methods
.method public synthetic constructor <init>(Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0;->f$0:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool$$ExternalSyntheticLambda0;->f$0:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;

    invoke-virtual {v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$BoundedPool;->lambda$readResolve$0$com-fasterxml-jackson-core-util-JsonRecyclerPools$BoundedPool()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools.ConcurrentDequePool (com.fasterxml.jackson.core.util.JsonRecyclerPools$ConcurrentDequePool)
.class public Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConcurrentDequePool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase<",
        "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
        ">;"
    }
.end annotation


# static fields
.field protected static final GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 170
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;-><init>(I)V

    sput-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    return-void
.end method

.method protected constructor <init>(I)V
    .registers 2

    .line 175
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;-><init>(I)V

    return-void
.end method

.method public static construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;
    .registers 2

    .line 179
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;-><init>(I)V

    return-object v0
.end method

.method static synthetic lambda$readResolve$0()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
    .registers 1

    .line 191
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;
    .registers 2

    .line 184
    new-instance v0, Lcom/fasterxml/jackson/core/util/BufferRecycler;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/BufferRecycler;-><init>()V

    return-object v0
.end method

.method public bridge synthetic createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2

    .line 166
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .registers 3

    .line 191
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->_resolveToShared(Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools$ConcurrentDequePool$$ExternalSyntheticLambda0 (com.fasterxml.jackson.core.util.JsonRecyclerPools$ConcurrentDequePool$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ConcurrentDequePool;->lambda$readResolve$0()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools.LockFreePool (com.fasterxml.jackson.core.util.JsonRecyclerPools$LockFreePool)
.class public Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LockFreePool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase<",
        "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
        ">;"
    }
.end annotation


# static fields
.field protected static final GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 206
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;-><init>(I)V

    sput-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    return-void
.end method

.method protected constructor <init>(I)V
    .registers 2

    .line 211
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;-><init>(I)V

    return-void
.end method

.method public static construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;
    .registers 2

    .line 215
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;-><init>(I)V

    return-object v0
.end method

.method static synthetic lambda$readResolve$0()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
    .registers 1

    .line 227
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->construct()Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;
    .registers 2

    .line 220
    new-instance v0, Lcom/fasterxml/jackson/core/util/BufferRecycler;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/BufferRecycler;-><init>()V

    return-object v0
.end method

.method public bridge synthetic createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2

    .line 202
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->createPooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .registers 3

    .line 227
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;

    invoke-virtual {p0, v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->_resolveToShared(Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools$LockFreePool$$ExternalSyntheticLambda0 (com.fasterxml.jackson.core.util.JsonRecyclerPools$LockFreePool$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    invoke-static {}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$LockFreePool;->lambda$readResolve$0()Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;

    move-result-object v0

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools.NonRecyclingPool (com.fasterxml.jackson.core.util.JsonRecyclerPools$NonRecyclingPool)
.class public Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NonRecyclingPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase<",
        "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
        ">;"
    }
.end annotation


# static fields
.field protected static final GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 146
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;-><init>()V

    sput-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 148
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase;-><init>()V

    return-void
.end method


# virtual methods
.method public acquirePooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;
    .registers 2

    .line 152
    new-instance v0, Lcom/fasterxml/jackson/core/util/BufferRecycler;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/BufferRecycler;-><init>()V

    return-object v0
.end method

.method public bridge synthetic acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2

    .line 141
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;->acquirePooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .registers 2

    .line 157
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$NonRecyclingPool;

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.util.JsonRecyclerPools.ThreadLocalPool (com.fasterxml.jackson.core.util.JsonRecyclerPools$ThreadLocalPool)
.class public Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase;
.source "JsonRecyclerPools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/JsonRecyclerPools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ThreadLocalPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase<",
        "Lcom/fasterxml/jackson/core/util/BufferRecycler;",
        ">;"
    }
.end annotation


# static fields
.field protected static final GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 122
    new-instance v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;-><init>()V

    sput-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 124
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase;-><init>()V

    return-void
.end method


# virtual methods
.method public acquirePooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;
    .registers 2

    .line 129
    invoke-static {}, Lcom/fasterxml/jackson/core/util/BufferRecyclers;->getBufferRecycler()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2

    .line 117
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;->acquirePooled()Lcom/fasterxml/jackson/core/util/BufferRecycler;

    move-result-object v0

    return-object v0
.end method

.method protected readResolve()Ljava/lang/Object;
    .registers 2

    .line 134
    sget-object v0, Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;->GLOBAL:Lcom/fasterxml/jackson/core/util/JsonRecyclerPools$ThreadLocalPool;

    return-object v0
.end method
