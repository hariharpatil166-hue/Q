###### Class com.lagradost.quicknovel.providers.GraycityProvider (com.lagradost.quicknovel.providers.GraycityProvider)
.class public final Lcom/lagradost/quicknovel/providers/GraycityProvider;
.super Lcom/lagradost/quicknovel/providers/ReadfromnetProviderBase;
.source "GraycityProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0006R\u0014\u0010\t\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0014\u0010\r\u001a\u00020\nX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000c\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/GraycityProvider;",
        "Lcom/lagradost/quicknovel/providers/ReadfromnetProviderBase;",
        "()V",
        "iconBackgroundId",
        "",
        "getIconBackgroundId",
        "()Ljava/lang/Integer;",
        "iconId",
        "getIconId",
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
.field private final iconBackgroundId:I

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 5
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/ReadfromnetProviderBase;-><init>()V

    .line 6
    const-string v0, "Graycity"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->name:Ljava/lang/String;

    .line 7
    const-string v0, "https://graycity.net"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->mainUrl:Ljava/lang/String;

    .line 8
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_readfromnet:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->iconId:I

    .line 9
    sget v0, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->iconBackgroundId:I

    return-void
.end method


# virtual methods
.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 9
    iget v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 8
    iget v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 6
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/GraycityProvider;->name:Ljava/lang/String;

    return-object v0
.end method
