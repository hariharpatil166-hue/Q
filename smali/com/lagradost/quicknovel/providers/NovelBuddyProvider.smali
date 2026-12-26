###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider (com.lagradost.quicknovel.providers.NovelBuddyProvider)
.class public final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "NovelBuddyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNovelBuddyProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelBuddyProvider.kt\ncom/lagradost/quicknovel/providers/NovelBuddyProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,266:1\n1855#2,2:267\n1855#2,2:269\n*S KotlinDebug\n*F\n+ 1 NovelBuddyProvider.kt\ncom/lagradost/quicknovel/providers/NovelBuddyProvider\n*L\n138#1:267,2\n156#1:269,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010%\u001a\u00020\u00042\u0006\u0010&\u001a\u00020\u0004H\u0002J\u0016\u0010\'\u001a\u00020(2\u0006\u0010&\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010)J\u0018\u0010*\u001a\u0004\u0018\u00010\u00042\u0006\u0010&\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010)J4\u0010+\u001a\u00020,2\u0006\u0010-\u001a\u00020\u00102\u0008\u0010.\u001a\u0004\u0018\u00010\u00042\u0008\u0010/\u001a\u0004\u0018\u00010\u00042\u0008\u00100\u001a\u0004\u0018\u00010\u0004H\u0096@\u00a2\u0006\u0002\u00101J\u001c\u00102\u001a\u0008\u0012\u0004\u0012\u0002030\u001f2\u0006\u00104\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u0010)R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0005\u001a\u00020\u00068BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u0014\u0010\u000b\u001a\u00020\u000cX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u000f\u001a\u00020\u0010X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0014\u0010\u0013\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R#\u0010\u0016\u001a\n \u0018*\u0004\u0018\u00010\u00170\u00178BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001b\u0010\n\u001a\u0004\u0008\u0019\u0010\u001aR\u0014\u0010\u001c\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0015R&\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040 0\u001fX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010\"R&\u0010#\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040 0\u001fX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\"\u00a8\u00065"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "apiUrl",
        "",
        "fwnRegex",
        "Lkotlin/text/Regex;",
        "getFwnRegex",
        "()Lkotlin/text/Regex;",
        "fwnRegex$delegate",
        "Lkotlin/Lazy;",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconId",
        "",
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
        "name",
        "getName",
        "orderBys",
        "",
        "Lkotlin/Pair;",
        "getOrderBys",
        "()Ljava/util/List;",
        "tags",
        "getTags",
        "fixUrl",
        "url",
        "load",
        "Lcom/lagradost/quicknovel/LoadResponse;",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadHtml",
        "loadMainPage",
        "Lcom/lagradost/quicknovel/HeadMainPageResponse;",
        "page",
        "mainCategory",
        "orderBy",
        "tag",
        "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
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
.field private final apiUrl:Ljava/lang/String;

