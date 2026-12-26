###### Class com.lagradost.quicknovel.providers.MtlNovelProvider (com.lagradost.quicknovel.providers.MtlNovelProvider)
.class public final Lcom/lagradost/quicknovel/providers/MtlNovelProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMtlNovelProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MtlNovelProvider.kt\ncom/lagradost/quicknovel/providers/MtlNovelProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,200:1\n1603#2,9:201\n1855#2:210\n1856#2:212\n1612#2:213\n1603#2,9:214\n1855#2:223\n1856#2:225\n1612#2:226\n1603#2,9:227\n1855#2:236\n1856#2:238\n1612#2:239\n1603#2,9:240\n1855#2:249\n1856#2:251\n1612#2:252\n1#3:211\n1#3:224\n1#3:237\n1#3:250\n*S KotlinDebug\n*F\n+ 1 MtlNovelProvider.kt\ncom/lagradost/quicknovel/providers/MtlNovelProvider\n*L\n92#1:201,9\n92#1:210\n92#1:212\n92#1:213\n116#1:214,9\n116#1:223\n116#1:225\n116#1:226\n133#1:227,9\n133#1:236\n133#1:238\n133#1:239\n165#1:240,9\n165#1:249\n165#1:251\n165#1:252\n92#1:211\n116#1:224\n133#1:237\n165#1:250\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u0000 *2\u00020\u0001:\u0001*B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u000eJ\u001c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u00142\u0006\u0010\u001c\u001a\u00020\u000eH\u0086@\u00a2\u0006\u0002\u0010\u001dJ\u0018\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\u0019\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ\u0018\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0019\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dJ4\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u00082\u0008\u0010$\u001a\u0004\u0018\u00010\u000e2\u0008\u0010%\u001a\u0004\u0018\u00010\u000e2\u0008\u0010&\u001a\u0004\u0018\u00010\u000eH\u0096@\u00a2\u0006\u0002\u0010\'J\u001c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020\u001b0\u00142\u0006\u0010)\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001dR\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0014\u0010\r\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R&\u0010\u0013\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00150\u0014X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006+"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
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
        "tags",
        "",
        "Lkotlin/Pair;",
        "getTags",
        "()Ljava/util/List;",
        "fixImage",
        "url",
        "getRelated",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "slug",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "query",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;

.field private static final mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;


# instance fields
.field private final hasMainPage:Z

