###### Class com.lagradost.quicknovel.providers.AllNovel (com.lagradost.quicknovel.providers.AllNovel)
.class public final Lcom/lagradost/quicknovel/providers/AllNovel;
.super Lcom/lagradost/quicknovel/providers/AllNovelProvider;
.source "AllNovel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/AllNovel;",
        "Lcom/lagradost/quicknovel/providers/AllNovelProvider;",
        "()V",
        "mainUrl",
        "",
        "getMainUrl",
        "()Ljava/lang/String;",
        "name",
        "getName",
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
.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/AllNovelProvider;-><init>()V

    .line 7
    const-string v0, "AllNovel"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/AllNovel;->name:Ljava/lang/String;

    .line 8
    const-string v0, "https://allnovel.org"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/AllNovel;->mainUrl:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AllNovel;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AllNovel;->name:Ljava/lang/String;

    return-object v0
.end method
