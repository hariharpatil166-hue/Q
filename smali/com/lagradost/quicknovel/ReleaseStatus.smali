###### Class com.lagradost.quicknovel.ReleaseStatus (com.lagradost.quicknovel.ReleaseStatus)
.class public final enum Lcom/lagradost/quicknovel/ReleaseStatus;
.super Ljava/lang/Enum;
.source "MainAPI.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lagradost/quicknovel/ReleaseStatus;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0008\u0008\u0001\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/ReleaseStatus;",
        "",
        "resource",
        "",
        "(Ljava/lang/String;II)V",
        "getResource",
        "()I",
        "Ongoing",
        "Completed",
        "Paused",
        "Dropped",
        "Stubbed",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/lagradost/quicknovel/ReleaseStatus;

.field public static final enum Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

.field public static final enum Dropped:Lcom/lagradost/quicknovel/ReleaseStatus;

.field public static final enum Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

.field public static final enum Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

.field public static final enum Stubbed:Lcom/lagradost/quicknovel/ReleaseStatus;


# instance fields
.field private final resource:I


# direct methods
.method private static final synthetic $values()[Lcom/lagradost/quicknovel/ReleaseStatus;
    .registers 5

    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    sget-object v2, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    sget-object v3, Lcom/lagradost/quicknovel/ReleaseStatus;->Dropped:Lcom/lagradost/quicknovel/ReleaseStatus;

    sget-object v4, Lcom/lagradost/quicknovel/ReleaseStatus;->Stubbed:Lcom/lagradost/quicknovel/ReleaseStatus;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/lagradost/quicknovel/ReleaseStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 218
    new-instance v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 v1, 0x0

    sget v2, Lcom/lagradost/quicknovel/common/R$string;->ongoing:I

    const-string v3, "Ongoing"

    invoke-direct {v0, v3, v1, v2}, Lcom/lagradost/quicknovel/ReleaseStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 219
    new-instance v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 v1, 0x1

    sget v2, Lcom/lagradost/quicknovel/common/R$string;->completed:I

    const-string v3, "Completed"

    invoke-direct {v0, v3, v1, v2}, Lcom/lagradost/quicknovel/ReleaseStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 220
    new-instance v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 v1, 0x2

    sget v2, Lcom/lagradost/quicknovel/common/R$string;->paused:I

    const-string v3, "Paused"

    invoke-direct {v0, v3, v1, v2}, Lcom/lagradost/quicknovel/ReleaseStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 221
    new-instance v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 v1, 0x3

    sget v2, Lcom/lagradost/quicknovel/common/R$string;->dropped:I

    const-string v3, "Dropped"

    invoke-direct {v0, v3, v1, v2}, Lcom/lagradost/quicknovel/ReleaseStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Dropped:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 222
    new-instance v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 v1, 0x4

    sget v2, Lcom/lagradost/quicknovel/common/R$string;->stubbed:I

    const-string v3, "Stubbed"

    invoke-direct {v0, v3, v1, v2}, Lcom/lagradost/quicknovel/ReleaseStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Stubbed:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-static {}, Lcom/lagradost/quicknovel/ReleaseStatus;->$values()[Lcom/lagradost/quicknovel/ReleaseStatus;

    move-result-object v0

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->$VALUES:[Lcom/lagradost/quicknovel/ReleaseStatus;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 217
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/lagradost/quicknovel/ReleaseStatus;->resource:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lagradost/quicknovel/ReleaseStatus;
    .registers 2

    const-class v0, Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lagradost/quicknovel/ReleaseStatus;

    return-object p0
.end method

.method public static values()[Lcom/lagradost/quicknovel/ReleaseStatus;
    .registers 1

    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->$VALUES:[Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lagradost/quicknovel/ReleaseStatus;

    return-object v0
.end method


# virtual methods
.method public final getResource()I
    .registers 2

    .line 217
    iget v0, p0, Lcom/lagradost/quicknovel/ReleaseStatus;->resource:I

    return v0
.end method