.field private final iconBackgroundId:I

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->Companion:Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;

    .line 25
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 26
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    sput-object v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 16
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 17
    const-string v0, "MtlNovel"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->name:Ljava/lang/String;

    .line 18
    sget v0, Lcom/lagradost/quicknovel/common/R$drawable;->icon_mtlnovel:I

    iput v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->iconId:I

    .line 19
    const-string v0, "https://mtlnovel.me"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->hasMainPage:Z

    .line 22
    sget v1, Lcom/lagradost/quicknovel/common/R$color;->wuxiaWorldOnlineColor:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->iconBackgroundId:I

    const/16 v1, 0x2a

    .line 37
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 38
    const-string v2, "Action"

    const-string v3, "action"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 39
    const-string v0, "Adult"

    const-string v2, "adult"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 40
    const-string v0, "Adventure"

    const-string v2, "adventure"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    .line 41
    const-string v0, "Comedy"

    const-string v2, "comedy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 42
    const-string v0, "Drama"

    const-string v2, "drama"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x5

    aput-object v0, v1, v2

    .line 43
    const-string v0, "Ecchi"

    const-string v2, "ecchi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    .line 44
    const-string v0, "Erciyuan"

    const-string v2, "erciyuan"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x7

    aput-object v0, v1, v2

    .line 45
    const-string v0, "Fan-Fiction"

    const-string v2, "fan-fiction"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x8

    aput-object v0, v1, v2

    .line 46
    const-string v0, "Fantasy"

    const-string v2, "fantasy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x9

    aput-object v0, v1, v2

    .line 47
    const-string v0, "Game"

    const-string v2, "game"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xa

    aput-object v0, v1, v2

    .line 48
    const-string v0, "Gender Bender"

    const-string v2, "gender-bender"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xb

    aput-object v0, v1, v2

    .line 49
    const-string v0, "Harem"

    const-string v2, "harem"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xc

    aput-object v0, v1, v2

    .line 50
    const-string v0, "Historical"

    const-string v2, "historical"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xd

    aput-object v0, v1, v2

    .line 51
    const-string v0, "Horror"

    const-string v2, "horror"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xe

    aput-object v0, v1, v2

    .line 52
    const-string v0, "Josei"

    const-string v2, "josei"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xf

    aput-object v0, v1, v2

    .line 53
    const-string v0, "Martial Arts"

    const-string v2, "martial-arts"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x10

    aput-object v0, v1, v2

    .line 54
    const-string v0, "Mature"

    const-string v2, "mature"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x11

    aput-object v0, v1, v2

    .line 55
    const-string v0, "Mecha"

    const-string v2, "mecha"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x12

    aput-object v0, v1, v2

    .line 56
    const-string v0, "Military"

    const-string v2, "military"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x13

    aput-object v0, v1, v2

    .line 57
    const-string v0, "Mystery"

    const-string v2, "mystery"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x14

    aput-object v0, v1, v2

    .line 58
    const-string v0, "Psychological"

    const-string v2, "psychological"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x15

    aput-object v0, v1, v2

    .line 59
    const-string v0, "Romance"

    const-string v2, "romance"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x16

    aput-object v0, v1, v2

    .line 60
    const-string v0, "School Life"

    const-string v2, "school-life"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x17

    aput-object v0, v1, v2

    .line 61
    const-string v0, "Sci-fi"

    const-string v2, "sci-fi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x18

    aput-object v0, v1, v2

    .line 62
    const-string v0, "Seinen"

    const-string v2, "seinen"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x19

    aput-object v0, v1, v2

    .line 63
    const-string v0, "Shoujo"

    const-string v2, "shoujo"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1a

    aput-object v0, v1, v2

    .line 64
    const-string v0, "Shoujo Ai"

    const-string v2, "shoujo-ai"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1b

    aput-object v0, v1, v2

    .line 65
    const-string v0, "Shounen"

    const-string v2, "shounen"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1c

    aput-object v0, v1, v2

    .line 66
    const-string v0, "Shounen Ai"

    const-string v2, "shounen-ai"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1d

    aput-object v0, v1, v2

    .line 67
    const-string v0, "Slice of Life"

    const-string v2, "slice-of-life"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1e

    aput-object v0, v1, v2

    .line 68
    const-string v0, "Smut"

    const-string v2, "smut"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x1f

    aput-object v0, v1, v2

    .line 69
    const-string v0, "Sports"

    const-string v2, "sports"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x20

    aput-object v0, v1, v2

    .line 70
    const-string v0, "Supernatural"

    const-string v2, "supernatural"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x21

    aput-object v0, v1, v2

    .line 71
    const-string v0, "Tragedy"

    const-string v2, "tragedy"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x22

    aput-object v0, v1, v2

    .line 72
    const-string v0, "Two-dimensional"

    const-string v2, "two-dimensional-novel"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x23

    aput-object v0, v1, v2

    .line 73
    const-string v0, "Urban Life"

    const-string v2, "urban-fiction"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x24

    aput-object v0, v1, v2

    .line 74
    const-string v0, "Wuxia"

    const-string v2, "wuxia"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x25

    aput-object v0, v1, v2

    .line 75
    const-string v0, "Xianxia"

    const-string v2, "xianxia"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x26

    aput-object v0, v1, v2

    .line 76
    const-string v0, "Xuanhuan"

    const-string v2, "xuanhuan"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x27

    aput-object v0, v1, v2

    .line 77
    const-string v0, "Yaoi"

    const-string v2, "yaoi"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x28

    aput-object v0, v1, v2

    .line 78
    const-string v0, "Yuri"

    const-string v2, "yuri"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x29

    aput-object v0, v1, v2

    .line 36
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->tags:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final fixImage(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    if-eqz p1, :cond_f

    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 30
    const-string v1, "https://mtlnovel.me/"

    const-string v2, "https://mtlnovel.me/wp-content/uploads/"

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method public getHasMainPage()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 22
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->iconBackgroundId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 18
    iget v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 162
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_84

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 163
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/ajax/list/?type=related&slug="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 164
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object/from16 v20, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_83

    return-object v2

    :cond_83
    move-object v2, v0

    :goto_84
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 165
    const-string v3, "div.novel-box"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 240
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 249
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a2
    :goto_a2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 248
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 166
    const-string v5, "a"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_bf

    const-string v7, "href"

    invoke-virtual {v5, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v9, v5

    goto :goto_c0

    :cond_bf
    move-object v9, v6

    :goto_c0
    if-nez v9, :cond_c3

    goto :goto_ed

    :cond_c3
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 167
    const-string v5, "h3"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-eqz v5, :cond_d4

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    goto :goto_d5

    :cond_d4
    move-object v8, v6

    :goto_d5
    if-nez v8, :cond_d8

    goto :goto_ed

    :cond_d8
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 168
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v5, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V

    move-object v11, v5

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_ed
    if-eqz v6, :cond_a2

    .line 248
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 252
    :cond_f3
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

.method public getTags()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/LoadResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 127
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/4 v15, 0x3

    const/4 v5, 0x1

    const/4 v14, 0x2

    const/4 v12, 0x0

    if-eqz v3, :cond_6a

    if-eq v3, v5, :cond_57

    if-eq v3, v14, :cond_3e

    if-ne v3, v15, :cond_36

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1c4

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lorg/jsoup/nodes/Document;

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v12, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v6

    goto/16 :goto_141

    :cond_57
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v4

    move-object v14, v5

    move-object/from16 v24, v3

    move-object v3, v1

    move-object/from16 v1, v24

    goto :goto_a4

    :cond_6a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 128
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$1:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v22, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v15, v22

    if-ne v3, v15, :cond_a3

    return-object v15

    :cond_a3
    move-object v14, v0

    :goto_a4
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v12

    .line 129
    const-string v3, "h5"

    invoke-virtual {v12, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_b8

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    move-object v13, v3

    goto :goto_b9

    :cond_b8
    const/4 v13, 0x0

    :goto_b9
    if-nez v13, :cond_bd

    const/4 v11, 0x0

    return-object v11

    :cond_bd
    const/4 v11, 0x0

    .line 130
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "(?<=\\?slug=)([^\']+)"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Lorg/jsoup/nodes/Document;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "toString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v3, v4, v5, v6, v11}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v3

    if-eqz v3, :cond_de

    invoke-interface {v3}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    goto :goto_df

    :cond_de
    move-object v4, v11

    .line 131
    :goto_df
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/ajax/chapters/?slug="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$3:Ljava/lang/Object;

    iput v6, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v16, 0x0

    move-object/from16 v11, v16

    const-wide/16 v16, 0x0

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v22, v14

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move-object/from16 v23, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v23

    if-ne v3, v12, :cond_139

    return-object v12

    :cond_139
    move-object v5, v1

    move-object v1, v3

    move-object/from16 v3, v20

    move-object/from16 v4, v21

    move-object/from16 v7, v22

    .line 127
    :goto_141
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 132
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    const-string v6, "p.update-box-chapter"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v6, "select(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 227
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 236
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15f
    :goto_15f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_19f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 235
    check-cast v8, Lorg/jsoup/nodes/Element;

    .line 134
    const-string v9, "a"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v9

    if-eqz v9, :cond_17b

    const-string v10, "href"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v15, v9

    goto :goto_17c

    :cond_17b
    const/4 v15, 0x0

    :goto_17c
    if-nez v15, :cond_180

    const/4 v8, 0x0

    goto :goto_199

    :cond_180
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 135
    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    .line 136
    move-object v13, v7

    check-cast v13, Lcom/lagradost/quicknovel/MainAPI;

    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v18, 0xc

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v13 .. v19}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v8

    :goto_199
    if-eqz v8, :cond_15f

    .line 235
    invoke-interface {v6, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_15f

    .line 239
    :cond_19f
    check-cast v6, Ljava/util/List;

    .line 139
    move-object v1, v7

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v8, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;

    const/4 v9, 0x0

    invoke-direct {v8, v3, v7, v5, v9}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->L$3:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v1

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_1c4

    return-object v12

    :cond_1c4
    :goto_1c4
    return-object v1
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 108
    iget v3, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_38

    if-ne v3, v5, :cond_30

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_61

    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 109
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v5, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object v0, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v1

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_60

    return-object v0

    :cond_60
    move-object v0, v1

    :goto_61
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    const-string v1, "div.content.text-break"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_74

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

    goto :goto_75

    :cond_74
    const/4 v0, 0x0

    :goto_75
    return-object v0
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 81
    iget v5, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    if-eqz v5, :cond_43

    if-ne v5, v7, :cond_3b

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b3

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 88
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_78

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_52

    goto :goto_78

    :cond_52
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/category/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/?page="

    :goto_6b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_88

    :cond_78
    :goto_78
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/list/?page="

    goto :goto_6b

    .line 89
    :goto_88
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0xffe

    const/16 v21, 0x0

    move-object v2, v6

    move-object v6, v1

    move-object/from16 v19, v4

    invoke-static/range {v5 .. v21}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_b2

    return-object v2

    :cond_b2
    move-object v2, v0

    :goto_b3
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 90
    const-string v4, "div.novel-box"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    .line 92
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 201
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 210
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_cf
    :goto_cf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 209
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 94
    const-string v6, "h3"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_ea

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    move-object v9, v6

    goto :goto_eb

    :cond_ea
    move-object v9, v7

    :goto_eb
    if-nez v9, :cond_ee

    goto :goto_117

    .line 96
    :cond_ee
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    const-string v6, "a"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_ff

    const-string v7, "href"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_ff
    invoke-static {v8, v7}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_107

    const-string v6, ""

    :cond_107
    move-object v10, v6

    .line 97
    new-instance v6, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;

    invoke-direct {v6, v2, v5}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V

    move-object v12, v6

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_117
    if-eqz v7, :cond_cf

    .line 209
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_cf

    .line 213
    :cond_11d
    check-cast v4, Ljava/util/List;

    .line 105
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 113
    iget v3, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_84

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 114
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/search/?keyword="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, p1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object/from16 v20, v15

    move v15, v1

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v20

    if-ne v1, v2, :cond_83

    return-object v2

    :cond_83
    move-object v2, v0

    :goto_84
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 116
    const-string v3, "div.novel-box"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 214
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 223
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a2
    :goto_a2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 222
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 117
    move-object v5, v2

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    .line 118
    const-string v6, "h3"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_bf

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_c0

    :cond_bf
    move-object v6, v7

    :goto_c0
    if-nez v6, :cond_c3

    goto :goto_ee

    :cond_c3
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 119
    const-string v8, "a"

    invoke-virtual {v4, v8}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    if-eqz v8, :cond_d5

    const-string v9, "href"

    invoke-virtual {v8, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_d6

    :cond_d5
    move-object v8, v7

    :goto_d6
    invoke-static {v5, v8}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_dd

    goto :goto_ee

    .line 117
    :cond_dd
    new-instance v7, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;

    invoke-direct {v7, v2, v4}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V

    move-object v9, v7

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v4, 0x0

    move-object v7, v8

    move v8, v4

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_ee
    if-eqz v7, :cond_a2

    .line 222
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 226
    :cond_f4
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.Companion (com.lagradost.quicknovel.providers.MtlNovelProvider$Companion)
.class public final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;
.super Ljava/lang/Object;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002R\u0016\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;",
        "",
        "()V",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$Companion;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.MtlNovelProvider$getRelated$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider"
    f = "MtlNovelProvider.kt"
    i = {
        0x0
    }
    l = {
        0xa4
    }
    m = "getRelated"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.C01161 (com.lagradost.quicknovel.providers.MtlNovelProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider"
    f = "MtlNovelProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x80,
        0x83,
        0x8b
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "document",
        "name"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.MtlNovelProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MtlNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/lagradost/quicknovel/StreamResponse;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMtlNovelProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MtlNovelProvider.kt\ncom/lagradost/quicknovel/providers/MtlNovelProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,200:1\n1549#2:201\n1620#2,3:202\n*S KotlinDebug\n*F\n+ 1 MtlNovelProvider.kt\ncom/lagradost/quicknovel/providers/MtlNovelProvider$load$2\n*L\n146#1:201\n146#1:202,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/StreamResponse;"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider$load$2"
    f = "MtlNovelProvider.kt"
    i = {}
    l = {
        0x9d
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $document:Lorg/jsoup/nodes/Document;

.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$url:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$url:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public final invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/StreamResponse;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 139
    iget v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    if-ne v1, v2, :cond_14

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/quicknovel/StreamResponse;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_112

    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 140
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v3, "div.m-card li"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    .line 142
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/util/List;

    const/4 v3, 0x2

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jsoup/nodes/Element;

    const/4 v5, 0x0

    if-eqz v4, :cond_47

    const-string v6, "pull-right"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_47

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_48

    :cond_47
    move-object v4, v5

    :goto_48
    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 144
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v7, "div.content-main-image img"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_60

    const-string v7, "src"

    invoke-virtual {v6, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_61

    :cond_60
    move-object v6, v5

    :goto_61
    invoke-static {v4, v6}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    const/4 v4, 0x3

    .line 146
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/jsoup/nodes/Element;

    if-eqz v1, :cond_a3

    const-string v4, "a"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    if-eqz v1, :cond_a3

    check-cast v1, Ljava/lang/Iterable;

    .line 201
    new-instance v4, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 202
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 203
    check-cast v6, Lorg/jsoup/nodes/Element;

    .line 146
    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    .line 203
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    .line 204
    :cond_a0
    check-cast v4, Ljava/util/List;

    goto :goto_a4

    :cond_a3
    move-object v4, v5

    .line 146
    :goto_a4
    invoke-virtual {p1, v4}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 148
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v4, "div.m-card.text-break"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_b6

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->ownText()Ljava/lang/String;

    move-result-object v1

    goto :goto_b7

    :cond_b6
    move-object v1, v5

    :goto_b7
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 150
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setPeopleVoted(Ljava/lang/Integer;)V

    .line 151
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$document:Lorg/jsoup/nodes/Document;

    const-string v4, "span.rating"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_ec

    .line 152
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ec

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ec

    .line 153
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/16 v4, 0xc8

    int-to-float v4, v4

    mul-float/2addr v1, v4

    float-to-int v1, v1

    .line 156
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_ed

    :cond_ec
    move-object v1, v5

    .line 151
    :goto_ed
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setRating(Ljava/lang/Integer;)V

    .line 157
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->$url:Ljava/lang/String;

    const-string v6, "info/"

    invoke-static {v4, v6, v5, v3, v5}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$load$2;->label:I

    invoke-virtual {v1, v3, v4}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_110

    return-object v0

    :cond_110
    move-object v0, p1

    move-object p1, v1

    :goto_112
    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, p1}, Lcom/lagradost/quicknovel/StreamResponse;->setRelated(Ljava/util/List;)V

    .line 158
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.C01171 (com.lagradost.quicknovel.providers.MtlNovelProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider"
    f = "MtlNovelProvider.kt"
    i = {}
    l = {
        0x6d
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.C01181 (com.lagradost.quicknovel.providers.MtlNovelProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider"
    f = "MtlNovelProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x59
    }
    m = "loadMainPage"
    n = {
        "this",
        "url"
    }
    s = {
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider.C01191 (com.lagradost.quicknovel.providers.MtlNovelProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "MtlNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.lagradost.quicknovel.providers.MtlNovelProvider"
    f = "MtlNovelProvider.kt"
    i = {
        0x0
    }
    l = {
        0x72
    }
    m = "search"
    n = {
        "this"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider$getRelated$2$1 (com.lagradost.quicknovel.providers.MtlNovelProvider$getRelated$2$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MtlNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->getRelated(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $element:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 168
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$getRelated$2$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider$loadMainPage$returnValue$1$1 (com.lagradost.quicknovel.providers.MtlNovelProvider$loadMainPage$returnValue$1$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MtlNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $h:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 97
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$loadMainPage$returnValue$1$1;->$h:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.MtlNovelProvider$search$2$1 (com.lagradost.quicknovel.providers.MtlNovelProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MtlNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/MtlNovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $c:Lorg/jsoup/nodes/Element;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/MtlNovelProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;->$c:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 117
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/MtlNovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/MtlNovelProvider$search$2$1;->$c:Lorg/jsoup/nodes/Element;

    const-string v2, "img"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_1a

    const-string v2, "src"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
