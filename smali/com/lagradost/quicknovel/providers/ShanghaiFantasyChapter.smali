###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyChapter (com.lagradost.quicknovel.providers.ShanghaiFantasyChapter)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;
.super Ljava/lang/Object;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0015\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\tJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000bJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0010J>\u0010\u0017\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00062\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0008H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001R\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000e\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;",
        "",
        "title",
        "",
        "permalink",
        "locked",
        "",
        "price",
        "",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V",
        "getLocked",
        "()Ljava/lang/Boolean;",
        "Ljava/lang/Boolean;",
        "getPermalink",
        "()Ljava/lang/String;",
        "getPrice",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getTitle",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;",
        "equals",
        "other",
        "hashCode",
        "toString",
        "app_release"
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
.field private final locked:Ljava/lang/Boolean;

.field private final permalink:Ljava/lang/String;

.field private final price:Ljava/lang/Integer;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V
    .registers 5

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 310
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    .line 311
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    .line 312
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    .line 313
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 309
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final component4()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;
    .registers 6

    new-instance v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getLocked()Ljava/lang/Boolean;
    .registers 2

    .line 312
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    return-object v0
.end method

.method public final getPermalink()Ljava/lang/String;
    .registers 2

    .line 311
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    return-object v0
.end method

.method public final getPrice()Ljava/lang/Integer;
    .registers 2

    .line 313
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 310
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->title:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->permalink:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->locked:Ljava/lang/Boolean;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->price:Ljava/lang/Integer;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ShanghaiFantasyChapter(title="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", permalink="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", locked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", price="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