.field private final fwnRegex$delegate:Lkotlin/Lazy;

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
    .registers 11

    .line 11
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 12
    const-string v0, "NovelBuddy"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->name:Ljava/lang/String;

    .line 13
    const-string v0, "https://novelbuddy.me"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->mainUrl:Ljava/lang/String;

    .line 14
    const-string v0, "https://api.novelbuddy.me"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->apiUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->hasMainPage:Z

    .line 16
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_novelbuddy:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->iconId:I

    .line 18
    sget-object v1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->fwnRegex$delegate:Lkotlin/Lazy;

    const/16 v1, 0x5d

    .line 23
    new-array v1, v1, [Lkotlin/Pair;

    const-string v2, "Action"

    const-string v3, "action"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 24
    const-string v2, "Action Adventure"

    const-string v4, "action-adventure"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 25
    const-string v2, "ActionAdventure"

    const-string v4, "actionadventure"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v1, v4

    .line 26
    const-string v2, "Adult"

    const-string v5, "adult"

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v1, v5

    .line 27
    const-string v2, "Adventcure"

    const-string v6, "adventcure"

    invoke-static {v2, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v6, 0x4

    aput-object v2, v1, v6

    .line 28
    const-string v2, "Adventure"

    const-string v7, "adventure"

    invoke-static {v2, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v7, 0x5

    aput-object v2, v1, v7

    .line 29
    const-string v2, "Adventurer"

    const-string v8, "adventurer"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v8, 0x6

    aput-object v2, v1, v8

    .line 30
    const-string v2, "Anime & Comics"

    const-string v9, "anime-u0026-comics"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v9, 0x7

    aput-object v2, v1, v9

    .line 31
    const-string v2, "Bender"

    const-string v9, "bender"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x8

    aput-object v2, v1, v9

    .line 32
    const-string v2, "Book & Literature"

    const-string v9, "booku0026literature"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x9

    aput-object v2, v1, v9

    .line 33
    const-string v2, "Chinese"

    const-string v9, "chinese"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xa

    aput-object v2, v1, v9

    .line 34
    const-string v2, "Comed"

    const-string v9, "comed"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xb

    aput-object v2, v1, v9

    .line 35
    const-string v2, "Comedy"

    const-string v9, "comedy"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xc

    aput-object v2, v1, v9

    .line 36
    const-string v2, "ComedySlice of Life"

    const-string v9, "comedyslice-of-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xd

    aput-object v2, v1, v9

    .line 37
    const-string v2, "Cultivation"

    const-string v9, "cultivation"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xe

    aput-object v2, v1, v9

    .line 38
    const-string v2, "Drama"

    const-string v9, "drama"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0xf

    aput-object v2, v1, v9

    .line 39
    const-string v2, "dventure"

    invoke-static {v2, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x10

    aput-object v2, v1, v9

    .line 40
    const-string v2, "Eastern"

    const-string v9, "eastern"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x11

    aput-object v2, v1, v9

    .line 41
    const-string v2, "Easterni"

    const-string v9, "easterni"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x12

    aput-object v2, v1, v9

    .line 42
    const-string v2, "Ecchi"

    const-string v9, "ecchi"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x13

    aput-object v2, v1, v9

    .line 43
    const-string v2, "Ecchi Fantasy"

    const-string v9, "ecchi-fantasy"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x14

    aput-object v2, v1, v9

    .line 44
    const-string v2, "Fan-Fiction"

    const-string v9, "fan-fiction"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x15

    aput-object v2, v1, v9

    .line 45
    const-string v2, "Fanfiction"

    const-string v9, "fanfiction"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x16

    aput-object v2, v1, v9

    .line 46
    const-string v2, "Fantas"

    const-string v9, "fantas"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x17

    aput-object v2, v1, v9

    .line 47
    const-string v2, "Fantasy"

    const-string v9, "fantasy"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x18

    aput-object v2, v1, v9

    .line 48
    const-string v2, "FantasyAction"

    const-string v9, "fantasyaction"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x19

    aput-object v2, v1, v9

    .line 49
    const-string v2, "Game"

    const-string v9, "game"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1a

    aput-object v2, v1, v9

    .line 50
    const-string v2, "Games"

    const-string v9, "games"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1b

    aput-object v2, v1, v9

    .line 51
    const-string v2, "Gender"

    const-string v9, "gender"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1c

    aput-object v2, v1, v9

    .line 52
    const-string v2, "Gender Bender"

    const-string v9, "gender-bender"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1d

    aput-object v2, v1, v9

    .line 53
    const-string v2, "Harem"

    const-string v9, "harem"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1e

    aput-object v2, v1, v9

    .line 54
    const-string v2, "HaremAction"

    const-string v9, "haremaction"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x1f

    aput-object v2, v1, v9

    .line 55
    const-string v2, "Haremv"

    const-string v9, "haremv"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x20

    aput-object v2, v1, v9

    .line 56
    const-string v2, "Historica"

    const-string v9, "historica"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x21

    aput-object v2, v1, v9

    .line 57
    const-string v2, "Historical"

    const-string v9, "historical"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x22

    aput-object v2, v1, v9

    .line 58
    const-string v2, "History"

    const-string v9, "history"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x23

    aput-object v2, v1, v9

    .line 59
    const-string v2, "Horror"

    const-string v9, "horror"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x24

    aput-object v2, v1, v9

    .line 60
    const-string v2, "Isekai"

    const-string v9, "isekai"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x25

    aput-object v2, v1, v9

    .line 61
    const-string v2, "Josei"

    const-string v9, "josei"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x26

    aput-object v2, v1, v9

    .line 62
    const-string v2, "lice of Life"

    const-string v9, "lice-of-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x27

    aput-object v2, v1, v9

    .line 63
    const-string v2, "Light Novel"

    const-string v9, "light-novel"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x28

    aput-object v2, v1, v9

    .line 64
    const-string v2, "Litrpg"

    const-string v9, "litrpg"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x29

    aput-object v2, v1, v9

    .line 65
    const-string v2, "Lolicon"

    const-string v9, "lolicon"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2a

    aput-object v2, v1, v9

    .line 66
    const-string v2, "Magic"

    const-string v9, "magic"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2b

    aput-object v2, v1, v9

    .line 67
    const-string v2, "Martial"

    const-string v9, "martial"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2c

    aput-object v2, v1, v9

    .line 68
    const-string v2, "Martial Arts"

    const-string v9, "martial-arts"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2d

    aput-object v2, v1, v9

    .line 69
    const-string v2, "Mature"

    const-string v9, "mature"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2e

    aput-object v2, v1, v9

    .line 70
    const-string v2, "Mecha"

    const-string v9, "mecha"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x2f

    aput-object v2, v1, v9

    .line 71
    const-string v2, "Military"

    const-string v9, "military"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x30

    aput-object v2, v1, v9

    .line 72
    const-string v2, "Modern Life"

    const-string v9, "modern-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x31

    aput-object v2, v1, v9

    .line 73
    const-string v2, "Movies"

    const-string v9, "movies"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x32

    aput-object v2, v1, v9

    .line 74
    const-string v2, "Myster"

    const-string v9, "myster"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x33

    aput-object v2, v1, v9

    .line 75
    const-string v2, "Mystery"

    const-string v9, "mystery"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x34

    aput-object v2, v1, v9

    .line 76
    const-string v2, "Mystery.Adventure"

    const-string v9, "mystery.adventure"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x35

    aput-object v2, v1, v9

    .line 77
    const-string v2, "Psychologic"

    const-string v9, "psychologic"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x36

    aput-object v2, v1, v9

    .line 78
    const-string v2, "Psychological"

    const-string v9, "psychological"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x37

    aput-object v2, v1, v9

    .line 79
    const-string v2, "Reincarnatio"

    const-string v9, "reincarnatio"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x38

    aput-object v2, v1, v9

    .line 80
    const-string v2, "Reincarnation"

    const-string v9, "reincarnation"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x39

    aput-object v2, v1, v9

    .line 81
    const-string v2, "Romanc"

    const-string v9, "romanc"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3a

    aput-object v2, v1, v9

    .line 82
    const-string v2, "Romance"

    const-string v9, "romance"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3b

    aput-object v2, v1, v9

    .line 83
    const-string v2, "Romance.Adventure"

    const-string v9, "romance.adventure"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3c

    aput-object v2, v1, v9

    .line 84
    const-string v2, "Romance.Harem"

    const-string v9, "romance.harem"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3d

    aput-object v2, v1, v9

    .line 85
    const-string v2, "Romance.Smut"

    const-string v9, "romance.smut"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3e

    aput-object v2, v1, v9

    .line 86
    const-string v2, "RomanceAction"

    const-string v9, "romanceaction"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x3f

    aput-object v2, v1, v9

    .line 87
    const-string v2, "RomanceAdventure"

    const-string v9, "romanceadventure"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x40

    aput-object v2, v1, v9

    .line 88
    const-string v2, "RomanceHarem"

    const-string v9, "romanceharem"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x41

    aput-object v2, v1, v9

    .line 89
    const-string v2, "Romancei"

    const-string v9, "romancei"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x42

    aput-object v2, v1, v9

    .line 90
    const-string v2, "Romancem"

    const-string v9, "romancem"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x43

    aput-object v2, v1, v9

    .line 91
    const-string v2, "School Life"

    const-string v9, "school-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x44

    aput-object v2, v1, v9

    .line 92
    const-string v2, "Sci-fi"

    const-string v9, "sci-fi"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x45

    aput-object v2, v1, v9

    .line 93
    const-string v2, "Seinen"

    const-string v9, "seinen"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x46

    aput-object v2, v1, v9

    .line 94
    const-string v2, "Seinen Wuxia"

    const-string v9, "seinen-wuxia"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x47

    aput-object v2, v1, v9

    .line 95
    const-string v2, "Shoujo"

    const-string v9, "shoujo"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x48

    aput-object v2, v1, v9

    .line 96
    const-string v2, "Shoujo Ai"

    const-string v9, "shoujo-ai"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x49

    aput-object v2, v1, v9

    .line 97
    const-string v2, "Shounen"

    const-string v9, "shounen"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4a

    aput-object v2, v1, v9

    .line 98
    const-string v2, "Shounen Ai"

    const-string v9, "shounen-ai"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4b

    aput-object v2, v1, v9

    .line 99
    const-string v2, "Slice of Lif"

    const-string v9, "slice-of-lif"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4c

    aput-object v2, v1, v9

    .line 100
    const-string v2, "Slice Of Life"

    const-string v9, "slice-of-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4d

    aput-object v2, v1, v9

    .line 101
    const-string v2, "Slice of Lifel"

    const-string v9, "slice-of-lifel"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4e

    aput-object v2, v1, v9

    .line 102
    const-string v2, "Smut"

    const-string v9, "smut"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x4f

    aput-object v2, v1, v9

    .line 103
    const-string v2, "Sports"

    const-string v9, "sports"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x50

    aput-object v2, v1, v9

    .line 104
    const-string v2, "Superna"

    const-string v9, "superna"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x51

    aput-object v2, v1, v9

    .line 105
    const-string v2, "Supernatural"

    const-string v9, "supernatural"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x52

    aput-object v2, v1, v9

    .line 106
    const-string v2, "System"

    const-string v9, "system"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x53

    aput-object v2, v1, v9

    .line 107
    const-string v2, "Thriller"

    const-string v9, "thriller"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x54

    aput-object v2, v1, v9

    .line 108
    const-string v2, "Tragedy"

    const-string v9, "tragedy"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x55

    aput-object v2, v1, v9

    .line 109
    const-string v2, "Urban"

    const-string v9, "urban"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x56

    aput-object v2, v1, v9

    .line 110
    const-string v2, "Urban Life"

    const-string v9, "urban-life"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x57

    aput-object v2, v1, v9

    .line 111
    const-string v2, "Wuxia"

    const-string v9, "wuxia"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x58

    aput-object v2, v1, v9

    .line 112
    const-string v2, "Xianxia"

    const-string v9, "xianxia"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x59

    aput-object v2, v1, v9

    .line 113
    const-string v2, "Xuanhuan"

    const-string v9, "xuanhuan"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x5a

    aput-object v2, v1, v9

    .line 114
    const-string v2, "Yaoi"

    const-string v9, "yaoi"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x5b

    aput-object v2, v1, v9

    .line 115
    const-string v2, "Yuri"

    const-string v9, "yuri"

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v9, 0x5c

    aput-object v2, v1, v9

    .line 22
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->tags:Ljava/util/List;

    .line 119
    new-array v1, v8, [Lkotlin/Pair;

    const-string v2, "Most Viewed"

    const-string v8, "views"

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 120
    const-string v2, "Latest Updated"

    const-string v3, "latest"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 121
    const-string v0, "Most Popular"

    const-string v2, "popular"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v4

    .line 122
    const-string v0, "A-Z"

    const-string v2, "alphabetical"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v5

    .line 123
    const-string v0, "Highest Rating"

    const-string v2, "rating"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v6

    .line 124
    const-string v0, "Most Chapters"

    const-string v2, "chapters"

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v7

    .line 118
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->orderBys:Ljava/util/List;

    .line 127
    sget-object v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->mapper$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getApiUrl$p(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;)Ljava/lang/String;
    .registers 1

    .line 11
    iget-object p0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->apiUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getMapper(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 1

    .line 11
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object p0

    return-object p0
.end method

.method private final fixUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 259
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_c

    const-string p1, ""

    return-object p1

    .line 260
    :cond_c
    const-string v0, "//"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 261
    :cond_27
    const-string v0, "/"

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_44
    return-object p1
.end method

.method private final getFwnRegex()Lkotlin/text/Regex;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->fwnRegex$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/text/Regex;

    return-object v0
.end method

.method private final getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;
    .registers 2

    .line 127
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->mapper$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fasterxml/jackson/databind/ObjectMapper;

    return-object v0
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 15
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 16
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 13
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->name:Ljava/lang/String;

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

    .line 118
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->orderBys:Ljava/util/List;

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

    .line 22
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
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

    .line 168
    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, p2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 30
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 224
    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    const-string v15, "content"

    const/4 v13, 0x2

    const/4 v6, 0x1

    const-string v14, ""

    const/4 v12, 0x0

    if-eqz v4, :cond_68

    if-eq v4, v6, :cond_4b

    if-ne v4, v13, :cond_43

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v21, v12

    move-object/from16 v22, v14

    move-object/from16 v25, v15

    goto/16 :goto_1ab

    :cond_43
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4b
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v6, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    :try_start_57
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_62

    move-object/from16 v22, v14

    move-object/from16 v23, v15

    move-object v14, v1

    move-object v1, v4

    goto/16 :goto_11f

    :catchall_62
    move-object/from16 v22, v14

    move-object v14, v1

    move-object v1, v4

    goto/16 :goto_160

    :cond_68
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 225
    new-instance v2, Lkotlin/text/Regex;

    const-string v4, "[?&]id=([^&]+)"

    invoke-direct {v2, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    invoke-static {v2, v4, v7, v13, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v2

    if-eqz v2, :cond_89

    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_89

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_8a

    :cond_89
    move-object v2, v12

    .line 226
    :goto_8a
    new-instance v8, Lkotlin/text/Regex;

    const-string v9, "[?&]chapterId=([^&]+)"

    invoke-direct {v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v8, v4, v7, v13, v12}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    if-eqz v4, :cond_a4

    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_a4

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_a5

    :cond_a4
    move-object v4, v12

    .line 229
    :goto_a5
    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_163

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_b2

    goto/16 :goto_163

    :cond_b2
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_163

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-nez v7, :cond_bf

    goto/16 :goto_163

    .line 231
    :cond_bf
    :try_start_bf
    iget-object v7, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->apiUrl:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/titles/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "/chapters/"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 232
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v14, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I
    :try_end_f0
    .catchall {:try_start_bf .. :try_end_f0} :catchall_15d

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v22, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v23, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v24, v5

    move-object v5, v2

    move-object/from16 v18, v3

    :try_start_113
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_155

    move-object/from16 v5, v24

    if-ne v2, v5, :cond_11c

    return-object v5

    :cond_11c
    move-object v6, v0

    move-object/from16 v14, v22

    :goto_11f
    :try_start_11f
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 233
    invoke-direct {v6}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 234
    const-string v4, "data"

    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_14a

    const-string v4, "chapter"

    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2
    :try_end_13b
    .catchall {:try_start_11f .. :try_end_13b} :catchall_152

    if-eqz v2, :cond_14a

    move-object/from16 v15, v23

    :try_start_13f
    invoke-virtual {v2, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_14c

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12
    :try_end_149
    .catchall {:try_start_13f .. :try_end_149} :catchall_160

    goto :goto_14d

    :cond_14a
    move-object/from16 v15, v23

    :cond_14c
    const/4 v12, 0x0

    :goto_14d
    if-nez v12, :cond_150

    goto :goto_15a

    :cond_150
    move-object v14, v12

    goto :goto_160

    :catchall_152
    move-object/from16 v15, v23

    goto :goto_160

    :catchall_155
    move-object/from16 v15, v23

    move-object/from16 v5, v24

    move-object v6, v0

    :goto_15a
    move-object/from16 v14, v22

    goto :goto_160

    :catchall_15d
    move-object/from16 v22, v14

    move-object v6, v0

    :catchall_160
    :goto_160
    move-object v2, v1

    move-object v1, v6

    goto :goto_169

    :cond_163
    :goto_163
    move-object/from16 v22, v14

    move-object v2, v1

    move-object/from16 v14, v22

    move-object v1, v0

    .line 240
    :goto_169
    move-object v4, v14

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_1fe

    .line 241
    sget-object v4, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    const/4 v13, 0x0

    iput-object v13, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v13, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v21, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v25, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v26, v5

    move-object v5, v2

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v26

    if-ne v2, v3, :cond_1ab

    return-object v3

    :cond_1ab
    :goto_1ab
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 242
    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 243
    const-string v3, "#__NEXT_DATA__"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_1c2

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->data()Ljava/lang/String;

    move-result-object v12

    goto :goto_1c4

    :cond_1c2
    move-object/from16 v12, v21

    :goto_1c4
    if-nez v12, :cond_1c7

    return-object v21

    .line 244
    :cond_1c7
    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    invoke-virtual {v2, v12}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 245
    const-string v3, "props"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_1e6

    const-string v3, "pageProps"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_1e6

    const-string v3, "initialChapter"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    goto :goto_1e8

    :cond_1e6
    move-object/from16 v12, v21

    :goto_1e8
    if-nez v12, :cond_1eb

    return-object v21

    :cond_1eb
    move-object/from16 v2, v25

    .line 246
    invoke-virtual {v12, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_1f8

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    goto :goto_1fa

    :cond_1f8
    move-object/from16 v12, v21

    :goto_1fa
    if-nez v12, :cond_1fd

    return-object v21

    :cond_1fd
    move-object v14, v12

    .line 249
    :cond_1fe
    move-object v2, v14

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_22f

    .line 250
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "Find authorized novels in Webnovel.*?faster updates, better experience.*?Please click www\\.webnovel\\.com for visiting\\."

    sget-object v5, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v3, v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object/from16 v4, v22

    invoke-virtual {v3, v2, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 251
    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v5, "free.*?novel\\.com"

    sget-object v6, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v3, v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v3, v2, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 252
    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getFwnRegex()Lkotlin/text/Regex;

    move-result-object v1

    invoke-virtual {v1, v2, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :cond_22f
    return-object v14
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

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 132
    iget v4, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    const/4 v6, 0x1

    if-eqz v4, :cond_41

    if-ne v4, v6, :cond_39

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_b6

    :cond_39
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_41
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 133
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->apiUrl:Ljava/lang/String;

    if-nez p3, :cond_4b

    const-string v4, "views"

    goto :goto_4d

    :cond_4b
    move-object/from16 v4, p3

    :goto_4d
    if-eqz v1, :cond_5f

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "&genres="

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_61

    :cond_5f
    const-string v1, ""

    :goto_61
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/titles/search?page="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v5, p1

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "&limit=24&sort="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    .line 134
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v6, v3, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v2, 0x0

    move-object/from16 v21, v15

    move-object v15, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffe

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, v21

    if-ne v2, v3, :cond_b5

    return-object v3

    :cond_b5
    move-object v3, v0

    :goto_b6
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 135
    invoke-direct {v3}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 136
    const-string v4, "data"

    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    const/4 v4, 0x0

    if-eqz v2, :cond_d4

    const-string v5, "items"

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    goto :goto_d5

    :cond_d4
    move-object v2, v4

    .line 137
    :goto_d5
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_126

    .line 138
    check-cast v2, Ljava/lang/Iterable;

    .line 267
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_e2
    :goto_e2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_126

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 139
    const-string v7, "name"

    invoke-virtual {v6, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    if-eqz v7, :cond_fc

    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v7

    move-object v9, v7

    goto :goto_fd

    :cond_fc
    move-object v9, v4

    .line 140
    :goto_fd
    const-string v7, "url"

    invoke-virtual {v6, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    if-eqz v7, :cond_10b

    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v7

    move-object v10, v7

    goto :goto_10c

    :cond_10b
    move-object v10, v4

    :goto_10c
    if-eqz v9, :cond_e2

    if-eqz v10, :cond_e2

    .line 142
    move-object v8, v3

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v7, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;

    invoke-direct {v7, v6}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;-><init>(Lcom/fasterxml/jackson/databind/JsonNode;)V

    move-object v12, v7

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e2

    .line 147
    :cond_126
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    check-cast v5, Ljava/util/List;

    invoke-direct {v2, v1, v5}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 150
    iget v3, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_88

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 151
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->apiUrl:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/titles/search?q="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&limit=24&page=1"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 152
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_87

    return-object v2

    :cond_87
    move-object v2, v0

    :goto_88
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 153
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->getMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 154
    const-string v3, "data"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a6

    const-string v4, "items"

    invoke-virtual {v1, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    goto :goto_a7

    :cond_a6
    move-object v1, v3

    .line 155
    :goto_a7
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_f8

    .line 156
    check-cast v1, Ljava/lang/Iterable;

    .line 269
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b4
    :goto_b4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 157
    const-string v6, "name"

    invoke-virtual {v5, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_ce

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    move-object v8, v6

    goto :goto_cf

    :cond_ce
    move-object v8, v3

    .line 158
    :goto_cf
    const-string v6, "url"

    invoke-virtual {v5, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_dd

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    move-object v9, v6

    goto :goto_de

    :cond_dd
    move-object v9, v3

    :goto_de
    if-eqz v8, :cond_b4

    if-eqz v9, :cond_b4

    .line 160
    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v6, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;

    invoke-direct {v6, v5}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;-><init>(Lcom/fasterxml/jackson/databind/JsonNode;)V

    move-object v11, v6

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/4 v12, 0x4

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    :cond_f8
    return-object v4
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/lagradost/quicknovel/StreamResponse;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNovelBuddyProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NovelBuddyProvider.kt\ncom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,266:1\n1603#2,9:267\n1855#2:276\n1856#2:278\n1612#2:279\n1603#2,9:280\n1855#2:289\n1856#2:291\n1612#2:292\n1855#2,2:293\n1855#2,2:295\n1#3:277\n1#3:290\n*S KotlinDebug\n*F\n+ 1 NovelBuddyProvider.kt\ncom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2\n*L\n178#1:267,9\n178#1:276\n178#1:278\n178#1:279\n181#1:280,9\n181#1:289\n181#1:291\n181#1:292\n190#1:293,2\n203#1:295,2\n178#1:277\n181#1:290\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"
    }
    d2 = {
        "<anonymous>",
        "Lcom/lagradost/quicknovel/StreamResponse;",
        "Lkotlinx/coroutines/CoroutineScope;"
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
    c = "com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2"
    f = "NovelBuddyProvider.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xa9,
        0xb9,
        0xd7
    }
    m = "invokeSuspend"
    n = {
        "initialManga",
        "bookId",
        "title",
        "poster",
        "authorName",
        "synopsisText",
        "genres"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6"
    }
.end annotation


# instance fields
.field final synthetic $url:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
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

    new-instance p1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-direct {p1, v0, v1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;-><init>(Ljava/lang/String;Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/StreamResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 40

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 168
    iget v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->label:I

    const-string v3, ""

    const-string v4, "id"

    const/4 v5, 0x3

    const/4 v6, 0x2

    const-string v7, "name"

    const/4 v8, 0x1

    if-eqz v2, :cond_5b

    if-eq v2, v8, :cond_55

    if-eq v2, v6, :cond_28

    if-ne v2, v5, :cond_20

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    goto/16 :goto_3eb

    :cond_20
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_28
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$4:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$3:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$2:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$1:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v15, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast v15, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v5, p1

    :cond_49
    move-object v9, v12

    move-object/from16 v21, v13

    move-object v13, v15

    move-object v12, v2

    move-object/from16 v37, v11

    move-object v11, v10

    move-object/from16 v10, v37

    goto/16 :goto_233

    :cond_55
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_89

    :cond_5b
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 169
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v10

    iget-object v11, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->$url:Ljava/lang/String;

    move-object/from16 v24, v0

    check-cast v24, Lkotlin/coroutines/Continuation;

    iput v8, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->label:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0xffe

    const/16 v26, 0x0

    invoke-static/range {v10 .. v26}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_89

    return-object v1

    :cond_89
    :goto_89
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 170
    invoke-static {v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v2

    .line 171
    const-string v10, "#__NEXT_DATA__"

    invoke-virtual {v2, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v2

    if-eqz v2, :cond_a0

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->data()Ljava/lang/String;

    move-result-object v2

    goto :goto_a1

    :cond_a0
    const/4 v2, 0x0

    :goto_a1
    if-eqz v2, :cond_3fc

    .line 172
    iget-object v10, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v10}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->access$getMapper(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v10

    invoke-virtual {v10, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 173
    const-string v10, "props"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_c5

    const-string v10, "pageProps"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_c5

    const-string v10, "initialManga"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    move-object v15, v2

    goto :goto_c6

    :cond_c5
    const/4 v15, 0x0

    :goto_c6
    if-eqz v15, :cond_3f4

    .line 175
    invoke-virtual {v15, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_d4

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    goto :goto_d5

    :cond_d4
    const/4 v14, 0x0

    :goto_d5
    if-eqz v14, :cond_3ec

    .line 176
    invoke-virtual {v15, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_e2

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    goto :goto_e3

    :cond_e2
    const/4 v2, 0x0

    :goto_e3
    if-nez v2, :cond_e7

    const-string v2, "Untitled"

    :cond_e7
    move-object v13, v2

    .line 177
    const-string v2, "cover"

    invoke-virtual {v15, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_f6

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    move-object v12, v2

    goto :goto_f7

    :cond_f6
    const/4 v12, 0x0

    .line 178
    :goto_f7
    const-string v2, "authors"

    invoke-virtual {v15, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_14a

    check-cast v2, Ljava/lang/Iterable;

    .line 267
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .line 276
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10c
    :goto_10c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_12a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 275
    check-cast v11, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 178
    invoke-virtual {v11, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v11

    if-eqz v11, :cond_123

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_124

    :cond_123
    const/4 v11, 0x0

    :goto_124
    if-eqz v11, :cond_10c

    .line 275
    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_10c

    .line 279
    :cond_12a
    check-cast v10, Ljava/util/List;

    .line 178
    move-object/from16 v16, v10

    check-cast v16, Ljava/lang/Iterable;

    const-string v2, ", "

    move-object/from16 v17, v2

    check-cast v17, Ljava/lang/CharSequence;

    const/16 v23, 0x3e

    const/16 v24, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v24}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v11, v2

    goto :goto_14b

    :cond_14a
    const/4 v11, 0x0

    .line 180
    :goto_14b
    const-string v2, "summary"

    invoke-virtual {v15, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_159

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    move-object v10, v2

    goto :goto_15a

    :cond_159
    const/4 v10, 0x0

    .line 181
    :goto_15a
    const-string v2, "genres"

    invoke-virtual {v15, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_195

    check-cast v2, Ljava/lang/Iterable;

    .line 280
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v5, v16

    check-cast v5, Ljava/util/Collection;

    .line 289
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_171
    :goto_171
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_191

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 288
    move-object/from16 v9, v16

    check-cast v9, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 181
    invoke-virtual {v9, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v9

    if-eqz v9, :cond_18a

    invoke-virtual {v9}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v9

    goto :goto_18b

    :cond_18a
    const/4 v9, 0x0

    :goto_18b
    if-eqz v9, :cond_171

    .line 288
    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_171

    .line 292
    :cond_191
    check-cast v5, Ljava/util/List;

    move-object v2, v5

    goto :goto_196

    :cond_195
    const/4 v2, 0x0

    .line 183
    :goto_196
    const-string v5, "content_version"

    invoke-virtual {v15, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_1a4

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1b2

    :cond_1a4
    const-string v5, "cv"

    invoke-virtual {v15, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_1b1

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    goto :goto_1b2

    :cond_1b1
    const/4 v5, 0x0

    .line 184
    :cond_1b2
    :goto_1b2
    iget-object v9, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v9}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->access$getApiUrl$p(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v16, v5

    check-cast v16, Ljava/lang/CharSequence;

    if-eqz v16, :cond_1d5

    invoke-interface/range {v16 .. v16}, Ljava/lang/CharSequence;->length()I

    move-result v16

    if-nez v16, :cond_1c5

    goto :goto_1d5

    :cond_1c5
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v6, "?cv="

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1d6

    :cond_1d5
    :goto_1d5
    move-object v5, v3

    :goto_1d6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/titles/"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "/chapters"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    .line 185
    sget-object v5, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v20

    move-object/from16 v34, v0

    check-cast v34, Lkotlin/coroutines/Continuation;

    iput-object v15, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v14, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$1:Ljava/lang/Object;

    iput-object v13, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$2:Ljava/lang/Object;

    iput-object v12, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$3:Ljava/lang/Object;

    iput-object v11, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$5:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$6:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->label:I

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0xffe

    const/16 v36, 0x0

    invoke-static/range {v20 .. v36}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_49

    return-object v1

    :goto_233
    check-cast v5, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v5}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    .line 186
    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-static {v5}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->access$getMapper(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 187
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 189
    const-string v6, "success"

    invoke-virtual {v2, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    const-string v8, "substring(...)"

    const-string v15, "/"

    move-object/from16 v20, v3

    const-string v3, "url"

    move-object/from16 v29, v1

    const-string v1, "chapters"

    if-eqz v6, :cond_333

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v6

    move-object/from16 v22, v12

    const/4 v12, 0x1

    if-ne v6, v12, :cond_32e

    .line 190
    const-string v6, "data"

    invoke-virtual {v2, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_32e

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_32e

    check-cast v2, Ljava/lang/Iterable;

    iget-object v6, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    .line 293
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_32e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 191
    invoke-virtual {v12, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v23

    if-eqz v23, :cond_294

    invoke-virtual/range {v23 .. v23}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v23

    move-object/from16 v31, v23

    goto :goto_296

    :cond_294
    const/16 v31, 0x0

    .line 192
    :goto_296
    invoke-virtual {v12, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v23

    if-eqz v23, :cond_2a7

    invoke-virtual/range {v23 .. v23}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v23

    move-object/from16 v37, v23

    move-object/from16 v23, v2

    move-object/from16 v2, v37

    goto :goto_2aa

    :cond_2a7
    move-object/from16 v23, v2

    const/4 v2, 0x0

    .line 193
    :goto_2aa
    invoke-virtual {v12, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    if-eqz v12, :cond_2b5

    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    goto :goto_2b6

    :cond_2b5
    const/4 v12, 0x0

    :goto_2b6
    if-eqz v31, :cond_31e

    if-eqz v2, :cond_31e

    move-object/from16 v24, v4

    move-object/from16 v26, v10

    move-object/from16 v25, v11

    const/4 v4, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x2

    .line 195
    invoke-static {v2, v15, v4, v11, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_2d1

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    :cond_2d1
    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_2f7

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_2dd

    goto :goto_2f7

    :cond_2dd
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v10, "?id="

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, "&chapterId="

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2f9

    :cond_2f7
    :goto_2f7
    move-object/from16 v4, v20

    :goto_2f9
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v32

    .line 197
    move-object/from16 v30, v6

    check-cast v30, Lcom/lagradost/quicknovel/MainAPI;

    const/16 v35, 0xc

    const/16 v36, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-static/range {v30 .. v36}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_324

    :cond_31e
    move-object/from16 v24, v4

    move-object/from16 v26, v10

    move-object/from16 v25, v11

    :goto_324
    move-object/from16 v2, v23

    move-object/from16 v4, v24

    move-object/from16 v11, v25

    move-object/from16 v10, v26

    goto/16 :goto_27b

    :cond_32e
    move-object/from16 v26, v10

    move-object/from16 v25, v11

    goto :goto_339

    :cond_333
    move-object/from16 v26, v10

    move-object/from16 v25, v11

    move-object/from16 v22, v12

    .line 202
    :goto_339
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3a4

    .line 203
    invoke-virtual {v13, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_3a4

    check-cast v1, Ljava/lang/Iterable;

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    .line 295
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_34d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3a4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 204
    invoke-virtual {v4, v7}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_366

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v31, v6

    goto :goto_368

    :cond_366
    const/16 v31, 0x0

    .line 205
    :goto_368
    invoke-virtual {v4, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_374

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v4

    move-object v10, v4

    goto :goto_375

    :cond_374
    const/4 v10, 0x0

    :goto_375
    if-eqz v31, :cond_3a0

    if-eqz v10, :cond_3a0

    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v11, 0x0

    .line 207
    invoke-static {v10, v15, v4, v6, v11}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    const/4 v11, 0x1

    if-eqz v12, :cond_38a

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_38a
    move-object/from16 v32, v10

    .line 208
    move-object/from16 v30, v2

    check-cast v30, Lcom/lagradost/quicknovel/MainAPI;

    const/16 v35, 0xc

    const/16 v36, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    invoke-static/range {v30 .. v36}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_34d

    :cond_3a0
    const/4 v4, 0x0

    const/4 v6, 0x2

    const/4 v11, 0x1

    goto :goto_34d

    .line 213
    :cond_3a4
    move-object/from16 v23, v5

    check-cast v23, Ljava/util/List;

    invoke-static/range {v23 .. v23}, Lkotlin/collections/CollectionsKt;->reverse(Ljava/util/List;)V

    .line 215
    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    move-object/from16 v20, v1

    check-cast v20, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->$url:Ljava/lang/String;

    new-instance v2, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;

    const/4 v14, 0x0

    move-object v8, v2

    move-object/from16 v10, v26

    move-object/from16 v11, v25

    move-object/from16 v12, v22

    invoke-direct/range {v8 .. v14}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/fasterxml/jackson/databind/JsonNode;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v25, v2

    check-cast v25, Lkotlin/jvm/functions/Function2;

    move-object/from16 v26, v0

    check-cast v26, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$0:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$1:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$2:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$3:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$4:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$5:Ljava/lang/Object;

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->L$6:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->label:I

    const/16 v24, 0x0

    const/16 v27, 0x8

    const/16 v28, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v20 .. v28}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v2, v29

    if-ne v1, v2, :cond_3eb

    return-object v2

    :cond_3eb
    :goto_3eb
    return-object v1

    .line 175
    :cond_3ec
    new-instance v1, Ljava/lang/Error;

    const-string v2, "No book ID found"

    invoke-direct {v1, v2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v1

    .line 173
    :cond_3f4
    new-instance v1, Ljava/lang/Error;

    const-string v2, "No initialManga found"

    invoke-direct {v1, v2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v1

    .line 171
    :cond_3fc
    new-instance v1, Ljava/lang/Error;

    const-string v2, "No __NEXT_DATA__ found"

    invoke-direct {v1, v2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider.AnonymousClass2.AnonymousClass3 (com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2$3)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelBuddyProvider$load$2$3"
    f = "NovelBuddyProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $authorName:Ljava/lang/String;

.field final synthetic $genres:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $initialManga:Lcom/fasterxml/jackson/databind/JsonNode;

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $synopsisText:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/fasterxml/jackson/databind/JsonNode;Lkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/fasterxml/jackson/databind/JsonNode;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$poster:Ljava/lang/String;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$authorName:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$synopsisText:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$genres:Ljava/util/List;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$initialManga:Lcom/fasterxml/jackson/databind/JsonNode;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 11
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

    new-instance v7, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$poster:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$authorName:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$synopsisText:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$genres:Ljava/util/List;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$initialManga:Lcom/fasterxml/jackson/databind/JsonNode;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/fasterxml/jackson/databind/JsonNode;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 215
    iget v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->label:I

    if-nez v0, :cond_3a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 216
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$poster:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$authorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$synopsisText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$genres:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 220
    check-cast p1, Lcom/lagradost/quicknovel/LoadResponse;

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$load$2$3;->$initialManga:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v1, "status"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    :cond_33
    const/4 v0, 0x0

    :goto_34
    invoke-static {p1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->setStatus(Lcom/lagradost/quicknovel/LoadResponse;Ljava/lang/String;)Z

    .line 221
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 215
    :cond_3a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.NovelBuddyProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelBuddyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelBuddyProvider"
    f = "NovelBuddyProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1
    }
    l = {
        0xe8,
        0xf1
    }
    m = "loadHtml"
    n = {
        "this",
        "url",
        "content",
        "this"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider.C01321 (com.lagradost.quicknovel.providers.NovelBuddyProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelBuddyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelBuddyProvider"
    f = "NovelBuddyProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x86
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider.C01331 (com.lagradost.quicknovel.providers.NovelBuddyProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "NovelBuddyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.NovelBuddyProvider"
    f = "NovelBuddyProvider.kt"
    i = {
        0x0
    }
    l = {
        0x98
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider$fwnRegex$2 (com.lagradost.quicknovel.providers.NovelBuddyProvider$fwnRegex$2)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/text/Regex;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/text/Regex;",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 18
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$fwnRegex$2;->invoke()Lkotlin/text/Regex;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/text/Regex;
    .registers 4

    new-instance v0, Lkotlin/text/Regex;

    .line 19
    const-string v1, "(?:\ud835\udc1f|\u1d6e|\ud835\udc53|\ud835\udc87|\ud835\udcbb|\ud835\udcef|\ud835\udd23|\ud835\udd57|\ud835\uddbf|\ud835\uddf3|\ud835\ude5b|\ud835\ude8f|\uab35|\ua799|\u1e9d|\ud835\udd8b|\u24d5|\uff46|\u0192|\u1e1f|\u0283|\u0562|\u1da0|\u24a1|\u017f|\ua2b0|\u0284|\u2231|\u1d82|\ud835\ude27|\\bf)(?:\ud835\ude9b|\uab47|\u18f4|\u213e|\ud835\udeaa|\ud835\udee4|\ud835\udf1e|\ud835\udf58|\ud835\udf92|\u2c84|\u0413|\u13b1|\u14a5|\uab48|\u2c85|\uab81|\u24e1|\uff52|\u0155|\u1e59|\u0159|\u0211|\u0213|\u1e5b|\u1e5d|\u0157|\u0433|\u0550|\u027e|\u196c|\u1e5f|\u024d|\u02b3|\u24ad|\u027c|\u0453|\u1d26|\u1d89|\ud835\udc2b|\ud835\udc5f|\ud835\udc93|\ud835\udcc7|repr|rarr|\ud835\udd2f|\ud835\udd63|\ud835\udd97|\ud835\uddcb|\ud835\uddff|\ud835\ude33|\ud835\ude67|\u1d72|\u0491|\u1d63|r)(?:\u0259|\u04d9|\u2147|\uab32|\ua793|\u22f4|\ud835\udec6|\ud835\udedc|\ud835\udf00|\ud835\udf16|\ud835\udf3a||\ud835\udf74|\ud835\udf8a|\ud835\udfae|\ud835\udfc4|\u2c89|\uab9b|\ud801\udc29|\ua792|\u2c88|\u2377|\ud835\udc52|\ud835\udcee|\ud835\udd56|\ud835\udd8a|\ud835\ude26|\ud835\uddf2|\ud835\ude8e|\ud835\ude5a|\ud835\udc86|\ud835\udd22|\ud835\uddbe|\ud835\udc1e|\u04be|\u04bf|\u24d4|\uff45|\u24a0|\u00e8|\u19c9|\u00e9|\u1d92|\u00ea|\u0258|\u1f14|\u1ec1|\u1ebf|\u1ec5|\u0aef|\u01dd|\u0454|\u03b5|\u0113|\u04bd|\u025b|\u1ec3|\u1ebd|\u1e15|\u1e17|\u0115|\u0117|\u00eb|\u1ebb|\u011b|\u0205|\u0207|\u1eb9|\u1ec7|\u0229|\u0247|\u0119|\u1e1d|\u1e19|\u1e1b|\u212e|\u0435|\u0511|\u0450|\u04d7|\u1971|\u0451|\u1f10|\u1f11|\u1f12|\u1f13|\u1f15|\u212f|e)(?:\u24db|\uff4c|\u0140|\u013a|\u013e|\u1e37|\u1e39|\u1e37|\u013c|\u04c0|\u2113|\u1e3d|\u1e3b|\u0142|\uff9a|\u026d|\u019a|\u026b|\u2c61|\\||\\\\|\u0196|\u24a7|\u0285|\u01c0|\u05d5|\u05df|\u0399|\u0406|\uff5c|\u1da9|\u04cf|\ud835\udcd8|\ud835\udd40|\ud835\udda8|\ud835\udddc|\ud835\ude10|\ud835\udc25|\ud835\udc59|\ud835\udc8d|\ud835\udcc1|\ud835\udd29|\ud835\udd5d|\ud835\udd91|\u078d|\ud835\uddc5|\ud835\uddf9|\u078d|\ud835\uddc5|\ud835\uddf9|\ud835\ude2d|l)(?:.?(?:\ud835\udf4c|\uff43|\u217d|\ud835\udc1c|\ud835\udc50|\ud835\udc84|\ud835\udcb8|\ud835\udcec|\ud835\udd20|\ud835\udd54|\ud835\udd88|\ud835\udd88|\ud835\uddf0|\ud835\ude24|\ud835\ude58|\ud835\ude8c|\ud83c\udde8|\ud83c\udde8|\u1974|\u14bc|\u217d|c)(?:\u0c02|\u0c02|\u0d02|\u0d82|\u0ae6|\u0be6|\u06f5|\u2134|\ud835\udc90|\ud835\udc90|\ud835\udc90|\uab3d|\ud835\udf44|\ud835\uded4|\ud835\udf0e|\ud835\udf48|\ud835\udf82|\u10ff|\ud835\ude98|\u09e6|\u0b66|\u12d0|\ud835\uddc8|\ud835\udfbc|\u101d|\u2c9f|\ud835\ude64|\u1040|\ud801\udc2c|\ud835\udd2c|\ud801\udcea|\ud835\udcf8|\ud83c\uddf4|\u2364|\u25cb|\u03d9|\ud83c\udd7e|\ud835\udcaa|\ud835\uddae|\ud835\udfe2|\ud835\udff6|\ud835\ude7e|o|\ud835\uddfc|\ud835\udd60|\ud835\udf0a|\ud835\udc28|\ud835\udf7e|\ud835\udfb8|\u1424|\u24de|\u0473|\u19d0|\u1972|\u00f0|\uff4f|\u0c20|\u199e|\u0553|\u00f2|\u04e9|\u04e7|\u00f3|\u00ba|\u014d|\u00f4|\u01d2|\u020f|\u014f|\u1ed3|\u022d|\u1e4f|\u1f44|\u1e51|\u1e53|\u022f|\u022b|\u0e4f|\u1d0f|\u0151|\u00f6|\u047b|\u043e|\u12d0|\u01ed|\u0231|\u09e6|\u0b66|\u0665|\u0c66|\u544a\u77e5|\u0e50|\u0ed0|\u03bf|\u0585|\u1d11|\u0966|\u0a66|\u1ecf|\u01a1|\u1edd|\u1edb|\u1ee1|\u1edf|\u1ee3|\u1ecd|\u1ed9|\u01eb|\u00f8|\u01ff|\u0275|\u056e|\u1f40|\u1f41|\u03cc|\u1f78|\u1f79|\u1f42|\u1f43|\u1f45|o)(?:\u20a5|\u1d6f|\ud835\udd92|\ud835\udc26|\ud835\uddc6|\ud835\udd2a|\ud835\udd5e|\ud835\udd5e|\ud835\udd5e|\u24dc|\uff4d|\u0d28|\u1662|\u0d69|\u1e3f|\u1e41|\u217f|\u03fb|\u1e43|\u1320|\u0271|\u17f3|\u1d86|\ud835\udc8e|\ud83c\uddf2|\ud83c\uddf2|\ud83c\uddf2|\ud835\ude96|\ud835\udc5a|\ud835\uddfa|\u19d5|\u19d7|m))?"

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider$loadMainPage$2$1 (com.lagradost.quicknovel.providers.NovelBuddyProvider$loadMainPage$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/fasterxml/jackson/databind/JsonNode;


# direct methods
.method constructor <init>(Lcom/fasterxml/jackson/databind/JsonNode;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;->$item:Lcom/fasterxml/jackson/databind/JsonNode;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 142
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$loadMainPage$2$1;->$item:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v1, "cover"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider$mapper$2 (com.lagradost.quicknovel.providers.NovelBuddyProvider$mapper$2)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;-><init>()V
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;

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

    .line 128
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    .line 129
    sget-object v1, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 127
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$mapper$2;->invoke()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.NovelBuddyProvider$search$2$1 (com.lagradost.quicknovel.providers.NovelBuddyProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "NovelBuddyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/NovelBuddyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/fasterxml/jackson/databind/JsonNode;


# direct methods
.method constructor <init>(Lcom/fasterxml/jackson/databind/JsonNode;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;->$item:Lcom/fasterxml/jackson/databind/JsonNode;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 160
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/NovelBuddyProvider$search$2$1;->$item:Lcom/fasterxml/jackson/databind/JsonNode;

    const-string v1, "cover"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
