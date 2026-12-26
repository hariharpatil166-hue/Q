###### Class com.fasterxml.jackson.core.util.RecyclerPool (com.fasterxml.jackson.core.util.RecyclerPool)
.class public interface abstract Lcom/fasterxml/jackson/core/util/RecyclerPool;
.super Ljava/lang/Object;
.source "RecyclerPool.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase;,
        Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;"
    }
.end annotation


# virtual methods
.method public acquireAndLinkPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    .line 80
    invoke-interface {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool;->acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;->withPool(Lcom/fasterxml/jackson/core/util/RecyclerPool;)Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    return-object v0
.end method

.method public abstract acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

.method public abstract releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.BoundedPoolBase (com.fasterxml.jackson.core.util.RecyclerPool$BoundedPoolBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
.source "RecyclerPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BoundedPoolBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase<",
        "TP;>;"
    }
.end annotation


# static fields
.field public static final DEFAULT_CAPACITY:I = 0x64

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final transient capacity:I

.field private final transient pool:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "TP;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(I)V
    .registers 3

    .line 324
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;-><init>(I)V

    if-gtz p1, :cond_7

    const/16 p1, 0x64

    .line 325
    :cond_7
    iput p1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->capacity:I

    .line 326
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->pool:Ljava/util/concurrent/ArrayBlockingQueue;

    return-void
.end method


# virtual methods
.method public acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    .line 333
    iget-object v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->pool:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    if-nez v0, :cond_e

    .line 335
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    :cond_e
    return-object v0
.end method

.method public capacity()I
    .registers 2

    .line 348
    iget v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->capacity:I

    return v0
.end method

.method public releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    .line 342
    iget-object v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$BoundedPoolBase;->pool:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.ConcurrentDequePoolBase (com.fasterxml.jackson.core.util.RecyclerPool$ConcurrentDequePoolBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
.source "RecyclerPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ConcurrentDequePoolBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase<",
        "TP;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final transient pool:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "TP;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(I)V
    .registers 2

    .line 214
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;-><init>(I)V

    .line 215
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedDeque;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedDeque;-><init>()V

    iput-object p1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;->pool:Ljava/util/Deque;

    return-void
.end method


# virtual methods
.method public acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    .line 222
    iget-object v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;->pool:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    if-nez v0, :cond_e

    .line 224
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;->createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    :cond_e
    return-object v0
.end method

.method public releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$ConcurrentDequePoolBase;->pool:Ljava/util/Deque;

    invoke-interface {v0, p1}, Ljava/util/Deque;->offerLast(Ljava/lang/Object;)Z

    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.LockFreePoolBase (com.fasterxml.jackson.core.util.RecyclerPool$LockFreePoolBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;
.super Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
.source "RecyclerPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "LockFreePoolBase"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase<",
        "TP;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final transient head:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node<",
            "TP;>;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(I)V
    .registers 2

    .line 253
    invoke-direct {p0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;-><init>(I)V

    .line 254
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->head:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method public acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_28

    .line 266
    iget-object v1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->head:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    if-nez v1, :cond_13

    .line 268
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    return-object v0

    .line 270
    :cond_13
    iget-object v2, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->head:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v3, v1, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->next:Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    invoke-static {v2, v1, v3}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v0, 0x0

    .line 271
    iput-object v0, v1, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->next:Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    .line 272
    iget-object v0, v1, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->value:Ljava/lang/Object;

    check-cast v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    return-object v0

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 275
    :cond_28
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    return-object v0
.end method

.method public releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    .line 280
    new-instance v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    invoke-direct {v0, p1}, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;-><init>(Ljava/lang/Object;)V

    const/4 p1, 0x0

    :goto_6
    const/4 v1, 0x3

    if-ge p1, v1, :cond_21

    .line 282
    iget-object v1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->head:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    iput-object v1, v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->next:Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    .line 283
    iget-object v1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;->head:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v2, v0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->next:Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;

    invoke-static {v1, v2, v0}, Landroidx/lifecycle/LifecycleKt$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return-void

    :cond_1e
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_21
    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.LockFreePoolBase.Node (com.fasterxml.jackson.core.util.RecyclerPool$LockFreePoolBase$Node)
.class public Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;
.super Ljava/lang/Object;
.source "RecyclerPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Node"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field next:Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node<",
            "TP;>;"
        }
    .end annotation
.end field

.field final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TP;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    .line 293
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 294
    iput-object p1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$LockFreePoolBase$Node;->value:Ljava/lang/Object;

    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.NonRecyclingPoolBase (com.fasterxml.jackson.core.util.RecyclerPool$NonRecyclingPoolBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase;
.super Ljava/lang/Object;
.source "RecyclerPool.java"

# interfaces
.implements Lcom/fasterxml/jackson/core/util/RecyclerPool;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "NonRecyclingPoolBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Ljava/lang/Object;",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
        "TP;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public acquireAndLinkPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    .line 153
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$NonRecyclingPoolBase;->acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    return-object v0
.end method

.method public abstract acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

.method public releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.StatefulImplBase (com.fasterxml.jackson.core.util.RecyclerPool$StatefulImplBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;
.super Ljava/lang/Object;
.source "RecyclerPool.java"

# interfaces
.implements Lcom/fasterxml/jackson/core/util/RecyclerPool;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "StatefulImplBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Ljava/lang/Object;",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
        "TP;>;"
    }
.end annotation


# static fields
.field public static final SERIALIZATION_NON_SHARED:I = 0x1

.field public static final SERIALIZATION_SHARED:I = -0x1

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final _serialization:I


# direct methods
.method protected constructor <init>(I)V
    .registers 2

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    iput p1, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;->_serialization:I

    return-void
.end method


# virtual methods
.method protected _resolveToShared(Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;)Ljava/util/Optional;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase<",
            "TP;>;)",
            "Ljava/util/Optional<",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase<",
            "TP;>;>;"
        }
    .end annotation

    .line 191
    iget v0, p0, Lcom/fasterxml/jackson/core/util/RecyclerPool$StatefulImplBase;->_serialization:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    .line 192
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 194
    :cond_a
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public abstract createPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.ThreadLocalPoolBase (com.fasterxml.jackson.core.util.RecyclerPool$ThreadLocalPoolBase)
.class public abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase;
.super Ljava/lang/Object;
.source "RecyclerPool.java"

# interfaces
.implements Lcom/fasterxml/jackson/core/util/RecyclerPool;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ThreadLocalPoolBase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Ljava/lang/Object;",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
        "TP;>;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public acquireAndLinkPooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/fasterxml/jackson/core/util/RecyclerPool$ThreadLocalPoolBase;->acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;

    move-result-object v0

    return-object v0
.end method

.method public abstract acquirePooled()Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TP;"
        }
    .end annotation
.end method

.method public releasePooled(Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;)V"
        }
    .end annotation

    return-void
.end method

###### Class com.fasterxml.jackson.core.util.RecyclerPool.WithPool (com.fasterxml.jackson.core.util.RecyclerPool$WithPool)
.class public interface abstract Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
.super Ljava/lang/Object;
.source "RecyclerPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/util/RecyclerPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "WithPool"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool<",
        "TP;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract releaseToPool()V
.end method

.method public abstract withPool(Lcom/fasterxml/jackson/core/util/RecyclerPool;)Lcom/fasterxml/jackson/core/util/RecyclerPool$WithPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/fasterxml/jackson/core/util/RecyclerPool<",
            "TP;>;)TP;"
        }
    .end annotation
.end method
