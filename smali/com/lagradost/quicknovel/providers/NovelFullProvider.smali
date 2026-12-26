###### Class com.lagradost.quicknovel.providers.NovelFullProvider (com.lagradost.quicknovel.providers.NovelFullProvider)
.class public final Lcom/lagradost/quicknovel/providers/NovelFullProvider;
.super Lcom/lagradost/quicknovel/providers/AllNovelProvider;
.source "NovelFullProvider.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R\u0014\u0010\u0013\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0006\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelFullProvider;",
        "Lcom/lagradost/quicknovel/providers/AllNovelProvider;",
        "()V",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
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
        "requireMobilUserAgent",
        "getRequireMobilUserAgent",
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

.field private final iconBackgroundId:I

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final requireMobilUserAgent:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 5
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/AllNovelProvider;-><init>()V

    .line 6
    const-string v0, "NovelFull"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->name:Ljava/lang/String;

    .line 7
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_novelfull:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->iconId:I

    .line 8
    const-string v0, "https://novelfull.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->hasMainPage:Z

    .line 10
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->white:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->iconBackgroundId:I

    .line 11
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->requireMobilUserAgent:Z

    return-void
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 9
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 10
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 7
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 6
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getRequireMobilUserAgent()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelFullProvider;->requireMobilUserAgent:Z

    return v0
.end method
