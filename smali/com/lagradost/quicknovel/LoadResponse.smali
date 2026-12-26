###### Class com.lagradost.quicknovel.LoadResponse (com.lagradost.quicknovel.LoadResponse)
.class public interface abstract Lcom/lagradost/quicknovel/LoadResponse;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0008\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0008f\u0018\u00002\u00020\u0001R\u0012\u0010\u0002\u001a\u00020\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0004\u0010\u0005R\u001a\u0010\u0006\u001a\u0004\u0018\u00010\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0007\u0010\u0005\"\u0004\u0008\u0008\u0010\tR\u0012\u0010\n\u001a\u00020\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u000b\u0010\u0005R\u001a\u0010\u000c\u001a\u0004\u0018\u00010\rX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R&\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0013X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0019\u0010\u0005\"\u0004\u0008\u001a\u0010\tR\u001a\u0010\u001b\u001a\u0004\u0018\u00010\rX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u001c\u0010\u000f\"\u0004\u0008\u001d\u0010\u0011R \u0010\u001e\u001a\n\u0012\u0004\u0012\u00020 \u0018\u00010\u001fX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008!\u0010\"\"\u0004\u0008#\u0010$R\u001a\u0010%\u001a\u0004\u0018\u00010&X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\'\u0010(\"\u0004\u0008)\u0010*R\u001a\u0010+\u001a\u0004\u0018\u00010\u0003X\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008,\u0010\u0005\"\u0004\u0008-\u0010\tR \u0010.\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u001fX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u0008/\u0010\"\"\u0004\u00080\u0010$R\u0012\u00101\u001a\u00020\u0003X\u00a6\u0004\u00a2\u0006\u0006\u001a\u0004\u00082\u0010\u0005R\u001a\u00103\u001a\u0004\u0018\u00010\rX\u00a6\u000e\u00a2\u0006\u000c\u001a\u0004\u00084\u0010\u000f\"\u0004\u00085\u0010\u0011\u00a8\u00066"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "",
        "apiName",
        "",
        "getApiName",
        "()Ljava/lang/String;",
        "author",
        "getAuthor",
        "setAuthor",
        "(Ljava/lang/String;)V",
        "name",
        "getName",
        "peopleVoted",
        "",
        "getPeopleVoted",
        "()Ljava/lang/Integer;",
        "setPeopleVoted",
        "(Ljava/lang/Integer;)V",
        "posterHeaders",
        "",
        "getPosterHeaders",
        "()Ljava/util/Map;",
        "setPosterHeaders",
        "(Ljava/util/Map;)V",
        "posterUrl",
        "getPosterUrl",
        "setPosterUrl",
        "rating",
        "getRating",
        "setRating",
        "related",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "getRelated",
        "()Ljava/util/List;",
        "setRelated",
        "(Ljava/util/List;)V",
        "status",
        "Lcom/lagradost/quicknovel/ReleaseStatus;",
        "getStatus",
        "()Lcom/lagradost/quicknovel/ReleaseStatus;",
        "setStatus",
        "(Lcom/lagradost/quicknovel/ReleaseStatus;)V",
        "synopsis",
        "getSynopsis",
        "setSynopsis",
        "tags",
        "getTags",
        "setTags",
        "url",
        "getUrl",
        "views",
        "getViews",
        "setViews",
        "common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract getApiName()Ljava/lang/String;
.end method

.method public abstract getAuthor()Ljava/lang/String;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getPeopleVoted()Ljava/lang/Integer;
.end method

.method public abstract getPosterHeaders()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getPosterUrl()Ljava/lang/String;
.end method

.method public abstract getRating()Ljava/lang/Integer;
.end method

.method public abstract getRelated()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getStatus()Lcom/lagradost/quicknovel/ReleaseStatus;
.end method

.method public abstract getSynopsis()Ljava/lang/String;
.end method

.method public abstract getTags()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getUrl()Ljava/lang/String;
.end method

.method public abstract getViews()Ljava/lang/Integer;
.end method

.method public abstract setAuthor(Ljava/lang/String;)V
.end method

.method public abstract setPeopleVoted(Ljava/lang/Integer;)V
.end method

.method public abstract setPosterHeaders(Ljava/util/Map;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract setPosterUrl(Ljava/lang/String;)V
.end method

.method public abstract setRating(Ljava/lang/Integer;)V
.end method

.method public abstract setRelated(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V
.end method

.method public abstract setSynopsis(Ljava/lang/String;)V
.end method

.method public abstract setTags(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract setViews(Ljava/lang/Integer;)V
.end method
