###### Class com.lagradost.quicknovel.CommonActivity (com.lagradost.quicknovel.CommonActivity)
.class public final Lcom/lagradost/quicknovel/CommonActivity;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J#\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0001\u0010\u000c\u001a\u00020\r2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0007\u00a2\u0006\u0002\u0010\u000fJ#\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u00102\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\rH\u0007\u00a2\u0006\u0002\u0010\u0011R&\u0010\u0003\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008\u0005\u0010\u0002\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/CommonActivity;",
        "",
        "()V",
        "activity",
        "Landroid/content/Context;",
        "getActivity$annotations",
        "getActivity",
        "()Landroid/content/Context;",
        "setActivity",
        "(Landroid/content/Context;)V",
        "showToast",
        "",
        "message",
        "",
        "duration",
        "(ILjava/lang/Integer;)V",
        "",
        "(Ljava/lang/String;Ljava/lang/Integer;)V",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/CommonActivity;

.field private static activity:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/CommonActivity;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/CommonActivity;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/CommonActivity;->INSTANCE:Lcom/lagradost/quicknovel/CommonActivity;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getActivity()Landroid/content/Context;
    .registers 1

    .line 15
    sget-object v0, Lcom/lagradost/quicknovel/CommonActivity;->activity:Landroid/content/Context;

    return-object v0
.end method

.method public static synthetic getActivity$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final setActivity(Landroid/content/Context;)V
    .registers 1

    .line 15
    sput-object p0, Lcom/lagradost/quicknovel/CommonActivity;->activity:Landroid/content/Context;

    return-void
.end method

.method public static final showToast(ILjava/lang/Integer;)V
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final showToast(Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static synthetic showToast$default(ILjava/lang/Integer;ILjava/lang/Object;)V
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 20
    :cond_5
    invoke-static {p0, p1}, Lcom/lagradost/quicknovel/CommonActivity;->showToast(ILjava/lang/Integer;)V

    return-void
.end method

.method public static synthetic showToast$default(Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)V
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    .line 18
    :cond_5
    invoke-static {p0, p1}, Lcom/lagradost/quicknovel/CommonActivity;->showToast(Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method
