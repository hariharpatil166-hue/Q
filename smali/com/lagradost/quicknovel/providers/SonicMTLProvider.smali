###### Class com.lagradost.quicknovel.providers.SonicMTLProvider (com.lagradost.quicknovel.providers.SonicMTLProvider)
.class public final Lcom/lagradost/quicknovel/providers/SonicMTLProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "SonicMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSonicMTLProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SonicMTLProvider.kt\ncom/lagradost/quicknovel/providers/SonicMTLProvider\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,163:1\n1#2:164\n1#2:175\n1#2:188\n1603#3,9:165\n1855#3:174\n1856#3:176\n1612#3:177\n1603#3,9:178\n1855#3:187\n1856#3:189\n1612#3:190\n1855#3,2:191\n1855#3,2:193\n1655#3,8:195\n*S KotlinDebug\n*F\n+ 1 SonicMTLProvider.kt\ncom/lagradost/quicknovel/providers/SonicMTLProvider\n*L\n59#1:175\n71#1:188\n59#1:165,9\n59#1:174\n59#1:176\n59#1:177\n71#1:178,9\n71#1:187\n71#1:189\n71#1:190\n100#1:191,2\n133#1:193,2\n140#1:195,8\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010\u001bJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u001a\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010\u001bJ4\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u00082\u0008\u0010 \u001a\u0004\u0018\u00010\u000c2\u0008\u0010!\u001a\u0004\u0018\u00010\u000c2\u0008\u0010\"\u001a\u0004\u0018\u00010\u000cH\u0096@\u00a2\u0006\u0002\u0010#J\u0012\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\'H\u0002J\u001c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020)0\u00122\u0006\u0010*\u001a\u00020\u000cH\u0096@\u00a2\u0006\u0002\u0010\u001bJ\u000c\u0010+\u001a\u00020\u000c*\u00020\u000cH\u0002J\u000e\u0010,\u001a\u0004\u0018\u00010\u000c*\u00020\'H\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0014\u0010\u000b\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR&\u0010\u0011\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u00130\u0012X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R&\u0010\u0016\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u00130\u0012X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0015\u00a8\u0006-"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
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
        "orderBys",
        "",
        "Lkotlin/Pair;",
        "getOrderBys",
        "()Ljava/util/List;",
        "tags",
        "getTags",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseChapterElement",
        "Lcom/lagradost/quicknovel/ChapterData;",
        "element",
        "Lorg/jsoup/nodes/Element;",
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "cleanUrl",
        "getSafeImg",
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

