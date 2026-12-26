###### Class com.lagradost.quicknovel.BaseApplication (com.lagradost.quicknovel.BaseApplication)
.class public final Lcom/lagradost/quicknovel/BaseApplication;
.super Ljava/lang/Object;
.source "MainAPI.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R&\u0010\u0003\u001a\u0004\u0018\u00010\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008\u0005\u0010\u0002\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/BaseApplication;",
        "",
        "()V",
        "context",
        "Landroid/content/Context;",
        "getContext$annotations",
        "getContext",
        "()Landroid/content/Context;",
        "setContext",
        "(Landroid/content/Context;)V",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/BaseApplication;

.field private static context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/BaseApplication;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/BaseApplication;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/BaseApplication;->INSTANCE:Lcom/lagradost/quicknovel/BaseApplication;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getContext()Landroid/content/Context;
    .registers 1

    .line 25
    sget-object v0, Lcom/lagradost/quicknovel/BaseApplication;->context:Landroid/content/Context;

    return-object v0
.end method

.method public static synthetic getContext$annotations()V
    .registers 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method

.method public static final setContext(Landroid/content/Context;)V
    .registers 1

    .line 25
    sput-object p0, Lcom/lagradost/quicknovel/BaseApplication;->context:Landroid/content/Context;

    return-void
.end method
