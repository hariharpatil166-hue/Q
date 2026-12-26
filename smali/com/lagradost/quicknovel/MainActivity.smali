###### Class com.lagradost.quicknovel.MainActivity (com.lagradost.quicknovel.MainActivity)
.class public final Lcom/lagradost/quicknovel/MainActivity;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/MainActivity$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/MainActivity;",
        "",
        "()V",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

.field private static app:Lcom/lagradost/nicehttp/Requests;


# direct methods
.method static constructor <clinit>()V
    .registers 15

    new-instance v0, Lcom/lagradost/quicknovel/MainActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    .line 31
    new-instance v0, Lcom/lagradost/nicehttp/Requests;

    const/16 v13, 0x1ff

    const/4 v14, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v14}, Lcom/lagradost/nicehttp/Requests;-><init>(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lagradost/quicknovel/MainActivity;->app:Lcom/lagradost/nicehttp/Requests;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getApp$cp()Lcom/lagradost/nicehttp/Requests;
    .registers 1

    .line 28
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->app:Lcom/lagradost/nicehttp/Requests;

    return-object v0
.end method

.method public static final synthetic access$setApp$cp(Lcom/lagradost/nicehttp/Requests;)V
    .registers 1

    .line 28
    sput-object p0, Lcom/lagradost/quicknovel/MainActivity;->app:Lcom/lagradost/nicehttp/Requests;

    return-void
.end method

.method public static final getApp()Lcom/lagradost/nicehttp/Requests;
    .registers 1

    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v0

    return-object v0
.end method

.method public static final loadPreviewPage(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0, p0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->loadPreviewPage(Lcom/lagradost/quicknovel/SearchResponse;)V

    return-void
.end method

.method public static final loadResult(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->loadResult(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static final setApp(Lcom/lagradost/nicehttp/Requests;)V
    .registers 2

    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0, p0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->setApp(Lcom/lagradost/nicehttp/Requests;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.MainActivity.Companion (com.lagradost.quicknovel.MainActivity$Companion)
.class public final Lcom/lagradost/quicknovel/MainActivity$Companion;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0007J.\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0010H\u0007R$\u0010\u0003\u001a\u00020\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008\u0005\u0010\u0002\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/MainActivity$Companion;",
        "",
        "()V",
        "app",
        "Lcom/lagradost/nicehttp/Requests;",
        "getApp$annotations",
        "getApp",
        "()Lcom/lagradost/nicehttp/Requests;",
        "setApp",
        "(Lcom/lagradost/nicehttp/Requests;)V",
        "loadPreviewPage",
        "",
        "searchResponse",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "loadResult",
        "url",
        "",
        "apiName",
        "startAction",
        "",
        "startChapterUrl",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainActivity$Companion;-><init>()V

    return-void
.end method

.method public static synthetic getApp$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static synthetic loadResult$default(Lcom/lagradost/quicknovel/MainActivity$Companion;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Object;)V
    .registers 7

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_5

    const/4 p3, 0x0

    :cond_5
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_a

    const/4 p4, 0x0

    .line 34
    :cond_a
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->loadResult(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getApp()Lcom/lagradost/nicehttp/Requests;
    .registers 2

    .line 31
    invoke-static {}, Lcom/lagradost/quicknovel/MainActivity;->access$getApp$cp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v0

    return-object v0
.end method

.method public final loadPreviewPage(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "searchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final loadResult(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string p3, "url"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "apiName"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final setApp(Lcom/lagradost/nicehttp/Requests;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-static {p1}, Lcom/lagradost/quicknovel/MainActivity;->access$setApp$cp(Lcom/lagradost/nicehttp/Requests;)V

    return-void
.end method