.field private final orderBys:Ljava/util/List;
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
.method public constructor <init>()V
    .registers 12

    .line 12
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 13
    const-string v0, "SonicMTL"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->name:Ljava/lang/String;

    .line 14
    const-string v0, "https://www.sonicmtl.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->hasMainPage:Z

    .line 16
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_sonicmtl:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->iconId:I

    const/16 v1, 0x2f

    .line 19
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Action"

    const-string v3, "action"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Adult"

    const-string v4, "adult"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v2, "Adventure"

    const-string v4, "adventure"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const-string v2, "Comedy"

    const-string v5, "comedy"

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v1, v5

    .line 20
    const-string v2, "Cooking"

    const-string v6, "cooking"

    invoke-static {v2, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v6, 0x4

    aput-object v2, v1, v6

    const-string v2, "Detective"

    const-string v7, "detective"

    invoke-static {v2, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v7, 0x5

    aput-object v2, v1, v7

    const-string v2, "Doujinshi"

    const-string v8, "doujinshi"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v8, 0x6

    aput-object v2, v1, v8

    const-string v2, "Drama"

    const-string v9, "drama"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v9, 0x7

    aput-object v2, v1, v9

    .line 21
    const-string v2, "Ecchi"

    const-string v10, "ecchi"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x8

    aput-object v2, v1, v10

    const-string v2, "Fan-Fiction"

    const-string v10, "fan-fiction"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x9

    aput-object v2, v1, v10

    const-string v2, "Fantasy"

    const-string v10, "fantasy"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xa

    aput-object v2, v1, v10

    const-string v2, "Gender Bender"

    const-string v10, "gender-bender"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xb

    aput-object v2, v1, v10

    .line 22
    const-string v2, "Harem"

    const-string v10, "harem"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xc

    aput-object v2, v1, v10

    const-string v2, "Historical"

    const-string v10, "historical"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xd

    aput-object v2, v1, v10

    const-string v2, "Horror"

    const-string v10, "horror"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xe

    aput-object v2, v1, v10

    const-string v2, "Josei"

    const-string v10, "josei"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0xf

    aput-object v2, v1, v10

    .line 23
    const-string v2, "Live action"

    const-string v10, "live-action"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x10

    aput-object v2, v1, v10

    const-string v2, "Manga"

    const-string v10, "manga"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x11

    aput-object v2, v1, v10

    const-string v2, "Manhua"

    const-string v10, "manhua"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x12

    aput-object v2, v1, v10

    const-string v2, "Manhwa"

    const-string v10, "manhwa"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x13

    aput-object v2, v1, v10

    .line 24
    const-string v2, "Martial Arts"

    const-string v10, "martial-arts"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x14

    aput-object v2, v1, v10

    const-string v2, "Mature"

    const-string v10, "mature"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x15

    aput-object v2, v1, v10

    const-string v2, "Mecha"

    const-string v10, "mecha"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x16

    aput-object v2, v1, v10

    const-string v2, "Mystery"

    const-string v10, "mystery"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x17

    aput-object v2, v1, v10

    .line 25
    const-string v2, "One shot"

    const-string v10, "one-shot"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x18

    aput-object v2, v1, v10

    const-string v2, "Psychological"

    const-string v10, "psychological"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x19

    aput-object v2, v1, v10

    const-string v2, "Romance"

    const-string v10, "romance"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1a

    aput-object v2, v1, v10

    const-string v2, "School Life"

    const-string v10, "school-life"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1b

    aput-object v2, v1, v10

    .line 26
    const-string v2, "Sci-fi"

    const-string v10, "sci-fi"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1c

    aput-object v2, v1, v10

    const-string v2, "Seinen"

    const-string v10, "seinen"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1d

    aput-object v2, v1, v10

    const-string v2, "Shoujo"

    const-string v10, "shoujo"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1e

    aput-object v2, v1, v10

    const-string v2, "Shoujo Ai"

    const-string v10, "shoujo-ai"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x1f

    aput-object v2, v1, v10

    .line 27
    const-string v2, "Shounen"

    const-string v10, "shounen"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x20

    aput-object v2, v1, v10

    const-string v2, "Shounen Ai"

    const-string v10, "shounen-ai"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x21

    aput-object v2, v1, v10

    const-string v2, "Slice of Life"

    const-string v10, "slice-of-life"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x22

    aput-object v2, v1, v10

    const-string v2, "Smut"

    const-string v10, "smut"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x23

    aput-object v2, v1, v10

    .line 28
    const-string v2, "Soft Yaoi"

    const-string v10, "soft-yaoi"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x24

    aput-object v2, v1, v10

    const-string v2, "Soft Yuri"

    const-string v10, "soft-yuri"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x25

    aput-object v2, v1, v10

    const-string v2, "Sports"

    const-string v10, "sports"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x26

    aput-object v2, v1, v10

    const-string v2, "Supernatural"

    const-string v10, "supernatural"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x27

    aput-object v2, v1, v10

    .line 29
    const-string v2, "Tragedy"

    const-string v10, "tragedy"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x28

    aput-object v2, v1, v10

    const-string v2, "Urban Life"

    const-string v10, "urban-life"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x29

    aput-object v2, v1, v10

    const-string v2, "Wuxia"

    const-string v10, "wuxia"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x2a

    aput-object v2, v1, v10

    const-string v2, "Xianxia"

    const-string v10, "xianxia"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x2b

    aput-object v2, v1, v10

    .line 30
    const-string v2, "Xuanhuan"

    const-string v10, "xuanhuan"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x2c

    aput-object v2, v1, v10

    const-string v2, "Yaoi"

    const-string v10, "yaoi"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x2d

    aput-object v2, v1, v10

    const-string v2, "Yuri"

    const-string v10, "yuri"

    invoke-static {v2, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v10, 0x2e

    aput-object v2, v1, v10

    .line 18
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->tags:Ljava/util/List;

    .line 34
    new-array v1, v9, [Lkotlin/Pair;

    const-string v2, "Relevance"

    const-string v9, ""

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    const-string v2, "Latest"

    const-string v3, "latest"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v0, "A-Z"

    const-string v2, "alphabet"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v4

    const-string v0, "Rating"

    const-string v2, "rating"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v5

    .line 35
    const-string v0, "Trending"

    const-string v2, "trending"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v6

    const-string v0, "Most Views"

    const-string v2, "views"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v7

    const-string v0, "New"

    const-string v2, "new-manga"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v8

    .line 33
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getSafeImg(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)Ljava/lang/String;
    .registers 2

    .line 12
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getSafeImg(Lorg/jsoup/nodes/Element;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final cleanUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 47
    const-string v1, "https://www.sonicmtl.com"

    const-string v2, ""

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    .line 48
    const-string v7, "https://sonicmtl.com"

    const-string v8, ""

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 49
    const-string v0, "/"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final getSafeImg(Lorg/jsoup/nodes/Element;)Ljava/lang/String;
    .registers 5

    .line 39
    const-string v0, "img"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3d

    .line 40
    const-string v1, "data-src"

    invoke-virtual {p1, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v1, v0

    :goto_1d
    if-nez v1, :cond_3c

    .line 41
    const-string v1, "data-lazy-src"

    invoke-virtual {p1, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-lez v2, :cond_32

    move-object v0, v1

    :cond_32
    if-nez v0, :cond_3d

    .line 42
    const-string v0, "src"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    goto :goto_3d

    :cond_3c
    move-object v0, v1

    :cond_3d
    :goto_3d
    return-object v0
.end method

.method private final parseChapterElement(Lorg/jsoup/nodes/Element;)Lcom/lagradost/quicknovel/ChapterData;
    .registers 11

    .line 80
    const-string v0, "a"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_a

    return-object v0

    .line 81
    :cond_a
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 82
    const-string v1, "href"

    invoke-virtual {p1, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "attr(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->cleanUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 83
    move-object p1, v4

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_36

    goto :goto_3e

    :cond_36
    const-string p1, "#"

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    :goto_3e
    return-object v0

    .line 84
    :cond_3f
    move-object v2, p0

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 15
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 16
    iget v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 13
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getOrderBys()Ljava/util/List;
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

    .line 33
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->orderBys:Ljava/util/List;

    return-object v0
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

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 41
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

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;

    invoke-direct {v3, v1, v2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 87
    iget v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    const-string v15, "manga_get_chapters"

    const-string v13, "action"

    const/4 v14, 0x4

    const/4 v12, 0x3

    const-string v11, "/"

    const/4 v10, 0x0

    const/4 v9, 0x1

    const/4 v8, 0x2

    if-eqz v4, :cond_d3

    if-eq v4, v9, :cond_b2

    if-eq v4, v8, :cond_72

    if-eq v4, v12, :cond_49

    if-ne v4, v14, :cond_41

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_486

    :cond_41
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_49
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$5:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/util/List;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$4:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$3:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lorg/jsoup/nodes/Document;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    :try_start_67
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_6a} :catch_6e

    move-object v0, v2

    move-object v2, v5

    goto/16 :goto_37e

    :catch_6e
    move-exception v0

    move-object v13, v5

    goto/16 :goto_404

    :cond_72
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v12, Lorg/jsoup/nodes/Document;

    iget-object v14, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v9, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    :try_start_92
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_95} :catch_a9

    move-object/from16 v28, v0

    move-object v0, v6

    move/from16 v29, v10

    move-object/from16 v33, v13

    move-object/from16 v34, v15

    const/16 v26, 0x1

    move-object v6, v4

    move-object v10, v5

    move-object v13, v7

    move-object v5, v11

    move-object v4, v12

    move-object v15, v14

    move-object v14, v9

    goto/16 :goto_2b3

    :catch_a9
    move-exception v0

    move-object v13, v5

    move-object v10, v9

    move-object v6, v11

    move-object v8, v12

    move-object v9, v14

    move-object v11, v7

    goto/16 :goto_404

    :cond_b2
    iget-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v5

    move-object v5, v6

    move-object/from16 v28, v11

    move-object/from16 v29, v13

    move-object/from16 v31, v15

    const/16 v26, 0x1

    move-object v6, v0

    move-object/from16 v37, v4

    move-object v4, v2

    move-object/from16 v2, v37

    goto/16 :goto_14b

    :cond_d3
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 88
    const-string v2, "http"

    const/4 v7, 0x0

    invoke-static {v0, v2, v10, v8, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e1

    move-object v2, v0

    goto :goto_109

    :cond_e1
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    new-array v6, v4, [C

    const/16 v4, 0x2f

    aput-char v4, v6, v10

    invoke-static {v0, v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 89
    :goto_109
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    const/4 v9, 0x1

    iput v9, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    const/4 v6, 0x0

    const/4 v12, 0x0

    move-object v14, v7

    move-object v7, v12

    move-object v8, v12

    move/from16 v26, v9

    move-object v9, v12

    const/4 v12, 0x0

    move v10, v12

    move-object/from16 v28, v11

    move v11, v12

    const/4 v12, 0x0

    const-wide/16 v17, 0x0

    move-object/from16 v29, v13

    move-wide/from16 v13, v17

    const/16 v16, 0x0

    move-object/from16 v31, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v32, v5

    move-object v5, v2

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v10, v32

    if-ne v4, v10, :cond_148

    return-object v10

    :cond_148
    move-object v5, v1

    move-object v6, v2

    move-object v2, v0

    :goto_14b
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v4

    .line 90
    const-string v0, ".post-title h1, #manga-title h1"

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_487

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_487

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_16d

    goto/16 :goto_487

    .line 92
    :cond_16d
    const-string v0, "input.rating-post-id"

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    const-string v7, "value"

    if-eqz v0, :cond_17d

    invoke-virtual {v0, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1b1

    .line 93
    :cond_17d
    const-string v0, ".rating-post-id"

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_18a

    invoke-virtual {v0, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_18b

    :cond_18a
    const/4 v7, 0x0

    :goto_18b
    if-nez v7, :cond_1b0

    .line 94
    const-string v0, "#manga-chapters-holder"

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_19c

    const-string v7, "data-id"

    invoke-virtual {v0, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_19d

    :cond_19c
    const/4 v7, 0x0

    :goto_19d
    if-nez v7, :cond_1b0

    .line 95
    const-string v0, ".wp-manga-action-button"

    invoke-virtual {v4, v0}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_1ae

    const-string v7, "data-post"

    invoke-virtual {v0, v7}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1b0

    :cond_1ae
    const/4 v0, 0x0

    goto :goto_1b1

    :cond_1b0
    :goto_1b0
    move-object v0, v7

    .line 97
    :cond_1b1
    :goto_1b1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v7

    check-cast v14, Ljava/util/List;

    .line 100
    const-string v7, ".wp-manga-chapter"

    invoke-virtual {v4, v7}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v7

    const-string v8, "select(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/Iterable;

    .line 191
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1ca
    :goto_1ca
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1e3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/jsoup/nodes/Element;

    .line 101
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v5, v8}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->parseChapterElement(Lorg/jsoup/nodes/Element;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v8

    if-eqz v8, :cond_1ca

    invoke-interface {v14, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1ca

    :cond_1e3
    const/4 v13, 0x2

    .line 107
    :try_start_1e4
    new-array v7, v13, [Lkotlin/Pair;

    const-string v8, "Referer"

    invoke-static {v8, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v12, 0x0

    aput-object v8, v7, v12

    .line 108
    const-string v8, "X-Requested-With"

    const-string v9, "XMLHttpRequest"

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v26

    .line 106
    invoke-static {v7}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v11

    move-object/from16 v7, v28

    const/4 v9, 0x0

    .line 112
    invoke-static {v6, v7, v12, v13, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7
    :try_end_204
    .catch Ljava/lang/Exception; {:try_start_1e4 .. :try_end_204} :catch_3f4

    if-eqz v7, :cond_224

    :try_start_206
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "ajax/chapters/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_219
    .catch Ljava/lang/Exception; {:try_start_206 .. :try_end_219} :catch_21a

    goto :goto_237

    :catch_21a
    move-exception v0

    move-object v8, v4

    move-object v11, v5

    move-object v9, v6

    move-object v13, v10

    move-object v4, v14

    move-object v6, v15

    move-object v10, v2

    goto/16 :goto_404

    :cond_224
    :try_start_224
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/ajax/chapters/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_237
    move-object/from16 v22, v7

    .line 113
    sget-object v7, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v7}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v25

    move-object/from16 v7, v29

    move-object/from16 v8, v31

    .line 116
    invoke-static {v7, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v27

    .line 113
    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v6, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v15, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$7:Ljava/lang/Object;

    iput v13, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I
    :try_end_25d
    .catch Ljava/lang/Exception; {:try_start_224 .. :try_end_25d} :catch_3f4

    const/16 v16, 0x0

    move-object/from16 v33, v7

    move-object/from16 v7, v16

    move-object/from16 v34, v8

    move-object/from16 v8, v16

    move-object/from16 v9, v16

    move-object/from16 v28, v11

    move-object/from16 v11, v16

    move/from16 v29, v12

    move-object/from16 v12, v16

    move-object/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v30, v14

    move/from16 v14, v16

    move-object/from16 v31, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xffdc

    const/16 v24, 0x0

    move-object/from16 v32, v4

    move-object/from16 v4, v25

    move-object/from16 v25, v5

    move-object/from16 v5, v22

    move-object/from16 v35, v6

    move-object/from16 v6, v28

    move-object/from16 v36, v10

    move-object/from16 v10, v27

    move-object/from16 v22, v3

    :try_start_29e
    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_2a2
    .catch Ljava/lang/Exception; {:try_start_29e .. :try_end_2a2} :catch_3f0

    move-object/from16 v10, v36

    if-ne v4, v10, :cond_2a7

    return-object v10

    :cond_2a7
    move-object v14, v2

    move-object v2, v4

    move-object/from16 v13, v25

    move-object/from16 v6, v30

    move-object/from16 v5, v31

    move-object/from16 v4, v32

    move-object/from16 v15, v35

    .line 87
    :goto_2b3
    :try_start_2b3
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 117
    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 119
    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "0"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7
    :try_end_2ca
    .catch Ljava/lang/Exception; {:try_start_2b3 .. :try_end_2ca} :catch_3d4

    if-nez v7, :cond_2eb

    :try_start_2cc
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x32

    if-le v7, v8, :cond_2eb

    .line 120
    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v7
    :try_end_2d8
    .catch Ljava/lang/Exception; {:try_start_2cc .. :try_end_2d8} :catch_2e1

    move-object v8, v4

    move-object v4, v6

    move-object v2, v10

    move-object v11, v13

    move-object v10, v14

    move-object v9, v15

    move-object v6, v5

    goto/16 :goto_3a9

    :catch_2e1
    move-exception v0

    move-object v8, v4

    move-object v4, v6

    move-object v11, v13

    move-object v9, v15

    move-object v6, v5

    move-object v13, v10

    move-object v10, v14

    goto/16 :goto_404

    :cond_2eb
    if-eqz v0, :cond_38f

    .line 123
    :try_start_2ed
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v2

    .line 124
    invoke-virtual {v13}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/wp-admin/admin-ajax.php"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    const/4 v7, 0x2

    .line 125
    new-array v7, v7, [Lkotlin/Pair;

    move-object/from16 v9, v33

    move-object/from16 v8, v34

    invoke-static {v9, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v29

    const-string v8, "manga"

    invoke-static {v8, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v7, v26

    invoke-static {v7}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 123
    iput-object v13, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v15, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v5, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v6, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v12, 0x0

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v12, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I
    :try_end_337
    .catch Ljava/lang/Exception; {:try_start_2ed .. :try_end_337} :catch_3d4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v12, v16

    move-object/from16 v25, v13

    move-object/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v26, v14

    move/from16 v14, v16

    move-object/from16 v35, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xffdc

    const/16 v24, 0x0

    move-object/from16 v32, v4

    move-object v4, v2

    move-object/from16 v31, v5

    move-object/from16 v5, v22

    move-object/from16 v30, v6

    move-object/from16 v6, v28

    move-object v2, v10

    move-object v10, v0

    move-object/from16 v22, v3

    :try_start_36b
    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_36f
    .catch Ljava/lang/Exception; {:try_start_36b .. :try_end_36f} :catch_38d

    if-ne v0, v2, :cond_372

    return-object v2

    :cond_372
    move-object/from16 v11, v25

    move-object/from16 v10, v26

    move-object/from16 v4, v30

    move-object/from16 v6, v31

    move-object/from16 v8, v32

    move-object/from16 v9, v35

    .line 127
    :goto_37e
    :try_start_37e
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v7

    goto :goto_3a9

    :catch_389
    move-exception v0

    move-object v13, v2

    goto/16 :goto_404

    :catch_38d
    move-exception v0

    goto :goto_3e2

    :cond_38f
    move-object/from16 v32, v4

    move-object/from16 v31, v5

    move-object/from16 v30, v6

    move-object v2, v10

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    move-object/from16 v35, v15

    move-object/from16 v11, v25

    move-object/from16 v10, v26

    move-object/from16 v4, v30

    move-object/from16 v6, v31

    move-object/from16 v8, v32

    move-object/from16 v9, v35

    const/4 v7, 0x0

    :goto_3a9
    if-eqz v7, :cond_3d2

    .line 133
    const-string v0, ".wp-manga-chapter, li.chapter-li"

    invoke-virtual {v7, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    if-eqz v0, :cond_3d2

    check-cast v0, Ljava/lang/Iterable;

    .line 193
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3b9
    :goto_3b9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 134
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v11, v5}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->parseChapterElement(Lorg/jsoup/nodes/Element;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v5

    if-eqz v5, :cond_3b9

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3d1
    .catch Ljava/lang/Exception; {:try_start_37e .. :try_end_3d1} :catch_389

    goto :goto_3b9

    :cond_3d2
    move-object v13, v2

    goto :goto_426

    :catch_3d4
    move-exception v0

    move-object/from16 v32, v4

    move-object/from16 v31, v5

    move-object/from16 v30, v6

    move-object v2, v10

    move-object/from16 v25, v13

    move-object/from16 v26, v14

    move-object/from16 v35, v15

    :goto_3e2
    move-object v13, v2

    move-object/from16 v11, v25

    move-object/from16 v10, v26

    :goto_3e7
    move-object/from16 v4, v30

    move-object/from16 v6, v31

    move-object/from16 v8, v32

    move-object/from16 v9, v35

    goto :goto_404

    :catch_3f0
    move-exception v0

    move-object/from16 v13, v36

    goto :goto_400

    :catch_3f4
    move-exception v0

    move-object/from16 v32, v4

    move-object/from16 v25, v5

    move-object/from16 v35, v6

    move-object v13, v10

    move-object/from16 v30, v14

    move-object/from16 v31, v15

    :goto_400
    move-object v10, v2

    move-object/from16 v11, v25

    goto :goto_3e7

    .line 137
    :goto_404
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "AJAX failed for "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ": "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "SonicMTL"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_426
    move-object v5, v6

    move-object v6, v10

    .line 140
    check-cast v4, Ljava/lang/Iterable;

    .line 195
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 196
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_438
    :goto_438
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_453

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 198
    move-object v9, v7

    check-cast v9, Lcom/lagradost/quicknovel/ChapterData;

    .line 140
    invoke-virtual {v9}, Lcom/lagradost/quicknovel/ChapterData;->getUrl()Ljava/lang/String;

    move-result-object v9

    .line 199
    invoke-virtual {v0, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_438

    .line 200
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_438

    .line 202
    :cond_453
    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 140
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    .line 142
    move-object v4, v11

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;

    const/4 v2, 0x0

    invoke-direct {v0, v8, v11, v2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function2;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->L$7:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_486

    return-object v13

    :cond_486
    :goto_486
    return-object v2

    :cond_487
    :goto_487
    const/4 v2, 0x0

    return-object v2
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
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

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;

    if-eqz v2, :cond_1a

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_1a

    iget v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    move-object/from16 v3, p0

    goto :goto_21

    :cond_1a
    new-instance v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 155
    iget v4, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    const/4 v15, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_3d

    if-ne v4, v6, :cond_35

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v21, v15

    goto :goto_9d

    :cond_35
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3d
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 156
    const-string v1, "http"

    const/4 v4, 0x2

    const/4 v7, 0x0

    invoke-static {v0, v1, v7, v4, v15}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    goto :goto_74

    :cond_4b
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-array v4, v6, [C

    const/16 v8, 0x2f

    aput-char v8, v4, v7

    invoke-static {v0, v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    :goto_74
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput v6, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v1, 0x0

    move-object/from16 v21, v15

    move-object v15, v1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object v1, v5

    move-object v5, v0

    move-object/from16 v18, v2

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_9c

    return-object v1

    :cond_9c
    move-object v1, v0

    :goto_9d
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 158
    const-string v1, ".reading-content, .text-left, .entry-content"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-nez v0, :cond_ac

    return-object v21

    .line 159
    :cond_ac
    const-string v1, ".code-block, script, noscript, .ads, .adsbygoogle"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 160
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v0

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

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 52
    iget v5, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    if-eqz v5, :cond_43

    if-ne v5, v7, :cond_3b

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_da

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 53
    const-string v3, "views"

    const-string v5, "/page/"

    if-eqz v2, :cond_87

    const-string v8, "All"

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_87

    .line 54
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v8

    if-nez p3, :cond_5b

    goto :goto_5d

    :cond_5b
    move-object/from16 v3, p3

    :goto_5d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "/?s=&post_type=wp-manga&genre[]="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&m_orderby="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_af

    .line 56
    :cond_87
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    if-nez p3, :cond_8e

    goto :goto_90

    :cond_8e
    move-object/from16 v3, p3

    :goto_90
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/?s=&post_type=wp-manga&m_orderby="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 58
    :goto_af
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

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

    if-ne v3, v2, :cond_d9

    return-object v2

    :cond_d9
    move-object v2, v0

    :goto_da
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 59
    const-string v4, ".c-tabs-item__content, .page-item-detail"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v4, "select(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 165
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 174
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f8
    :goto_f8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_145

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 173
    check-cast v5, Lorg/jsoup/nodes/Element;

    .line 60
    const-string v6, ".post-title a, .manga-title a"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-nez v6, :cond_10e

    const/4 v5, 0x0

    goto :goto_13f

    :cond_10e
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 61
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v8

    const-string v9, "text(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "href"

    invoke-virtual {v6, v9}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "attr(...)"

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v6}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->cleanUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v6, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;

    invoke-direct {v6, v2, v5}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)V

    move-object v10, v6

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v5, 0x0

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move v9, v5

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    :goto_13f
    if-eqz v5, :cond_f8

    .line 173
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    .line 177
    :cond_145
    check-cast v4, Ljava/util/List;

    .line 65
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 68
    iget v3, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_90

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 69
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/?s="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&post_type=wp-manga"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 70
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_8f

    return-object v2

    :cond_8f
    move-object v2, v0

    :goto_90
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 71
    const-string v3, ".c-tabs-item__content, .page-item-detail"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    const-string v3, "select(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 178
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 187
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_ae
    :goto_ae
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_fb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 186
    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 72
    const-string v5, ".post-title a, .manga-title a"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-nez v5, :cond_c4

    const/4 v4, 0x0

    goto :goto_f5

    :cond_c4
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 73
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    const-string v8, "text(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "href"

    invoke-virtual {v5, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "attr(...)"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v5}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->cleanUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v5, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;

    invoke-direct {v5, v2, v4}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)V

    move-object v9, v5

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v4, 0x0

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move v8, v4

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    :goto_f5
    if-eqz v4, :cond_ae

    .line 186
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ae

    .line 190
    :cond_fb
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.SonicMTLProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SonicMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SonicMTLProvider"
    f = "SonicMTLProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x59,
        0x71,
        0x7b,
        0x8e
    }
    m = "load"
    n = {
        "this",
        "url",
        "fullUrl",
        "this",
        "url",
        "fullUrl",
        "response",
        "name",
        "novelId",
        "chapterList",
        "ajaxHeaders",
        "this",
        "url",
        "fullUrl",
        "response",
        "name",
        "chapterList"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider.AnonymousClass4 (com.lagradost.quicknovel.providers.SonicMTLProvider$load$4)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SonicMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nSonicMTLProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SonicMTLProvider.kt\ncom/lagradost/quicknovel/providers/SonicMTLProvider$load$4\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,163:1\n1549#2:164\n1620#2,3:165\n*S KotlinDebug\n*F\n+ 1 SonicMTLProvider.kt\ncom/lagradost/quicknovel/providers/SonicMTLProvider$load$4\n*L\n146#1:164\n146#1:165,3\n*E\n"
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
    c = "com.lagradost.quicknovel.providers.SonicMTLProvider$load$4"
    f = "SonicMTLProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $response:Lorg/jsoup/nodes/Document;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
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

    new-instance v0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-direct {v0, v1, v2, p2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;-><init>(Lorg/jsoup/nodes/Document;Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 142
    iget v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->label:I

    if-nez v0, :cond_e5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 143
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    const-string v1, ".summary_image img"

    invoke-virtual {v0, v1}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_20

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-static {v2, v0}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->access$getSafeImg(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_20
    move-object v0, v1

    :goto_21
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 144
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    const-string v2, ".summary__content, #tab-manga-about"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3f

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    :cond_3f
    move-object v0, v1

    :goto_40
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    const-string v2, ".author-content a, .manga-author a"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_52
    move-object v0, v1

    :goto_53
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    const-string v2, ".genres-content a, .manga-genres a"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v2, "select(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 164
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 165
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_76
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 166
    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 146
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    .line 166
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 167
    :cond_8a
    check-cast v2, Ljava/util/List;

    .line 146
    invoke-virtual {p1, v2}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 147
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$load$4;->$response:Lorg/jsoup/nodes/Document;

    const-string v2, ".post-status .summary-content, .manga-status"

    invoke-virtual {v0, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    if-eqz v0, :cond_ab

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ab

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_ac

    :cond_ab
    move-object v0, v1

    :goto_ac
    if-eqz v0, :cond_df

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_ee

    goto :goto_df

    :sswitch_b6
    const-string v2, "on-going"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d1

    goto :goto_df

    :sswitch_bf
    const-string v2, "end"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dd

    goto :goto_df

    :sswitch_c8
    const-string v2, "ongoing"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d1

    goto :goto_df

    .line 148
    :cond_d1
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_df

    .line 147
    :sswitch_d4
    const-string v2, "completed"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dd

    goto :goto_df

    .line 149
    :cond_dd
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 147
    :cond_df
    :goto_df
    invoke-virtual {p1, v1}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 152
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 142
    :cond_e5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :sswitch_data_ee
    .sparse-switch
        -0x539f09b5 -> :sswitch_d4
        -0x4e97b885 -> :sswitch_c8
        0x188db -> :sswitch_bf
        0x1839808c -> :sswitch_b6
    .end sparse-switch
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider.C01821 (com.lagradost.quicknovel.providers.SonicMTLProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SonicMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SonicMTLProvider"
    f = "SonicMTLProvider.kt"
    i = {}
    l = {
        0x9d
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider.C01831 (com.lagradost.quicknovel.providers.SonicMTLProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SonicMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SonicMTLProvider"
    f = "SonicMTLProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x3a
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider.C01841 (com.lagradost.quicknovel.providers.SonicMTLProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SonicMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.SonicMTLProvider"
    f = "SonicMTLProvider.kt"
    i = {
        0x0
    }
    l = {
        0x46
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider$loadMainPage$novels$1$1 (com.lagradost.quicknovel.providers.SonicMTLProvider$loadMainPage$novels$1$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SonicMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 61
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$loadMainPage$novels$1$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "$element"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->access$getSafeImg(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.SonicMTLProvider$search$2$1 (com.lagradost.quicknovel.providers.SonicMTLProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "SonicMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;->$element:Lorg/jsoup/nodes/Element;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 73
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 5

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/SonicMTLProvider;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/SonicMTLProvider$search$2$1;->$element:Lorg/jsoup/nodes/Element;

    const-string v2, "$element"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/providers/SonicMTLProvider;->access$getSafeImg(Lcom/lagradost/quicknovel/providers/SonicMTLProvider;Lorg/jsoup/nodes/Element;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
