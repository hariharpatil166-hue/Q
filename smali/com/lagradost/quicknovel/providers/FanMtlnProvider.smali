###### Class com.lagradost.quicknovel.providers.FanMtlnProvider (com.lagradost.quicknovel.providers.FanMtlnProvider)
.class public final Lcom/lagradost/quicknovel/providers/FanMtlnProvider;
.super Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;
.source "FanMtlnProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000e\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/FanMtlnProvider;",
        "Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;",
        "()V",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "",
        "getIconId",
        "()Ljava/lang/Integer;",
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
.field private final hasMainPage:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/WuxiaBoxProvider;-><init>()V

    .line 7
    const-string v0, "FanMTL"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->name:Ljava/lang/String;

    .line 8
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_fanmtl:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->iconId:I

    .line 9
    const-string v0, "https://www.fanmtl.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->hasMainPage:Z

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 10
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 8
    iget v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/FanMtlnProvider;->name:Ljava/lang/String;

    return-object v0
.end method
