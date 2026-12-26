###### Class com.lagradost.quicknovel.providers.AsianNovelProvider (com.lagradost.quicknovel.providers.AsianNovelProvider)
.class public final Lcom/lagradost/quicknovel/providers/AsianNovelProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;,
        Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAsianNovelProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AsianNovelProvider.kt\ncom/lagradost/quicknovel/providers/AsianNovelProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,222:1\n1549#2:223\n1620#2,3:224\n1603#2,9:227\n1855#2:236\n1856#2:238\n1612#2:239\n1549#2:240\n1620#2,3:241\n1603#2,9:247\n1855#2:256\n1856#2:258\n1612#2:259\n1559#2:260\n1590#2,4:261\n1855#2,2:265\n1#3:237\n1#3:245\n1#3:257\n1#3:267\n1313#4:244\n1314#4:246\n*S KotlinDebug\n*F\n+ 1 AsianNovelProvider.kt\ncom/lagradost/quicknovel/providers/AsianNovelProvider\n*L\n65#1:223\n65#1:224,3\n91#1:227,9\n91#1:236\n91#1:238\n91#1:239\n129#1:240\n129#1:241,3\n143#1:247,9\n143#1:256\n143#1:258\n143#1:259\n150#1:260\n150#1:261,4\n182#1:265,2\n91#1:237\n143#1:257\n137#1:244\n137#1:246\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001:\u000223B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010 \u001a\u0004\u0018\u00010!2\u0006\u0010\"\u001a\u00020\u0006H\u0096@\u00a2\u0006\u0002\u0010#J\u0018\u0010$\u001a\u0004\u0018\u00010\u00062\u0006\u0010\"\u001a\u00020\u0006H\u0096@\u00a2\u0006\u0002\u0010#J4\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020\u00072\u0008\u0010(\u001a\u0004\u0018\u00010\u00062\u0008\u0010)\u001a\u0004\u0018\u00010\u00062\u0008\u0010*\u001a\u0004\u0018\u00010\u0006H\u0096@\u00a2\u0006\u0002\u0010+J\u0016\u0010,\u001a\u0008\u0012\u0004\u0012\u00020-0\u00042\u0006\u0010.\u001a\u00020/H\u0002J\u001e\u00100\u001a\n\u0012\u0004\u0012\u00020-\u0018\u00010\u00042\u0006\u00101\u001a\u00020\u0006H\u0096@\u00a2\u0006\u0002\u0010#R \u0010\u0003\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\tX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000c\u001a\u00020\u0007X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0006X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R#\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u00138BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0018\u001a\u0004\u0008\u0015\u0010\u0016R\u0014\u0010\u0019\u001a\u00020\u0006X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011R&\u0010\u001b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00050\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00050\u0004X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u001d\u00a8\u00064"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "genreList",
        "",
        "Lkotlin/Pair;",
        "",
        "",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "getIconId",
        "()Ljava/lang/Integer;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "getMapper",
        "()Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "mapper$delegate",
        "Lkotlin/Lazy;",
        "name",
        "getName",
        "orderBys",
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
        "parseSearchResults",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "document",
        "Lorg/jsoup/nodes/Document;",
        "search",
        "query",
        "SchemaAuthor",
        "SchemaBook",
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
.field private final genreList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final hasMainPage:Z

.field private final iconId:I

.field private final mainUrl:Ljava/lang/String;

.field private final mapper$delegate:Lkotlin/Lazy;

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
    .registers 17

    move-object/from16 v0, p0

    .line 8
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 9
    const-string v1, "AsianNovel"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->name:Ljava/lang/String;

    .line 10
    const-string v1, "https://www.asianovel.net"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->mainUrl:Ljava/lang/String;

    const/4 v1, 0x1

    .line 11
    iput-boolean v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->hasMainPage:Z

    .line 12
    sget v2, Lcom/lagradost/quicknovel/common/R$drawable;->icon_asiannovel:I

    iput v2, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->iconId:I

    .line 14
    sget-object v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-static {v2}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v2

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->mapper$delegate:Lkotlin/Lazy;

    const/4 v2, 0x4

    .line 20
    new-array v3, v2, [Lkotlin/Pair;

    const-string v4, "Updated"

    const-string v5, "modified"

    invoke-static {v4, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 21
    const-string v4, "Published"

    const-string v6, "date"

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v1

    .line 22
    const-string v4, "Title"

    const-string v6, "title"

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v3, v6

    .line 23
    const-string v4, "Comments"

    const-string v7, "comment_count"

    invoke-static {v4, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v7, 0x3

    aput-object v4, v3, v7

    .line 19
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->orderBys:Ljava/util/List;

    const/16 v3, 0x24

    .line 27
    new-array v3, v3, [Lkotlin/Pair;

    new-instance v4, Lkotlin/Pair;

    const/4 v8, 0x7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Action"

    invoke-direct {v4, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v3, v5

    .line 28
    new-instance v4, Lkotlin/Pair;

    const/16 v5, 0xd

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Adult"

    invoke-direct {v4, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v3, v1

    .line 29
    new-instance v1, Lkotlin/Pair;

    const/16 v4, 0x10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Adventure"

    invoke-direct {v1, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v6

    .line 30
    new-instance v1, Lkotlin/Pair;

    const/16 v6, 0x22

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "BL"

    invoke-direct {v1, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v7

    .line 31
    new-instance v1, Lkotlin/Pair;

    const/16 v7, 0x9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Comedy"

    invoke-direct {v1, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v2

    .line 32
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Drama"

    invoke-direct {v1, v10, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x5

    aput-object v1, v3, v9

    .line 33
    new-instance v1, Lkotlin/Pair;

    const/16 v9, 0x1e

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "Ecchi"

    invoke-direct {v1, v11, v10}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x6

    aput-object v1, v3, v10

    .line 34
    new-instance v1, Lkotlin/Pair;

    const-string v11, "Fantasy"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {v1, v11, v10}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v8

    .line 35
    new-instance v1, Lkotlin/Pair;

    const/16 v8, 0x14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v11, "Gender Bender"

    invoke-direct {v1, v11, v10}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v10, 0x8

    aput-object v1, v3, v10

    .line 36
    new-instance v1, Lkotlin/Pair;

    const/16 v11, 0x23

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "GL&Lesbian"

    invoke-direct {v1, v13, v12}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v7

    .line 37
    new-instance v1, Lkotlin/Pair;

    const/16 v7, 0x13

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "Harem"

    invoke-direct {v1, v13, v12}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v12, 0xa

    aput-object v1, v3, v12

    .line 38
    new-instance v1, Lkotlin/Pair;

    const/16 v13, 0x11

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "Historical"

    invoke-direct {v1, v15, v14}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v2

    .line 39
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v15, "Horror"

    invoke-direct {v1, v15, v14}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v14, 0xc

    aput-object v1, v3, v14

    .line 40
    new-instance v1, Lkotlin/Pair;

    const/16 v15, 0x1f

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v6, "Josei"

    invoke-direct {v1, v6, v11}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v5

    .line 41
    new-instance v1, Lkotlin/Pair;

    const/16 v5, 0x21

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "Martial Arts"

    invoke-direct {v1, v6, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v5, 0xe

    aput-object v1, v3, v5

    .line 42
    new-instance v1, Lkotlin/Pair;

    const/16 v5, 0x20

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "Mature"

    invoke-direct {v1, v6, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v5, 0xf

    aput-object v1, v3, v5

    .line 43
    new-instance v1, Lkotlin/Pair;

    const/16 v5, 0x16

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "Mecha"

    invoke-direct {v1, v6, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v4

    .line 44
    new-instance v1, Lkotlin/Pair;

    const/16 v4, 0x12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "Mystery"

    invoke-direct {v1, v5, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v13

    .line 45
    new-instance v1, Lkotlin/Pair;

    const/16 v4, 0x17

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "Psychological"

    invoke-direct {v1, v5, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v4, 0x12

    aput-object v1, v3, v4

    .line 46
    new-instance v1, Lkotlin/Pair;

    const-string v4, "Romance"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v7

    .line 47
    new-instance v1, Lkotlin/Pair;

    const/16 v4, 0x18

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "School Life"

    invoke-direct {v1, v5, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v8

    .line 48
    new-instance v1, Lkotlin/Pair;

    const/16 v4, 0x19

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "Sci-fi"

    invoke-direct {v1, v5, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v2

    .line 49
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x324

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Seinen"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x16

    aput-object v1, v3, v2

    .line 50
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x326

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Shoujo Ai"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x17

    aput-object v1, v3, v2

    .line 51
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x329

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Shounen"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x18

    aput-object v1, v3, v2

    .line 52
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x32a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Shounen Ai"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x19

    aput-object v1, v3, v2

    .line 53
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x1a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Slice of Life"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1a

    aput-object v1, v3, v2

    .line 54
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x1b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Smut"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1b

    aput-object v1, v3, v2

    .line 55
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x1c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Sports"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1c

    aput-object v1, v3, v2

    .line 56
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Supernatural"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1d

    aput-object v1, v3, v2

    .line 57
    new-instance v1, Lkotlin/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Tragedy"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v9

    .line 58
    new-instance v1, Lkotlin/Pair;

    const-string v2, "Wuxia"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v1, v3, v15

    .line 59
    new-instance v1, Lkotlin/Pair;

    const-string v2, "Xianxia"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x20

    aput-object v1, v3, v2

    .line 60
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Xuanhuan"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x21

    aput-object v1, v3, v2

    .line 61
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x327

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Yaoi"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x22

    aput-object v1, v3, v2

    .line 62
    new-instance v1, Lkotlin/Pair;

    const/16 v2, 0x328

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Yuri"

    invoke-direct {v1, v4, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x23

    aput-object v1, v3, v2

    .line 26
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->genreList:Ljava/util/List;

    .line 65
    const-string v2, "All"

    const-string v3, ""

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    check-cast v1, Ljava/lang/Iterable;

    .line 223
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 224
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2d8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 225
    check-cast v4, Lkotlin/Pair;

    .line 65
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    .line 225
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2b2

    .line 226
    :cond_2d8
    check-cast v3, Ljava/util/List;

    .line 223
    check-cast v3, Ljava/lang/Iterable;

    .line 65
    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->tags:Ljava/util/List;

    return-void
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method

.method private final parseSearchResults(Lorg/jsoup/nodes/Document;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/jsoup/nodes/Document;",
            ")",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/SearchResponse;",
            ">;"
        }
    .end annotation

    .line 91
    const-string v0, ".card__body"

    invoke-virtual {p1, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p1

    const-string v0, "select(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 236
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 235
    check-cast v1, Lorg/jsoup/nodes/Element;

    .line 92
    const-string v2, ".card__title a"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2e

    goto :goto_74

    :cond_2e
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 93
    const-string v4, "href"

    invoke-virtual {v2, v4}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_3a

    goto :goto_74

    :cond_3a
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 94
    const-string v5, ".card__image img"

    invoke-virtual {v1, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_4b

    const-string v3, "src"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Element;->absUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 95
    :cond_4b
    move-object v5, p0

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v4}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;

    invoke-direct {v1, p0, v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Ljava/lang/String;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v3

    :goto_74
    if-eqz v3, :cond_18

    .line 235
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_18

    .line 239
    :cond_7a
    check-cast v0, Ljava/util/List;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 11
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 12
    iget v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 10
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->name:Ljava/lang/String;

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

    .line 19
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->orderBys:Ljava/util/List;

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

    .line 65
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 33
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 101
    iget v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    const/4 v15, 0x1

    const/4 v14, 0x2

    if-eqz v3, :cond_49

    if-eq v3, v15, :cond_3a

    if-ne v3, v14, :cond_32

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_387

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v11, v3

    move-object v12, v4

    move-object v4, v5

    goto :goto_83

    :cond_49
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 102
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$1:Ljava/lang/Object;

    iput v15, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v21, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v12, v21

    if-ne v3, v12, :cond_80

    return-object v12

    :cond_80
    move-object v4, v0

    move-object v11, v1

    move-object v1, v3

    :goto_83
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 105
    new-instance v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 106
    new-instance v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 107
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 108
    new-instance v8, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v8}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 110
    const-string v3, "script[type=application/ld+json]:contains(Book)"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_b0

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->data()Ljava/lang/String;

    move-result-object v3

    goto :goto_b1

    :cond_b0
    const/4 v3, 0x0

    .line 111
    :goto_b1
    const-string v9, ""

    if-eqz v3, :cond_f9

    .line 113
    :try_start_b5
    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v10

    const-class v14, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    invoke-virtual {v10, v3, v14}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    .line 114
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->getName()Ljava/lang/String;

    move-result-object v10
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_c5} :catch_f9

    if-nez v10, :cond_c8

    move-object v10, v9

    .line 115
    :cond_c8
    :try_start_c8
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->getImage()Ljava/util/List;

    move-result-object v14

    if-eqz v14, :cond_d5

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    goto :goto_d6

    :cond_d5
    const/4 v14, 0x0

    :goto_d6
    iput-object v14, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 116
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->getAuthor()Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    move-result-object v14

    if-eqz v14, :cond_e3

    invoke-virtual {v14}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->getName()Ljava/lang/String;

    move-result-object v14

    goto :goto_e4

    :cond_e3
    const/4 v14, 0x0

    :goto_e4
    iput-object v14, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 117
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->getDescription()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 118
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->getGenre()Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_f6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :cond_f6
    iput-object v3, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_f8} :catch_fa

    goto :goto_fa

    :catch_f9
    :cond_f9
    move-object v10, v9

    .line 122
    :catch_fa
    :goto_fa
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const-string v15, "text(...)"

    const-string v13, "select(...)"

    if-nez v3, :cond_1c3

    .line 123
    const-string v3, "h1.story__identity-title"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_121

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_121

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_135

    .line 124
    :cond_121
    const-string v3, "meta[property=og:title]"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_130

    const-string v10, "content"

    invoke-virtual {v3, v10}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_131

    :cond_130
    const/4 v3, 0x0

    :goto_131
    if-nez v3, :cond_135

    .line 125
    const-string v3, "Unknown"

    .line 126
    :cond_135
    const-string v10, ".story__thumbnail img"

    invoke-virtual {v1, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_144

    const-string v14, "src"

    invoke-virtual {v10, v14}, Lorg/jsoup/nodes/Element;->absUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_145

    :cond_144
    const/4 v10, 0x0

    :goto_145
    iput-object v10, v5, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 127
    const-string v10, ".story__identity-meta .author"

    invoke-virtual {v1, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_160

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_160

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_161

    :cond_160
    const/4 v10, 0x0

    :goto_161
    iput-object v10, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 128
    const-string v10, ".story__summary p"

    invoke-virtual {v1, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_17c

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_17c

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_17d

    :cond_17c
    const/4 v10, 0x0

    :goto_17d
    iput-object v10, v7, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 129
    const-string v10, ".story__taxonomies .tag-pill"

    invoke-virtual {v1, v10}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v10

    invoke-static {v10, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Ljava/lang/Iterable;

    .line 240
    new-instance v14, Ljava/util/ArrayList;

    move-object/from16 v16, v3

    const/16 v0, 0xa

    invoke-static {v10, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v14, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v14, Ljava/util/Collection;

    .line 241
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1be

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 242
    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 129
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 242
    invoke-interface {v14, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_19d

    .line 243
    :cond_1be
    check-cast v14, Ljava/util/List;

    .line 129
    iput-object v14, v8, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    goto :goto_1c5

    :cond_1c3
    move-object/from16 v16, v10

    .line 132
    :goto_1c5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 133
    const-string v3, "script[type=application/ld+json]:contains(ItemList)"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_1d9

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->data()Ljava/lang/String;

    move-result-object v3

    goto :goto_1da

    :cond_1d9
    const/4 v3, 0x0

    :goto_1da
    if-eqz v3, :cond_213

    .line 136
    :try_start_1dc
    new-instance v14, Lkotlin/text/Regex;

    const-string v10, "\"url\":\\s*\"([^\"]+/chapter/[^\"]+)\""

    invoke-direct {v14, v10}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 137
    check-cast v3, Ljava/lang/CharSequence;
    :try_end_1e5
    .catch Ljava/lang/Exception; {:try_start_1dc .. :try_end_1e5} :catch_213

    move-object/from16 v18, v9

    move-object/from16 v21, v12

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x2

    :try_start_1ec
    invoke-static {v14, v3, v10, v12, v9}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 244
    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1f4
    :goto_1f4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_211

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkotlin/text/MatchResult;

    .line 138
    invoke-interface {v9}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v9
    :try_end_204
    .catch Ljava/lang/Exception; {:try_start_1ec .. :try_end_204} :catch_211

    const/4 v10, 0x1

    :try_start_205
    invoke-static {v9, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_1f4

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_210
    .catch Ljava/lang/Exception; {:try_start_205 .. :try_end_210} :catch_219

    goto :goto_1f4

    :catch_211
    :cond_211
    const/4 v10, 0x1

    goto :goto_219

    :catch_213
    :cond_213
    move-object/from16 v18, v9

    move-object/from16 v21, v12

    const/4 v10, 0x1

    const/4 v12, 0x2

    .line 143
    :catch_219
    :goto_219
    const-string v3, ".chapter-group__list-item a"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 247
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .line 256
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_22f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_29d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 255
    check-cast v13, Lorg/jsoup/nodes/Element;

    .line 144
    const-string v14, "href"

    invoke-virtual {v13, v14}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 145
    invoke-static {v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v14

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v19

    if-nez v19, :cond_289

    const-string v19, "/chapter/"

    move-object/from16 v20, v3

    move-object/from16 v3, v19

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v22, v2

    move-object/from16 v19, v11

    const/4 v2, 0x0

    const/4 v11, 0x0

    invoke-static {v10, v3, v11, v12, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_262

    goto :goto_28f

    .line 146
    :cond_262
    move-object v2, v4

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v13}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static {v2, v14}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v28, 0xc

    const/16 v29, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v23, v2

    invoke-static/range {v23 .. v29}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v2

    goto :goto_290

    :cond_289
    move-object/from16 v22, v2

    move-object/from16 v20, v3

    move-object/from16 v19, v11

    :goto_28f
    const/4 v2, 0x0

    :goto_290
    if-eqz v2, :cond_295

    .line 255
    invoke-interface {v9, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_295
    move-object/from16 v11, v19

    move-object/from16 v3, v20

    move-object/from16 v2, v22

    const/4 v10, 0x1

    goto :goto_22f

    :cond_29d
    move-object/from16 v22, v2

    move-object/from16 v19, v11

    .line 259
    check-cast v9, Ljava/util/List;

    .line 149
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_308

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    if-eqz v2, :cond_308

    .line 150
    check-cast v0, Ljava/lang/Iterable;

    .line 260
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 262
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v10, 0x0

    :goto_2c8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_304

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v9, v10, 0x1

    if-gez v10, :cond_2d9

    .line 263
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_2d9
    check-cast v3, Ljava/lang/String;

    .line 151
    move-object v10, v4

    check-cast v10, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "Chapter "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static {v10, v3}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v28, 0xc

    const/16 v29, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v23, v10

    invoke-static/range {v23 .. v29}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v3

    .line 263
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v10, v9

    goto :goto_2c8

    .line 264
    :cond_304
    check-cast v2, Ljava/util/List;

    move-object v0, v2

    goto :goto_30e

    .line 154
    :cond_308
    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 157
    :goto_30e
    const-string v2, ".story__meta .story__status"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_32c

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_32c

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez v1, :cond_32a

    goto :goto_32c

    :cond_32a
    move-object v9, v1

    goto :goto_32e

    :cond_32c
    :goto_32c
    move-object/from16 v9, v18

    .line 159
    :goto_32e
    check-cast v9, Ljava/lang/CharSequence;

    const-string v1, "ongoing"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v9, v1, v2, v12, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_340

    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    :goto_33e
    move-object v9, v1

    goto :goto_35d

    .line 160
    :cond_340
    const-string v1, "completed"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v9, v1, v2, v12, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34d

    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33e

    .line 161
    :cond_34d
    const-string v1, "hiatus"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v9, v1, v2, v12, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35a

    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33e

    .line 162
    :cond_35a
    sget-object v1, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_33e

    .line 165
    :goto_35d
    move-object v1, v4

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;

    const/4 v10, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v10}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v8, v2

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object/from16 v2, v22

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->L$1:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    const/4 v7, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v3, v1

    move-object/from16 v4, v16

    move-object/from16 v5, v19

    move-object v6, v0

    move-object v9, v2

    invoke-static/range {v3 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v0, v21

    if-ne v1, v0, :cond_387

    return-object v0

    :cond_387
    :goto_387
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

    instance-of v1, v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;

    if-eqz v1, :cond_18

    move-object v1, v0

    check-cast v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;

    iget v2, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_18

    iget v0, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    move-object/from16 v2, p0

    goto :goto_1f

    :cond_18
    new-instance v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v0, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 174
    iget v3, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    const/4 v15, 0x1

    if-eqz v3, :cond_38

    if-ne v3, v15, :cond_30

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_62

    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 175
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput v15, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move v15, v0

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object v0, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v1

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_61

    return-object v0

    :cond_61
    move-object v0, v1

    :goto_62
    check-cast v0, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v0}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    const-string v3, "#chapter-content, .chapter__content"

    invoke-virtual {v0, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1aa

    .line 181
    const-string v4, ".resize-font, .chapter-formatting"

    invoke-virtual {v0, v4}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-nez v4, :cond_83

    goto :goto_87

    :cond_83
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, v4

    .line 182
    :goto_87
    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->children()Lorg/jsoup/select/Elements;

    move-result-object v0

    const-string v4, "children(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 265
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_96
    :goto_96
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1aa

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jsoup/nodes/Element;

    .line 183
    const-string v5, "adsbygoogle"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->hasClass(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1a7

    const-string v5, "id"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "attr(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "ad"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_96

    .line 184
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "script"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_96

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ins"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_db

    goto :goto_96

    .line 188
    :cond_db
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->tagName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_96

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/16 v8, 0x70

    if-eq v6, v8, :cond_161

    const v8, 0x197c3

    if-eq v6, v8, :cond_12b

    packed-switch v6, :pswitch_data_1bc

    goto :goto_96

    :pswitch_f2
    const-string v6, "h3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10d

    goto :goto_96

    :pswitch_fb
    const-string v6, "h2"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10d

    goto :goto_96

    :pswitch_104
    const-string v6, "h1"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10d

    goto :goto_96

    .line 196
    :cond_10d
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "<h3>"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</h3>\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_96

    .line 188
    :cond_12b
    const-string v6, "img"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_135

    goto/16 :goto_96

    .line 199
    :cond_135
    const-string v5, "src"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->absUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 200
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-lez v5, :cond_96

    .line 201
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "<img src=\""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\">\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_96

    .line 188
    :cond_161
    const-string v6, "p"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16b

    goto/16 :goto_96

    .line 190
    :cond_16b
    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_17f

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_180

    :cond_17f
    move-object v4, v3

    .line 191
    :goto_180
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_96

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_18d

    goto/16 :goto_96

    .line 192
    :cond_18d
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "<p>"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</p>\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_96

    :cond_1a7
    const/4 v7, 0x1

    goto/16 :goto_96

    .line 207
    :cond_1aa
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1bb

    move-object v3, v0

    :cond_1bb
    return-object v3

    :pswitch_data_1bc
    .packed-switch 0xcc9
        :pswitch_104
        :pswitch_fb
        :pswitch_f2
    .end packed-switch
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

    instance-of v4, v3, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;

    if-eqz v4, :cond_1c

    move-object v4, v3

    check-cast v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;

    iget v5, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_1c

    iget v3, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    sub-int/2addr v3, v6

    iput v3, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    goto :goto_21

    :cond_1c
    new-instance v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_21
    iget-object v3, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 67
    iget v5, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    const/4 v7, 0x1

    if-eqz v5, :cond_43

    if-ne v5, v7, :cond_3b

    iget-object v1, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_107

    :cond_3b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    invoke-static {v3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 73
    const-string v3, "/"

    if-le v1, v7, :cond_5e

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "page/"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_60

    :cond_5e
    const-string v1, ""

    .line 74
    :goto_60
    move-object v5, v2

    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, "modified"

    const-string v9, "&order=desc"

    if-eqz v5, :cond_b0

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_70

    goto :goto_b0

    :cond_70
    const-string v5, "All"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    goto :goto_b0

    .line 77
    :cond_79
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    if-nez p3, :cond_80

    goto :goto_82

    :cond_80
    move-object/from16 v8, p3

    :goto_82
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "?s=&post_type=fcn_story&genres="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&orderby="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_dc

    .line 75
    :cond_b0
    :goto_b0
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    if-nez p3, :cond_b7

    goto :goto_b9

    :cond_b7
    move-object/from16 v8, p3

    :goto_b9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?s=&post_type=fcn_story&orderby="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    :goto_dc
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v5

    iput-object v0, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v7, v4, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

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

    if-ne v3, v2, :cond_106

    return-object v2

    :cond_106
    move-object v2, v0

    :goto_107
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 80
    invoke-direct {v2, v3}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->parseSearchResults(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v2

    .line 81
    new-instance v3, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v3, v1, v2}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v3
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 84
    iget v3, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_90

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 85
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->getMainUrl()Ljava/lang/String;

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

    const-string v3, "&post_type=fcn_story"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 86
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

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

    .line 87
    invoke-direct {v2, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->parseSearchResults(Lorg/jsoup/nodes/Document;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.SchemaAuthor (com.lagradost.quicknovel.providers.AsianNovelProvider$SchemaAuthor)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;
.super Ljava/lang/Object;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SchemaAuthor"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u000b\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u0015\u0010\u0008\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u000c\u001a\u00020\rH\u00d6\u0001J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;",
        "",
        "name",
        "",
        "(Ljava/lang/String;)V",
        "getName",
        "()Ljava/lang/String;",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    :cond_6
    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;
    .registers 3

    new-instance v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    invoke-direct {v0, p1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    return v2

    :cond_17
    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 219
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->name:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SchemaAuthor(name="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.SchemaBook (com.lagradost.quicknovel.providers.AsianNovelProvider$SchemaBook)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;
.super Ljava/lang/Object;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SchemaBook"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001BK\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0010\u0008\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008\u0012\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008\u00a2\u0006\u0002\u0010\nJ\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\u0011\u0010\u0016\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008H\u00c6\u0003J\u0011\u0010\u0017\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008H\u00c6\u0003JQ\u0010\u0018\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0010\u0008\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00082\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008H\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000e\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;",
        "",
        "name",
        "",
        "description",
        "author",
        "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;",
        "image",
        "",
        "genre",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)V",
        "getAuthor",
        "()Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;",
        "getDescription",
        "()Ljava/lang/String;",
        "getGenre",
        "()Ljava/util/List;",
        "getImage",
        "getName",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field private final author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

.field private final description:Ljava/lang/String;

.field private final genre:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final image:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    .line 212
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    .line 213
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    .line 214
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    .line 215
    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 15

    and-int/lit8 p7, p6, 0x2

    const/4 v0, 0x0

    if-eqz p7, :cond_7

    move-object v3, v0

    goto :goto_8

    :cond_7
    move-object v3, p2

    :goto_8
    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_e

    move-object v4, v0

    goto :goto_f

    :cond_e
    move-object v4, p3

    :goto_f
    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_15

    move-object v5, v0

    goto :goto_16

    :cond_15
    move-object v5, p4

    :goto_16
    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_1c

    move-object v6, v0

    goto :goto_1d

    :cond_1c
    move-object v6, p5

    :goto_1d
    move-object v1, p0

    move-object v2, p1

    .line 210
    invoke-direct/range {v1 .. v6}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;
    .registers 11

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    :cond_c
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_13

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    :cond_13
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_1a

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    :cond_1a
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_21

    iget-object p5, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    :cond_21
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    return-object v0
.end method

.method public final component5()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;"
        }
    .end annotation

    new-instance v6, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;Ljava/util/List;Ljava/util/List;)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return v2

    :cond_38
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    return v2

    :cond_43
    return v0
.end method

.method public final getAuthor()Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;
    .registers 2

    .line 213
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getGenre()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 215
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    return-object v0
.end method

.method public final getImage()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    if-nez v2, :cond_2d

    move v2, v1

    goto :goto_31

    :cond_2d
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_31
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    if-nez v2, :cond_39

    goto :goto_3d

    :cond_39
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_3d
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->description:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->author:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaAuthor;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->image:Ljava/util/List;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$SchemaBook;->genre:Ljava/util/List;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "SchemaBook(name="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", description="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", author="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", image="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", genre="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.AsianNovelProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.AsianNovelProvider"
    f = "AsianNovelProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x66,
        0xa5
    }
    m = "load"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.AnonymousClass4 (com.lagradost.quicknovel.providers.AsianNovelProvider$load$4)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AsianNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.AsianNovelProvider$load$4"
    f = "AsianNovelProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $cover:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $genres:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

.field final synthetic $synopsis:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$cover:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$author:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$synopsis:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$genres:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 12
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

    new-instance v8, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$cover:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$author:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$synopsis:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$genres:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;-><init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 165
    iget v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->label:I

    if-nez v0, :cond_42

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 166
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$cover:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$author:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$synopsis:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 169
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$genres:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 170
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$load$4;->$releaseStatus:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 171
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 165
    :cond_42
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.C00401 (com.lagradost.quicknovel.providers.AsianNovelProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.AsianNovelProvider"
    f = "AsianNovelProvider.kt"
    i = {}
    l = {
        0xaf
    }
    m = "loadHtml"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.C00411 (com.lagradost.quicknovel.providers.AsianNovelProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.AsianNovelProvider"
    f = "AsianNovelProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x4f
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider.C00421 (com.lagradost.quicknovel.providers.AsianNovelProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "AsianNovelProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.AsianNovelProvider"
    f = "AsianNovelProvider.kt"
    i = {
        0x0
    }
    l = {
        0x56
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider$mapper$2 (com.lagradost.quicknovel.providers.AsianNovelProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "AsianNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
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


# static fields
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 4

    .line 15
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 16
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 14
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.AsianNovelProvider$parseSearchResults$1$1 (com.lagradost.quicknovel.providers.AsianNovelProvider$parseSearchResults$1$1)
.class final Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "AsianNovelProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/AsianNovelProvider;->parseSearchResults(Lorg/jsoup/nodes/Document;)Ljava/util/List;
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
.field final synthetic $coverUrl:Ljava/lang/String;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/AsianNovelProvider;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;->$coverUrl:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 95
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;->this$0:Lcom/lagradost/quicknovel/providers/AsianNovelProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/AsianNovelProvider$parseSearchResults$1$1;->$coverUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
