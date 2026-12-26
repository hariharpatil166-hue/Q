###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider)
.class public final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nShanghaiFantasyProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShanghaiFantasyProvider.kt\ncom/lagradost/quicknovel/providers/ShanghaiFantasyProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,315:1\n1549#2:316\n1620#2,3:317\n1603#2,9:322\n1855#2:331\n1856#2:333\n1612#2:334\n1603#2,9:337\n1855#2:346\n1856#2:348\n1612#2:349\n1549#2:350\n1620#2,3:351\n50#3:320\n43#3:321\n50#3:335\n43#3:336\n50#3:354\n43#3:355\n50#3:356\n43#3:357\n1#4:332\n1#4:347\n*S KotlinDebug\n*F\n+ 1 ShanghaiFantasyProvider.kt\ncom/lagradost/quicknovel/providers/ShanghaiFantasyProvider\n*L\n103#1:316\n103#1:317,3\n134#1:322,9\n134#1:331\n134#1:333\n134#1:334\n150#1:337,9\n150#1:346\n150#1:348\n150#1:349\n184#1:350\n184#1:351,3\n134#1:320\n134#1:321\n150#1:335\n150#1:336\n198#1:354\n198#1:355\n257#1:356\n257#1:357\n134#1:332\n150#1:347\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\u0006\u0010\u001e\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001fJ\u0018\u0010 \u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u001e\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001fJ4\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u00082\u0008\u0010$\u001a\u0004\u0018\u00010\u000e2\u0008\u0010%\u001a\u0004\u0018\u00010\u000e2\u0008\u0010&\u001a\u0004\u0018\u00010\u000eH\u0096@\u00a2\u0006\u0002\u0010\'J\u001c\u0010(\u001a\u0008\u0012\u0004\u0012\u00020)0\u000c2\u0006\u0010*\u001a\u00020\u000eH\u0096@\u00a2\u0006\u0002\u0010\u001fJ\u0010\u0010+\u001a\u00020\u000e2\u0006\u0010,\u001a\u00020\u000eH\u0002R\u0014\u0010\u0003\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u0014\u0010\u0007\u001a\u00020\u0008X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR&\u0010\u000b\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0014\u0010\u0011\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0016\u0010\u0014\u001a\n \u0016*\u0004\u0018\u00010\u00150\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0013R\u0014\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\r0\u000cX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0010\u00a8\u0006-"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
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
        "mainCategories",
        "",
        "Lkotlin/Pair;",
        "",
        "getMainCategories",
        "()Ljava/util/List;",
        "mainUrl",
        "getMainUrl",
        "()Ljava/lang/String;",
        "mapper",
        "Lcom/fasterxml/jackson/databind/ObjectMapper;",
        "kotlin.jvm.PlatformType",
        "name",
        "getName",
        "tagList",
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
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "unescapeHtmlText",
        "escaped",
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

.field private final mainCategories:Ljava/util/List;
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

.field private final mainUrl:Ljava/lang/String;

.field private final mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

.field private final name:Ljava/lang/String;

.field private final tagList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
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
    .registers 21

    move-object/from16 v0, p0

    .line 10
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 11
    const-string v1, "Shanghai Fantasy"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->name:Ljava/lang/String;

    .line 12
    const-string v1, "https://shanghaifantasy.com"

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mainUrl:Ljava/lang/String;

    const/4 v1, 0x1

    .line 13
    iput-boolean v1, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->hasMainPage:Z

    .line 14
    sget v2, Lcom/lagradost/quicknovel/common/R$drawable;->icon_shanghaifantasy:I

    iput v2, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->iconId:I

    .line 16
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    .line 17
    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const/16 v2, 0x1cc

    .line 20
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "\'70s"

    aput-object v3, v2, v4

    const-string v3, "1960s"

    aput-object v3, v2, v1

    const-string v3, "1970s"

    const/4 v5, 0x2

    aput-object v3, v2, v5

    const-string v3, "1970s Setting"

    const/4 v6, 0x3

    aput-object v3, v2, v6

    const-string v3, "1980"

    const/4 v7, 0x4

    aput-object v3, v2, v7

    const-string v3, "1980s"

    const/4 v8, 0x5

    aput-object v3, v2, v8

    const-string v3, "1990s"

    const/4 v9, 0x6

    aput-object v3, v2, v9

    const/4 v3, 0x7

    const-string v10, "1V1"

    aput-object v10, v2, v3

    const/16 v3, 0x8

    const-string v10, "70\'s Setting"

    aput-object v10, v2, v3

    const/16 v3, 0x9

    .line 21
    const-string v10, "80s Setting"

    aput-object v10, v2, v3

    const-string v3, "Abandoned"

    const/16 v10, 0xa

    aput-object v3, v2, v10

    const/16 v3, 0xb

    const-string v11, "Abandoned Child"

    aput-object v11, v2, v3

    const/16 v3, 0xc

    const-string v11, "ABO"

    aput-object v11, v2, v3

    const/16 v3, 0xd

    const-string v11, "Abuse"

    aput-object v11, v2, v3

    const/16 v3, 0xe

    const-string v11, "abuse scum"

    aput-object v11, v2, v3

    const/16 v3, 0xf

    const-string v11, "Abuse Scumbag"

    aput-object v11, v2, v3

    const/16 v3, 0x10

    .line 22
    const-string v11, "Abusive Characters"

    aput-object v11, v2, v3

    const/16 v3, 0x11

    const-string v11, "Action"

    aput-object v11, v2, v3

    const/16 v3, 0x12

    const-string v11, "Adopted Children"

    aput-object v11, v2, v3

    const/16 v3, 0x13

    const-string v11, "Adorable Baby"

    aput-object v11, v2, v3

    const/16 v3, 0x14

    const-string v11, "Adult"

    aput-object v11, v2, v3

    const/16 v3, 0x15

    const-string v11, "Adventure"

    aput-object v11, v2, v3

    const/16 v3, 0x16

    .line 23
    const-string v11, "Age Gap"

    aput-object v11, v2, v3

    const/16 v3, 0x17

    const-string v11, "All Chapters Unlocked"

    aput-object v11, v2, v3

    const/16 v3, 0x18

    const-string v11, "All Walks of Life"

    aput-object v11, v2, v3

    const/16 v3, 0x19

    const-string v11, "Alpha Male"

    aput-object v11, v2, v3

    const/16 v3, 0x1a

    const-string v11, "Alpha/Beta/Omega/"

    aput-object v11, v2, v3

    const/16 v3, 0x1b

    .line 24
    const-string v11, "Alternate History"

    aput-object v11, v2, v3

    const/16 v3, 0x1c

    const-string v11, "Alternate World"

    aput-object v11, v2, v3

    const/16 v3, 0x1d

    const-string v11, "Amnesia"

    aput-object v11, v2, v3

    const/16 v3, 0x1e

    const-string v11, "Ancient"

    aput-object v11, v2, v3

    const/16 v3, 0x1f

    const-string v11, "Ancient and Modern Times"

    aput-object v11, v2, v3

    const/16 v3, 0x20

    .line 25
    const-string v11, "Ancient China"

    aput-object v11, v2, v3

    const/16 v3, 0x21

    const-string v11, "Ancient Farming"

    aput-object v11, v2, v3

    const/16 v3, 0x22

    const-string v11, "Ancient Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x23

    const-string v11, "ancient style"

    aput-object v11, v2, v3

    const/16 v3, 0x24

    const-string v11, "Ancient Times"

    aput-object v11, v2, v3

    const/16 v3, 0x25

    .line 26
    const-string v11, "Angst"

    aput-object v11, v2, v3

    const/16 v3, 0x26

    const-string v11, "Antagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x27

    const-string v11, "Apocalypse"

    aput-object v11, v2, v3

    const/16 v3, 0x28

    const-string v11, "Arranged Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0x29

    const-string v11, "Artist (Painter)"

    aput-object v11, v2, v3

    const/16 v3, 0x2a

    const-string v11, "Awaken"

    aput-object v11, v2, v3

    const/16 v3, 0x2b

    .line 27
    const-string v11, "beast world"

    aput-object v11, v2, v3

    const/16 v3, 0x2c

    const-string v11, "Beastmen"

    aput-object v11, v2, v3

    const/16 v3, 0x2d

    const-string v11, "Beautiful Female Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x2e

    const-string v11, "Beautiful protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x2f

    const-string v11, "BG"

    aput-object v11, v2, v3

    const/16 v3, 0x30

    .line 28
    const-string v11, "Bickering Couple"

    aput-object v11, v2, v3

    const/16 v3, 0x31

    const-string v11, "big brother"

    aput-object v11, v2, v3

    const/16 v3, 0x32

    const-string v11, "BL"

    aput-object v11, v2, v3

    const/16 v3, 0x33

    const-string v11, "Book Transmigration"

    aput-object v11, v2, v3

    const/16 v3, 0x34

    const-string v11, "Both Pure"

    aput-object v11, v2, v3

    const/16 v3, 0x35

    const-string v11, "Broken Mirror Reunion"

    aput-object v11, v2, v3

    const/16 v3, 0x36

    .line 29
    const-string v11, "Building a Fortune"

    aput-object v11, v2, v3

    const/16 v3, 0x37

    const-string v11, "Building Fortune"

    aput-object v11, v2, v3

    const/16 v3, 0x38

    const-string v11, "Business"

    aput-object v11, v2, v3

    const/16 v3, 0x39

    const-string v11, "Business management"

    aput-object v11, v2, v3

    const/16 v3, 0x3a

    const-string v11, "Bussiness"

    aput-object v11, v2, v3

    const/16 v3, 0x3b

    .line 30
    const-string v11, "Campus"

    aput-object v11, v2, v3

    const/16 v3, 0x3c

    const-string v11, "Campus Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x3d

    const-string v11, "Cannon Fodder"

    aput-object v11, v2, v3

    const/16 v3, 0x3e

    const-string v11, "Capitalist Heiress"

    aput-object v11, v2, v3

    const/16 v3, 0x3f

    const-string v11, "Career Development"

    aput-object v11, v2, v3

    const/16 v3, 0x40

    .line 31
    const-string v11, "Career Woman"

    aput-object v11, v2, v3

    const/16 v3, 0x41

    const-string v11, "celebrity"

    aput-object v11, v2, v3

    const/16 v3, 0x42

    const-string v11, "CEO"

    aput-object v11, v2, v3

    const/16 v3, 0x43

    const-string v11, "Character Growth"

    aput-object v11, v2, v3

    const/16 v3, 0x44

    const-string v11, "Charming Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x45

    const-string v11, "Chasing wife"

    aput-object v11, v2, v3

    const/16 v3, 0x46

    .line 32
    const-string v11, "Child"

    aput-object v11, v2, v3

    const/16 v3, 0x47

    const-string v11, "Childcare"

    aput-object v11, v2, v3

    const/16 v3, 0x48

    const-string v11, "Childhood Love"

    aput-object v11, v2, v3

    const/16 v3, 0x49

    const-string v11, "Childhood Sweethearts"

    aput-object v11, v2, v3

    const/16 v3, 0x4a

    const-string v11, "Chubby MC"

    aput-object v11, v2, v3

    const/16 v3, 0x4b

    const-string v11, "Cold-Hearted Prince"

    aput-object v11, v2, v3

    const/16 v3, 0x4c

    .line 33
    const-string v11, "College Life"

    aput-object v11, v2, v3

    const/16 v3, 0x4d

    const-string v11, "Comedy"

    aput-object v11, v2, v3

    const/16 v3, 0x4e

    const-string v11, "coming-of-age"

    aput-object v11, v2, v3

    const/16 v3, 0x4f

    const-string v11, "Competition"

    aput-object v11, v2, v3

    const/16 v3, 0x50

    const-string v11, "contemporary"

    aput-object v11, v2, v3

    const/16 v3, 0x51

    const-string v11, "Contract Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0x52

    .line 34
    const-string v11, "Cooking"

    aput-object v11, v2, v3

    const/16 v3, 0x53

    const-string v11, "Countryside"

    aput-object v11, v2, v3

    const/16 v3, 0x54

    const-string v11, "Court Marquis"

    aput-object v11, v2, v3

    const/16 v3, 0x55

    const-string v11, "Court Nobility"

    aput-object v11, v2, v3

    const/16 v3, 0x56

    const-string v11, "Crematorium Arc"

    aput-object v11, v2, v3

    const/16 v3, 0x57

    const-string v11, "Crime"

    aput-object v11, v2, v3

    const/16 v3, 0x58

    .line 35
    const-string v11, "Crime Fiction"

    aput-object v11, v2, v3

    const/16 v3, 0x59

    const-string v11, "Crime Investigation"

    aput-object v11, v2, v3

    const/16 v3, 0x5a

    const-string v11, "Criminal"

    aput-object v11, v2, v3

    const/16 v3, 0x5b

    const-string v11, "Criminal Investigation"

    aput-object v11, v2, v3

    const/16 v3, 0x5c

    const-string v11, "cross-class encounters"

    aput-object v11, v2, v3

    const/16 v3, 0x5d

    .line 36
    const-string v11, "Crossing"

    aput-object v11, v2, v3

    const/16 v3, 0x5e

    const-string v11, "Cultivation"

    aput-object v11, v2, v3

    const/16 v3, 0x5f

    const-string v11, "Cunning Beauty"

    aput-object v11, v2, v3

    const/16 v3, 0x60

    const-string v11, "Cute Babies"

    aput-object v11, v2, v3

    const/16 v3, 0x61

    const-string v11, "cute baby"

    aput-object v11, v2, v3

    const/16 v3, 0x62

    const-string v11, "Cute Child"

    aput-object v11, v2, v3

    const/16 v3, 0x63

    .line 37
    const-string v11, "Cute Children"

    aput-object v11, v2, v3

    const/16 v3, 0x64

    const-string v11, "Cute Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x65

    const-string v11, "Daily life"

    aput-object v11, v2, v3

    const/16 v3, 0x66

    const-string v11, "Daily life with the Army"

    aput-object v11, v2, v3

    const/16 v3, 0x67

    const-string v11, "Dark Villain"

    aput-object v11, v2, v3

    const/16 v3, 0x68

    .line 38
    const-string v11, "Defying Fate"

    aput-object v11, v2, v3

    const/16 v3, 0x69

    const-string v11, "Delicate Beauty"

    aput-object v11, v2, v3

    const/16 v3, 0x6a

    const-string v11, "Demons"

    aput-object v11, v2, v3

    const/16 v3, 0x6b

    const-string v11, "Depression"

    aput-object v11, v2, v3

    const/16 v3, 0x6c

    const-string v11, "Devoted Love"

    aput-object v11, v2, v3

    const/16 v3, 0x6d

    const-string v11, "Dimensional Space"

    aput-object v11, v2, v3

    const/16 v3, 0x6e

    .line 39
    const-string v11, "Disguise"

    aput-object v11, v2, v3

    const/16 v3, 0x6f

    const-string v11, "Divorce"

    aput-object v11, v2, v3

    const/16 v3, 0x70

    const-string v11, "Divorced"

    aput-object v11, v2, v3

    const/16 v3, 0x71

    const-string v11, "domi"

    aput-object v11, v2, v3

    const/16 v3, 0x72

    const-string v11, "Doting Brother"

    aput-object v11, v2, v3

    const/16 v3, 0x73

    const-string v11, "Doting Husband"

    aput-object v11, v2, v3

    const/16 v3, 0x74

    const-string v11, "Doting Love Interest"

    aput-object v11, v2, v3

    const/16 v3, 0x75

    .line 40
    const-string v11, "doting wife"

    aput-object v11, v2, v3

    const/16 v3, 0x76

    const-string v11, "Double Purity"

    aput-object v11, v2, v3

    const/16 v3, 0x77

    const-string v11, "Drama"

    aput-object v11, v2, v3

    const/16 v3, 0x78

    const-string v11, "Dual Male Leads"

    aput-object v11, v2, v3

    const/16 v3, 0x79

    const-string v11, "Easy"

    aput-object v11, v2, v3

    const/16 v3, 0x7a

    const-string v11, "Ecchi"

    aput-object v11, v2, v3

    const/16 v3, 0x7b

    const-string v11, "Elite"

    aput-object v11, v2, v3

    const/16 v3, 0x7c

    .line 41
    const-string v11, "Emperor"

    aput-object v11, v2, v3

    const/16 v3, 0x7d

    const-string v11, "Emptying Supplies"

    aput-object v11, v2, v3

    const/16 v3, 0x7e

    const-string v11, "Enemies to Lovers"

    aput-object v11, v2, v3

    const/16 v3, 0x7f

    const-string v11, "Ensemble Cast"

    aput-object v11, v2, v3

    const/16 v3, 0x80

    const-string v11, "Ensemble Cast of Cannon Fodders"

    aput-object v11, v2, v3

    const/16 v3, 0x81

    .line 42
    const-string v11, "Entertainment"

    aput-object v11, v2, v3

    const/16 v3, 0x82

    const-string v11, "Entertainment Industry"

    aput-object v11, v2, v3

    const/16 v3, 0x83

    const-string v11, "Era"

    aput-object v11, v2, v3

    const/16 v3, 0x84

    const-string v11, "Era Farming"

    aput-object v11, v2, v3

    const/16 v3, 0x85

    const-string v11, "Era novel"

    aput-object v11, v2, v3

    const/16 v3, 0x86

    const-string v11, "Everyday Life"

    aput-object v11, v2, v3

    const/16 v3, 0x87

    .line 43
    const-string v11, "Ex-Lovers"

    aput-object v11, v2, v3

    const/16 v3, 0x88

    const-string v11, "Face-Slapping"

    aput-object v11, v2, v3

    const/16 v3, 0x89

    const-string v11, "Face-Slapping Drama"

    aput-object v11, v2, v3

    const/16 v3, 0x8a

    const-string v11, "Face-Slapping Fiction"

    aput-object v11, v2, v3

    const/16 v3, 0x8b

    const-string v11, "Fake Daughter"

    aput-object v11, v2, v3

    const/16 v3, 0x8c

    .line 44
    const-string v11, "Fake Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0x8d

    const-string v11, "fake vs. real"

    aput-object v11, v2, v3

    const/16 v3, 0x8e

    const-string v11, "fake vs. real daughter"

    aput-object v11, v2, v3

    const/16 v3, 0x8f

    const-string v11, "fake vs. real heiress"

    aput-object v11, v2, v3

    const/16 v3, 0x90

    const-string v11, "Familial Love"

    aput-object v11, v2, v3

    const/16 v3, 0x91

    .line 45
    const-string v11, "Family"

    aput-object v11, v2, v3

    const/16 v3, 0x92

    const-string v11, "family affairs"

    aput-object v11, v2, v3

    const/16 v3, 0x93

    const-string v11, "Family Bonds"

    aput-object v11, v2, v3

    const/16 v3, 0x94

    const-string v11, "Family conflict"

    aput-object v11, v2, v3

    const/16 v3, 0x95

    const-string v11, "Family Doting"

    aput-object v11, v2, v3

    const/16 v3, 0x96

    const-string v11, "Family Drama"

    aput-object v11, v2, v3

    const/16 v3, 0x97

    .line 46
    const-string v11, "Family Life"

    aput-object v11, v2, v3

    const/16 v3, 0x98

    const-string v11, "family matters"

    aput-object v11, v2, v3

    const/16 v3, 0x99

    const-string v11, "Famine Survival"

    aput-object v11, v2, v3

    const/16 v3, 0x9a

    const-string v11, "Famine Years"

    aput-object v11, v2, v3

    const/16 v3, 0x9b

    const-string v11, "Fanfiction"

    aput-object v11, v2, v3

    const/16 v3, 0x9c

    .line 47
    const-string v11, "Fanfiction (BL - Boys\' Love/Yuri)"

    aput-object v11, v2, v3

    const/16 v3, 0x9d

    const-string v11, "Fantasy"

    aput-object v11, v2, v3

    const/16 v3, 0x9e

    const-string v11, "Fantasy Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x9f

    const-string v11, "Farming"

    aput-object v11, v2, v3

    const/16 v3, 0xa0

    const-string v11, "Farming life"

    aput-object v11, v2, v3

    const/16 v3, 0xa1

    .line 48
    const-string v11, "Female Dominated"

    aput-object v11, v2, v3

    const/16 v3, 0xa2

    const-string v11, "Female Lead"

    aput-object v11, v2, v3

    const/16 v3, 0xa3

    const-string v11, "Female Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0xa4

    const-string v11, "Flash Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0xa5

    const-string v11, "Flirtatious Beauty"

    aput-object v11, v2, v3

    const/16 v3, 0xa6

    .line 49
    const-string v11, "Food"

    aput-object v11, v2, v3

    const/16 v3, 0xa7

    const-string v11, "Forced Love"

    aput-object v11, v2, v3

    const/16 v3, 0xa8

    const-string v11, "Forced Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0xa9

    const-string v11, "Forced Marriage & Possession"

    aput-object v11, v2, v3

    const/16 v3, 0xaa

    const-string v11, "forced plunder"

    aput-object v11, v2, v3

    const/16 v3, 0xab

    .line 50
    const-string v11, "Fortune"

    aput-object v11, v2, v3

    const/16 v3, 0xac

    const-string v11, "Frail Heroine"

    aput-object v11, v2, v3

    const/16 v3, 0xad

    const-string v11, "FREE NOVEL\u203c\ufe0f"

    aput-object v11, v2, v3

    const/16 v3, 0xae

    const-string v11, "Friendship"

    aput-object v11, v2, v3

    const/16 v3, 0xaf

    const-string v11, "funny light"

    aput-object v11, v2, v3

    const/16 v3, 0xb0

    const-string v11, "Funny MC"

    aput-object v11, v2, v3

    const/16 v3, 0xb1

    const-string v11, "Game"

    aput-object v11, v2, v3

    const/16 v3, 0xb2

    .line 51
    const-string v11, "Game World"

    aput-object v11, v2, v3

    const/16 v3, 0xb3

    const-string v11, "Gender Bender"

    aput-object v11, v2, v3

    const/16 v3, 0xb4

    const-string v11, "General"

    aput-object v11, v2, v3

    const/16 v3, 0xb5

    const-string v11, "Getting Rich"

    aput-object v11, v2, v3

    const/16 v3, 0xb6

    const-string v11, "Ghost"

    aput-object v11, v2, v3

    const/16 v3, 0xb7

    const-string v11, "Girls Love"

    aput-object v11, v2, v3

    const/16 v3, 0xb8

    const-string v11, "Golden Finger"

    aput-object v11, v2, v3

    const/16 v3, 0xb9

    .line 52
    const-string v11, "Gourmet Food"

    aput-object v11, v2, v3

    const/16 v3, 0xba

    const-string v11, "Group Favorite"

    aput-object v11, v2, v3

    const/16 v3, 0xbb

    const-string v11, "Group Pampering"

    aput-object v11, v2, v3

    const/16 v3, 0xbc

    const-string v11, "Growth System"

    aput-object v11, v2, v3

    const/16 v3, 0xbd

    const-string v11, "handsome male lead"

    aput-object v11, v2, v3

    const/16 v3, 0xbe

    .line 53
    const-string v11, "Harem"

    aput-object v11, v2, v3

    const/16 v3, 0xbf

    const-string v11, "HE"

    aput-object v11, v2, v3

    const/16 v3, 0xc0

    const-string v11, "Healing"

    aput-object v11, v2, v3

    const/16 v3, 0xc1

    const-string v11, "Heartwarming"

    aput-object v11, v2, v3

    const/16 v3, 0xc2

    const-string v11, "Heartwarming Daily Life"

    aput-object v11, v2, v3

    const/16 v3, 0xc3

    const-string v11, "Heaven\u2019s Chosen"

    aput-object v11, v2, v3

    const/16 v3, 0xc4

    .line 54
    const-string v11, "Hidden Identity"

    aput-object v11, v2, v3

    const/16 v3, 0xc5

    const-string v11, "Hidden Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0xc6

    const-string v11, "Historical"

    aput-object v11, v2, v3

    const/16 v3, 0xc7

    const-string v11, "Historical Era"

    aput-object v11, v2, v3

    const/16 v3, 0xc8

    const-string v11, "Historical Fiction"

    aput-object v11, v2, v3

    const/16 v3, 0xc9

    .line 55
    const-string v11, "Historical Romance"

    aput-object v11, v2, v3

    const/16 v3, 0xca

    const-string v11, "Horror"

    aput-object v11, v2, v3

    const/16 v3, 0xcb

    const-string v11, "Humor"

    aput-object v11, v2, v3

    const/16 v3, 0xcc

    const-string v11, "Industry Elite"

    aput-object v11, v2, v3

    const/16 v3, 0xcd

    const-string v11, "Inner Courtyard Schemes"

    aput-object v11, v2, v3

    const/16 v3, 0xce

    .line 56
    const-string v11, "Inspirational"

    aput-object v11, v2, v3

    const/16 v3, 0xcf

    const-string v11, "Interstellar"

    aput-object v11, v2, v3

    const/16 v3, 0xd0

    const-string v11, "Isekai"

    aput-object v11, v2, v3

    const/16 v3, 0xd1

    const-string v11, "Josei"

    aput-object v11, v2, v3

    const/16 v3, 0xd2

    const-string v11, "Just Sweetness"

    aput-object v11, v2, v3

    const/16 v3, 0xd3

    const-string v11, "large age gap"

    aput-object v11, v2, v3

    const/16 v3, 0xd4

    const-string v11, "Lazy"

    aput-object v11, v2, v3

    const/16 v3, 0xd5

    .line 57
    const-string v11, "Light Family Feuds"

    aput-object v11, v2, v3

    const/16 v3, 0xd6

    const-string v11, "Light Mystery"

    aput-object v11, v2, v3

    const/16 v3, 0xd7

    const-string v11, "Light Political Intrigue"

    aput-object v11, v2, v3

    const/16 v3, 0xd8

    const-string v11, "light romance"

    aput-object v11, v2, v3

    const/16 v3, 0xd9

    const-string v11, "Light-hearted"

    aput-object v11, v2, v3

    const/16 v3, 0xda

    .line 58
    const-string v11, "Lighthearted"

    aput-object v11, v2, v3

    const/16 v3, 0xdb

    const-string v11, "Little Black Room"

    aput-object v11, v2, v3

    const/16 v3, 0xdc

    const-string v11, "Live Streaming"

    aput-object v11, v2, v3

    const/16 v3, 0xdd

    const-string v11, "Livestream"

    aput-object v11, v2, v3

    const/16 v3, 0xde

    const-string v11, "livestreaming"

    aput-object v11, v2, v3

    const/16 v3, 0xdf

    const-string v11, "Lost Memory"

    aput-object v11, v2, v3

    const/16 v3, 0xe0

    .line 59
    const-string v11, "love"

    aput-object v11, v2, v3

    const/16 v3, 0xe1

    const-string v11, "Love After Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0xe2

    const-string v11, "Love and Hate"

    aput-object v11, v2, v3

    const/16 v3, 0xe3

    const-string v11, "love as a battlefield"

    aput-object v11, v2, v3

    const/16 v3, 0xe4

    const-string v11, "love at first sight"

    aput-object v11, v2, v3

    const/16 v3, 0xe5

    .line 60
    const-string v11, "Love Later"

    aput-object v11, v2, v3

    const/16 v3, 0xe6

    const-string v11, "Love-hate relationship"

    aput-object v11, v2, v3

    const/16 v3, 0xe7

    const-string v11, "Lucky Charm"

    aput-object v11, v2, v3

    const/16 v3, 0xe8

    const-string v11, "Lucky Koi"

    aput-object v11, v2, v3

    const/16 v3, 0xe9

    const-string v11, "Lucky Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0xea

    .line 61
    const-string v11, "Magic"

    aput-object v11, v2, v3

    const/16 v3, 0xeb

    const-string v11, "magical space"

    aput-object v11, v2, v3

    const/16 v3, 0xec

    const-string v11, "male"

    aput-object v11, v2, v3

    const/16 v3, 0xed

    const-string v11, "Male Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0xee

    const-string v11, "Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0xef

    const-string v11, "Marriage Before Love"

    aput-object v11, v2, v3

    const/16 v3, 0xf0

    .line 62
    const-string v11, "Marriage First"

    aput-object v11, v2, v3

    const/16 v3, 0xf1

    const-string v11, "Martial Arts"

    aput-object v11, v2, v3

    const/16 v3, 0xf2

    const-string v11, "Match Made in Heaven"

    aput-object v11, v2, v3

    const/16 v3, 0xf3

    const-string v11, "Matriarchal Society"

    aput-object v11, v2, v3

    const/16 v3, 0xf4

    const-string v11, "Mature"

    aput-object v11, v2, v3

    const/16 v3, 0xf5

    .line 63
    const-string v11, "Mecha"

    aput-object v11, v2, v3

    const/16 v3, 0xf6

    const-string v11, "medical skills"

    aput-object v11, v2, v3

    const/16 v3, 0xf7

    const-string v11, "Medicine"

    aput-object v11, v2, v3

    const/16 v3, 0xf8

    const-string v11, "Medicine and Poison"

    aput-object v11, v2, v3

    const/16 v3, 0xf9

    const-string v11, "Melodrama"

    aput-object v11, v2, v3

    const/16 v3, 0xfa

    const-string v11, "Metaphysics"

    aput-object v11, v2, v3

    const/16 v3, 0xfb

    .line 64
    const-string v11, "Military"

    aput-object v11, v2, v3

    const/16 v3, 0xfc

    const-string v11, "Military Husband"

    aput-object v11, v2, v3

    const/16 v3, 0xfd

    const-string v11, "Military Island"

    aput-object v11, v2, v3

    const/16 v3, 0xfe

    const-string v11, "Military Life"

    aput-object v11, v2, v3

    const/16 v3, 0xff

    const-string v11, "Military Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0x100

    .line 65
    const-string v11, "Military Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x101

    const-string v11, "Military Wedding"

    aput-object v11, v2, v3

    const/16 v3, 0x102

    const-string v11, "Military Wife"

    aput-object v11, v2, v3

    const/16 v3, 0x103

    const-string v11, "mind reading"

    aput-object v11, v2, v3

    const/16 v3, 0x104

    const-string v11, "Misunderstanding"

    aput-object v11, v2, v3

    const/16 v3, 0x105

    .line 66
    const-string v11, "Misunderstandings"

    aput-object v11, v2, v3

    const/16 v3, 0x106

    const-string v11, "Modern"

    aput-object v11, v2, v3

    const/16 v3, 0x107

    const-string v11, "Modern Day"

    aput-object v11, v2, v3

    const/16 v3, 0x108

    const-string v11, "Modern Fantasy"

    aput-object v11, v2, v3

    const/16 v3, 0x109

    const-string v11, "Modern Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x10a

    const-string v11, "Modern/Contemporary"

    aput-object v11, v2, v3

    const/16 v3, 0x10b

    .line 67
    const-string v11, "Money Depreciation"

    aput-object v11, v2, v3

    const/16 v3, 0x10c

    const-string v11, "Motivational"

    aput-object v11, v2, v3

    const/16 v3, 0x10d

    const-string v11, "Mpreg"

    aput-object v11, v2, v3

    const/16 v3, 0x10e

    const-string v11, "Multiple Children"

    aput-object v11, v2, v3

    const/16 v3, 0x10f

    const-string v11, "Multiple Male Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x110

    .line 68
    const-string v11, "murder"

    aput-object v11, v2, v3

    const/16 v3, 0x111

    const-string v11, "mutant"

    aput-object v11, v2, v3

    const/16 v3, 0x112

    const-string v11, "Mutual Devotion"

    aput-object v11, v2, v3

    const/16 v3, 0x113

    const-string v11, "Mutual Purity"

    aput-object v11, v2, v3

    const/16 v3, 0x114

    const-string v11, "Mystery"

    aput-object v11, v2, v3

    const/16 v3, 0x115

    const-string v11, "mystical face-slapping"

    aput-object v11, v2, v3

    const/16 v3, 0x116

    .line 69
    const-string v11, "Mythical Beasts"

    aput-object v11, v2, v3

    const/16 v3, 0x117

    const-string v11, "Mythology"

    aput-object v11, v2, v3

    const/16 v3, 0x118

    const-string v11, "No CP"

    aput-object v11, v2, v3

    const/16 v3, 0x119

    const-string v11, "No Rekindling of Old Flames"

    aput-object v11, v2, v3

    const/16 v3, 0x11a

    const-string v11, "No Schemes"

    aput-object v11, v2, v3

    const/16 v3, 0x11b

    const-string v11, "Non-human"

    aput-object v11, v2, v3

    const/16 v3, 0x11c

    .line 70
    const-string v11, "Obsessive Gong"

    aput-object v11, v2, v3

    const/16 v3, 0x11d

    const-string v11, "Obsessive love"

    aput-object v11, v2, v3

    const/16 v3, 0x11e

    const-string v11, "Office"

    aput-object v11, v2, v3

    const/16 v3, 0x11f

    const-string v11, "officialdom"

    aput-object v11, v2, v3

    const/16 v3, 0x120

    const-string v11, "Older Love Interests"

    aput-object v11, v2, v3

    const/16 v3, 0x121

    const-string v11, "omegaverse"

    aput-object v11, v2, v3

    const/16 v3, 0x122

    .line 71
    const-string v11, "palace fighting"

    aput-object v11, v2, v3

    const/16 v3, 0x123

    const-string v11, "Palace Struggles"

    aput-object v11, v2, v3

    const/16 v3, 0x124

    const-string v11, "Pampering Wife"

    aput-object v11, v2, v3

    const/16 v3, 0x125

    const-string v11, "Past Life"

    aput-object v11, v2, v3

    const/16 v3, 0x126

    const-string v11, "Perfect Match"

    aput-object v11, v2, v3

    const/16 v3, 0x127

    .line 72
    const-string v11, "Period Fiction"

    aput-object v11, v2, v3

    const/16 v3, 0x128

    const-string v11, "Period Novel"

    aput-object v11, v2, v3

    const/16 v3, 0x129

    const-string v11, "planes"

    aput-object v11, v2, v3

    const/16 v3, 0x12a

    const-string v11, "Plot Divergence"

    aput-object v11, v2, v3

    const/16 v3, 0x12b

    const-string v11, "Points Mall"

    aput-object v11, v2, v3

    const/16 v3, 0x12c

    const-string v11, "Poor Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x12d

    .line 73
    const-string v11, "poor to powerful"

    aput-object v11, v2, v3

    const/16 v3, 0x12e

    const-string v11, "Poor to rich"

    aput-object v11, v2, v3

    const/16 v3, 0x12f

    const-string v11, "Popularity"

    aput-object v11, v2, v3

    const/16 v3, 0x130

    const-string v11, "Possessive Love"

    aput-object v11, v2, v3

    const/16 v3, 0x131

    const-string v11, "Possessive Male Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x132

    .line 74
    const-string v11, "Power Couple"

    aput-object v11, v2, v3

    const/16 v3, 0x133

    const-string v11, "Power Fantasy"

    aput-object v11, v2, v3

    const/16 v3, 0x134

    const-string v11, "Powerful Protagonist"

    aput-object v11, v2, v3

    const/16 v3, 0x135

    const-string v11, "pregnancy"

    aput-object v11, v2, v3

    const/16 v3, 0x136

    const-string v11, "Present Life"

    aput-object v11, v2, v3

    const/16 v3, 0x137

    const-string v11, "President ML"

    aput-object v11, v2, v3

    const/16 v3, 0x138

    .line 75
    const-string v11, "princess"

    aput-object v11, v2, v3

    const/16 v3, 0x139

    const-string v11, "Protective Male Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x13a

    const-string v11, "Psychological"

    aput-object v11, v2, v3

    const/16 v3, 0x13b

    const-string v11, "pursuing love"

    aput-object v11, v2, v3

    const/16 v3, 0x13c

    const-string v11, "Quick transmigration"

    aput-object v11, v2, v3

    const/16 v3, 0x13d

    .line 76
    const-string v11, "quick wear"

    aput-object v11, v2, v3

    const/16 v3, 0x13e

    const-string v11, "raising a baby"

    aput-object v11, v2, v3

    const/16 v3, 0x13f

    const-string v11, "Raising Children"

    aput-object v11, v2, v3

    const/16 v3, 0x140

    const-string v11, "Real Daughter"

    aput-object v11, v2, v3

    const/16 v3, 0x141

    const-string v11, "rebellion"

    aput-object v11, v2, v3

    const/16 v3, 0x142

    const-string v11, "Rebirth"

    aput-object v11, v2, v3

    const/16 v3, 0x143

    .line 77
    const-string v11, "Reborn"

    aput-object v11, v2, v3

    const/16 v3, 0x144

    const-string v11, "Redemption"

    aput-object v11, v2, v3

    const/16 v3, 0x145

    const-string v11, "Refreshing Fiction"

    aput-object v11, v2, v3

    const/16 v3, 0x146

    const-string v11, "reincarnation"

    aput-object v11, v2, v3

    const/16 v3, 0x147

    const-string v11, "Remarriage"

    aput-object v11, v2, v3

    const/16 v3, 0x148

    const-string v11, "Reunion"

    aput-object v11, v2, v3

    const/16 v3, 0x149

    const-string v11, "Revenge"

    aput-object v11, v2, v3

    const/16 v3, 0x14a

    .line 78
    const-string v11, "Revenge Drama"

    aput-object v11, v2, v3

    const/16 v3, 0x14b

    const-string v11, "Rich CEO"

    aput-object v11, v2, v3

    const/16 v3, 0x14c

    const-string v11, "Rich Family"

    aput-object v11, v2, v3

    const/16 v3, 0x14d

    const-string v11, "Rich President"

    aput-object v11, v2, v3

    const/16 v3, 0x14e

    const-string v11, "Rivalry"

    aput-object v11, v2, v3

    const/16 v3, 0x14f

    const-string v11, "Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x150

    .line 79
    const-string v11, "Romance of the Republic of China"

    aput-object v11, v2, v3

    const/16 v3, 0x151

    const-string v11, "Romantic Comedy"

    aput-object v11, v2, v3

    const/16 v3, 0x152

    const-string v11, "Royal Family"

    aput-object v11, v2, v3

    const/16 v3, 0x153

    const-string v11, "Royalty"

    aput-object v11, v2, v3

    const/16 v3, 0x154

    const-string v11, "Rural"

    aput-object v11, v2, v3

    const/16 v3, 0x155

    .line 80
    const-string v11, "Rural life"

    aput-object v11, v2, v3

    const/16 v3, 0x156

    const-string v11, "Ruthless Crown Prince"

    aput-object v11, v2, v3

    const/16 v3, 0x157

    const-string v11, "Salted fish"

    aput-object v11, v2, v3

    const/16 v3, 0x158

    const-string v11, "SameSexMarriage"

    aput-object v11, v2, v3

    const/16 v3, 0x159

    const-string v11, "Schemes and Conspiracies"

    aput-object v11, v2, v3

    const/16 v3, 0x15a

    .line 81
    const-string v11, "Scheming Female Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x15b

    const-string v11, "School Life"

    aput-object v11, v2, v3

    const/16 v3, 0x15c

    const-string v11, "Sci-fi"

    aput-object v11, v2, v3

    const/16 v3, 0x15d

    const-string v11, "Scum Abuse"

    aput-object v11, v2, v3

    const/16 v3, 0x15e

    const-string v11, "Scumbag Husband"

    aput-object v11, v2, v3

    const/16 v3, 0x15f

    const-string v11, "Second Chance"

    aput-object v11, v2, v3

    const/16 v3, 0x160

    .line 82
    const-string v11, "Second Marriage"

    aput-object v11, v2, v3

    const/16 v3, 0x161

    const-string v11, "Secret Crush"

    aput-object v11, v2, v3

    const/16 v3, 0x162

    const-string v11, "Secret Identity"

    aput-object v11, v2, v3

    const/16 v3, 0x163

    const-string v11, "Secret Love"

    aput-object v11, v2, v3

    const/16 v3, 0x164

    const-string v11, "sect"

    aput-object v11, v2, v3

    const/16 v3, 0x165

    const-string v11, "Seductive"

    aput-object v11, v2, v3

    const/16 v3, 0x166

    .line 83
    const-string v11, "seinen"

    aput-object v11, v2, v3

    const/16 v3, 0x167

    const-string v11, "Serious Drama"

    aput-object v11, v2, v3

    const/16 v3, 0x168

    const-string v11, "Short Story"

    aput-object v11, v2, v3

    const/16 v3, 0x169

    const-string v11, "Shoujo"

    aput-object v11, v2, v3

    const/16 v3, 0x16a

    const-string v11, "Shoujo Ai"

    aput-object v11, v2, v3

    const/16 v3, 0x16b

    const-string v11, "Shounen"

    aput-object v11, v2, v3

    const/16 v3, 0x16c

    const-string v11, "Shounen Ai"

    aput-object v11, v2, v3

    const/16 v3, 0x16d

    .line 84
    const-string v11, "Showbiz"

    aput-object v11, v2, v3

    const/16 v3, 0x16e

    const-string v11, "Sickly Beauty Shou"

    aput-object v11, v2, v3

    const/16 v3, 0x16f

    const-string v11, "Side Character Rise"

    aput-object v11, v2, v3

    const/16 v3, 0x170

    const-string v11, "Slice"

    aput-object v11, v2, v3

    const/16 v3, 0x171

    const-string v11, "Slice of Life"

    aput-object v11, v2, v3

    const/16 v3, 0x172

    const-string v11, "Slight Magical Ability"

    aput-object v11, v2, v3

    const/16 v3, 0x173

    .line 85
    const-string v11, "Slow Burn"

    aput-object v11, v2, v3

    const/16 v3, 0x174

    const-string v11, "slow romance"

    aput-object v11, v2, v3

    const/16 v3, 0x175

    const-string v11, "Slow-burn Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x176

    const-string v11, "smart couple"

    aput-object v11, v2, v3

    const/16 v3, 0x177

    const-string v11, "Smut"

    aput-object v11, v2, v3

    const/16 v3, 0x178

    const-string v11, "Space"

    aput-object v11, v2, v3

    const/16 v3, 0x179

    const-string v11, "Space Ability"

    aput-object v11, v2, v3

    const/16 v3, 0x17a

    .line 86
    const-string v11, "Space Spirit"

    aput-object v11, v2, v3

    const/16 v3, 0x17b

    const-string v11, "Special Love"

    aput-object v11, v2, v3

    const/16 v3, 0x17c

    const-string v11, "Spirit Demons"

    aput-object v11, v2, v3

    const/16 v3, 0x17d

    const-string v11, "spoil"

    aput-object v11, v2, v3

    const/16 v3, 0x17e

    const-string v11, "Spoiled"

    aput-object v11, v2, v3

    const/16 v3, 0x17f

    const-string v11, "Spoiling Wife"

    aput-object v11, v2, v3

    const/16 v3, 0x180

    const-string v11, "spy"

    aput-object v11, v2, v3

    const/16 v3, 0x181

    .line 87
    const-string v11, "Starry Sky"

    aput-object v11, v2, v3

    const/16 v3, 0x182

    const-string v11, "Stepmother"

    aput-object v11, v2, v3

    const/16 v3, 0x183

    const-string v11, "stockpiling"

    aput-object v11, v2, v3

    const/16 v3, 0x184

    const-string v11, "stolen"

    aput-object v11, v2, v3

    const/16 v3, 0x185

    const-string v11, "Streaming"

    aput-object v11, v2, v3

    const/16 v3, 0x186

    const-string v11, "strong"

    aput-object v11, v2, v3

    const/16 v3, 0x187

    const-string v11, "Strong Female Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x188

    .line 88
    const-string v11, "Strong Love Interest"

    aput-object v11, v2, v3

    const/16 v3, 0x189

    const-string v11, "strong pampering"

    aput-object v11, v2, v3

    const/16 v3, 0x18a

    const-string v11, "Student Life"

    aput-object v11, v2, v3

    const/16 v3, 0x18b

    const-string v11, "Studying"

    aput-object v11, v2, v3

    const/16 v3, 0x18c

    const-string v11, "Supernatural"

    aput-object v11, v2, v3

    const/16 v3, 0x18d

    .line 89
    const-string v11, "supporting characters"

    aput-object v11, v2, v3

    const/16 v3, 0x18e

    const-string v11, "Supporting Female Character"

    aput-object v11, v2, v3

    const/16 v3, 0x18f

    const-string v11, "Survival"

    aput-object v11, v2, v3

    const/16 v3, 0x190

    const-string v11, "Suspense"

    aput-object v11, v2, v3

    const/16 v3, 0x191

    const-string v11, "Swapped Baby"

    aput-object v11, v2, v3

    const/16 v3, 0x192

    .line 90
    const-string v11, "Sweet"

    aput-object v11, v2, v3

    const/16 v3, 0x193

    const-string v11, "Sweet Doting"

    aput-object v11, v2, v3

    const/16 v3, 0x194

    const-string v11, "Sweet Love"

    aput-object v11, v2, v3

    const/16 v3, 0x195

    const-string v11, "Sweet Pampering"

    aput-object v11, v2, v3

    const/16 v3, 0x196

    const-string v11, "sweet pet"

    aput-object v11, v2, v3

    const/16 v3, 0x197

    const-string v11, "Sweet Revenge"

    aput-object v11, v2, v3

    const/16 v3, 0x198

    .line 91
    const-string v11, "Sweet Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x199

    const-string v11, "Sweet Story"

    aput-object v11, v2, v3

    const/16 v3, 0x19a

    const-string v11, "SweetNovel"

    aput-object v11, v2, v3

    const/16 v3, 0x19b

    const-string v11, "system"

    aput-object v11, v2, v3

    const/16 v3, 0x19c

    const-string v11, "System Fantasy"

    aput-object v11, v2, v3

    const/16 v3, 0x19d

    const-string v11, "System Transmigration"

    aput-object v11, v2, v3

    const/16 v3, 0x19e

    .line 92
    const-string v11, "Taciturn Rugged Man"

    aput-object v11, v2, v3

    const/16 v3, 0x19f

    const-string v11, "Thriller"

    aput-object v11, v2, v3

    const/16 v3, 0x1a0

    const-string v11, "Time Travel"

    aput-object v11, v2, v3

    const/16 v3, 0x1a1

    const-string v11, "Top-Notch Relatives"

    aput-object v11, v2, v3

    const/16 v3, 0x1a2

    const-string v11, "Tragedy"

    aput-object v11, v2, v3

    const/16 v3, 0x1a3

    const-string v11, "Transformation"

    aput-object v11, v2, v3

    const/16 v3, 0x1a4

    .line 93
    const-string v11, "Transmigration"

    aput-object v11, v2, v3

    const/16 v3, 0x1a5

    const-string v11, "transmigration into a novel"

    aput-object v11, v2, v3

    const/16 v3, 0x1a6

    const-string v11, "Transmigration into Books"

    aput-object v11, v2, v3

    const/16 v3, 0x1a7

    const-string v11, "Transmigration to the 1970s"

    aput-object v11, v2, v3

    const/16 v3, 0x1a8

    .line 94
    const-string v11, "Traveling through space"

    aput-object v11, v2, v3

    const/16 v3, 0x1a9

    const-string v11, "Traveling through time"

    aput-object v11, v2, v3

    const/16 v3, 0x1aa

    const-string v11, "Treasure Appraisal"

    aput-object v11, v2, v3

    const/16 v3, 0x1ab

    const-string v11, "Underdog Triumph"

    aput-object v11, v2, v3

    const/16 v3, 0x1ac

    .line 95
    const-string v11, "Uniform Romance"

    aput-object v11, v2, v3

    const/16 v3, 0x1ad

    const-string v11, "Unlimited Flow"

    aput-object v11, v2, v3

    const/16 v3, 0x1ae

    const-string v11, "Unrequited Love"

    aput-object v11, v2, v3

    const/16 v3, 0x1af

    const-string v11, "Urban"

    aput-object v11, v2, v3

    const/16 v3, 0x1b0

    const-string v11, "urban life"

    aput-object v11, v2, v3

    const/16 v3, 0x1b1

    const-string v11, "urban realism"

    aput-object v11, v2, v3

    const/16 v3, 0x1b2

    .line 96
    const-string v11, "Urban romance"

    aput-object v11, v2, v3

    const/16 v3, 0x1b3

    const-string v11, "Vampires"

    aput-object v11, v2, v3

    const/16 v3, 0x1b4

    const-string v11, "Village Life"

    aput-object v11, v2, v3

    const/16 v3, 0x1b5

    const-string v11, "Villain"

    aput-object v11, v2, v3

    const/16 v3, 0x1b6

    const-string v11, "war"

    aput-object v11, v2, v3

    const/16 v3, 0x1b7

    const-string v11, "Weak to Strong"

    aput-object v11, v2, v3

    const/16 v3, 0x1b8

    const-string v11, "wealthy characters"

    aput-object v11, v2, v3

    const/16 v3, 0x1b9

    .line 97
    const-string v11, "Wealthy Families"

    aput-object v11, v2, v3

    const/16 v3, 0x1ba

    const-string v11, "Wealthy Family"

    aput-object v11, v2, v3

    const/16 v3, 0x1bb

    const-string v11, "Wealthy Male Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x1bc

    const-string v11, "Wealthy/Powerful Male Lead"

    aput-object v11, v2, v3

    const/16 v3, 0x1bd

    .line 98
    const-string v11, "White Moonlight"

    aput-object v11, v2, v3

    const/16 v3, 0x1be

    const-string v11, "Wife-Chasing Crematorium"

    aput-object v11, v2, v3

    const/16 v3, 0x1bf

    const-string v11, "Wish Fulfillment Novel"

    aput-object v11, v2, v3

    const/16 v3, 0x1c0

    const-string v11, "Workplace"

    aput-object v11, v2, v3

    const/16 v3, 0x1c1

    const-string v11, "Wuxia"

    aput-object v11, v2, v3

    const/16 v3, 0x1c2

    .line 99
    const-string v11, "Xianxia"

    aput-object v11, v2, v3

    const/16 v3, 0x1c3

    const-string v11, "Xuanhuan"

    aput-object v11, v2, v3

    const/16 v3, 0x1c4

    const-string v11, "yandere"

    aput-object v11, v2, v3

    const/16 v3, 0x1c5

    const-string v11, "Yandere Character"

    aput-object v11, v2, v3

    const/16 v3, 0x1c6

    const-string v11, "Yandere Male Leads"

    aput-object v11, v2, v3

    const/16 v3, 0x1c7

    const-string v11, "Yaoi"

    aput-object v11, v2, v3

    const/16 v3, 0x1c8

    .line 100
    const-string v11, "Younger Love Interest"

    aput-object v11, v2, v3

    const/16 v3, 0x1c9

    const-string v11, "Youth"

    aput-object v11, v2, v3

    const/16 v3, 0x1ca

    const-string v11, "Yuri"

    aput-object v11, v2, v3

    const/16 v3, 0x1cb

    const-string v11, "Zombie"

    aput-object v11, v2, v3

    .line 19
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->tagList:Ljava/util/List;

    .line 103
    const-string v3, "All"

    const-string v11, ""

    invoke-static {v3, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/util/Collection;

    check-cast v2, Ljava/lang/Iterable;

    .line 316
    new-instance v13, Ljava/util/ArrayList;

    invoke-static {v2, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v13, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v13, Ljava/util/Collection;

    .line 317
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b08
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 318
    check-cast v10, Ljava/lang/String;

    const/16 v18, 0x4

    const/16 v19, 0x0

    .line 103
    const-string v15, " "

    const-string v16, "+"

    const/16 v17, 0x0

    move-object v14, v10

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v10, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 318
    invoke-interface {v13, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b08

    .line 319
    :cond_b2b
    check-cast v13, Ljava/util/List;

    .line 316
    check-cast v13, Ljava/lang/Iterable;

    .line 103
    invoke-static {v12, v13}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->tags:Ljava/util/List;

    .line 106
    new-array v2, v9, [Lkotlin/Pair;

    invoke-static {v3, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 107
    const-string v3, "Completed"

    invoke-static {v3, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v1

    .line 108
    const-string v1, "Draft"

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v5

    .line 109
    const-string v1, "Dropped"

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v6

    .line 110
    const-string v1, "Hiatus"

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v7

    .line 111
    const-string v1, "Ongoing"

    invoke-static {v1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v2, v8

    .line 105
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mainCategories:Ljava/util/List;

    return-void
.end method

.method private final unescapeHtmlText(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 115
    invoke-static {p1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p1

    invoke-virtual {p1}, Lorg/jsoup/nodes/Document;->text()Ljava/lang/String;

    move-result-object p1

    const-string v0, "text(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 13
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 14
    iget v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->iconId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getMainCategories()Ljava/util/List;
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

    .line 105
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->name:Ljava/lang/String;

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

    .line 103
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->tags:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 43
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 161
    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/4 v15, 0x3

    const/4 v14, 0x2

    const/4 v12, 0x1

    if-eqz v3, :cond_92

    if-eq v3, v12, :cond_7f

    if-eq v3, v14, :cond_3d

    if-ne v3, v15, :cond_35

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3b8

    :cond_35
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->I$1:I

    iget v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->I$0:I

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$9:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$8:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$7:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$6:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    iget-object v10, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/ReleaseStatus;

    iget-object v13, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    iget-object v15, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v15, Ljava/lang/String;

    iget-object v12, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v17, v9

    move-object/from16 v16, v10

    move-object/from16 v18, v11

    const/4 v0, 0x2

    const/16 v20, 0x1

    move-object v11, v2

    move-object v2, v7

    move-object v7, v15

    move-object v15, v8

    move-object v8, v6

    move-object v6, v14

    move-object v14, v13

    move-object v13, v12

    goto/16 :goto_2e0

    :cond_7f
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/16 v20, 0x1

    move-object/from16 v38, v3

    move-object v3, v1

    move-object/from16 v1, v38

    goto :goto_cc

    :cond_92
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 162
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$1:Ljava/lang/Object;

    const/4 v12, 0x1

    iput v12, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v13, 0x0

    move/from16 v20, v12

    const/4 v15, 0x0

    move-wide v12, v13

    const/4 v14, 0x0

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

    move-object/from16 v4, v21

    if-ne v3, v4, :cond_cb

    return-object v4

    :cond_cb
    move-object v5, v0

    :goto_cc
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 164
    const-string v6, "div:has(>#likebox) p.text-lg"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v6

    if-eqz v6, :cond_ec

    invoke-virtual {v6}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_ec

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_ee

    :cond_ec
    const-string v6, "Untitled"

    .line 165
    :cond_ee
    const-string v7, "div:has(>#likebox) > img"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_fd

    const-string v8, "src"

    invoke-virtual {v7, v8}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_fe

    :cond_fd
    const/4 v13, 0x0

    .line 167
    :goto_fe
    const-string v7, "div:has(>#likebox) > div > a.mx-auto > p"

    invoke-virtual {v3, v7}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v7

    if-eqz v7, :cond_117

    invoke-virtual {v7}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_117

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_118

    :cond_117
    const/4 v7, 0x0

    :goto_118
    if-eqz v7, :cond_151

    .line 168
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_3d0

    goto :goto_151

    :sswitch_122
    const-string v8, "Completed"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_12b

    goto :goto_151

    .line 170
    :cond_12b
    sget-object v7, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_152

    .line 168
    :sswitch_12e
    const-string v8, "Ongoing"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_151

    .line 169
    sget-object v7, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_152

    .line 168
    :sswitch_139
    const-string v8, "Dropped"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_142

    goto :goto_151

    .line 172
    :cond_142
    sget-object v7, Lcom/lagradost/quicknovel/ReleaseStatus;->Dropped:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_152

    .line 168
    :sswitch_145
    const-string v8, "Hiatus"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14e

    goto :goto_151

    .line 171
    :cond_14e
    sget-object v7, Lcom/lagradost/quicknovel/ReleaseStatus;->Paused:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_152

    :cond_151
    :goto_151
    const/4 v7, 0x0

    .line 176
    :goto_152
    const-string v8, "p:contains(Author:)"

    invoke-virtual {v3, v8}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v8

    const-string v9, ""

    if-eqz v8, :cond_17e

    invoke-virtual {v8}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_17e

    const/16 v18, 0x4

    const/16 v19, 0x0

    const-string v15, "Author:"

    const-string v16, ""

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_17e

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_17f

    :cond_17e
    move-object v8, v9

    .line 177
    :cond_17f
    const-string v10, "p:contains(Translator:) a"

    invoke-virtual {v3, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_199

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_199

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_19a

    :cond_199
    move-object v10, v9

    .line 178
    :cond_19a
    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_1c0

    .line 179
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " (Translated by: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ")"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 184
    :cond_1c0
    const-string v10, "div:has(>#likebox) > div > div.flex > span > a"

    invoke-virtual {v3, v10}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v10

    const-string v11, "select(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Ljava/lang/Iterable;

    .line 350
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v10, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .line 351
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1de
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_20f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 352
    check-cast v12, Lorg/jsoup/nodes/Element;

    .line 185
    invoke-virtual {v12}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v12

    const-string v14, "text(...)"

    invoke-static {v12, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    const/16 v18, 0x4

    const/16 v19, 0x0

    const-string v15, ","

    const-string v16, "_"

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 352
    invoke-interface {v11, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1de

    .line 353
    :cond_20f
    check-cast v11, Ljava/util/List;

    .line 188
    const-string v10, "div[x-show=activeTab===\'Synopsis\']"

    invoke-virtual {v3, v10}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_22a

    invoke-virtual {v10}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_22a

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_22b

    :cond_22a
    const/4 v10, 0x0

    .line 189
    :goto_22b
    const-string v12, "ul#chapterList"

    invoke-virtual {v3, v12}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_23a

    const-string v12, "data-cat"

    invoke-virtual {v3, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_23b

    :cond_23a
    const/4 v3, 0x0

    :goto_23b
    if-nez v3, :cond_23e

    goto :goto_23f

    :cond_23e
    move-object v9, v3

    .line 191
    :goto_23f
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    const/16 v12, 0x1388

    move-object v15, v1

    move-object v14, v6

    move/from16 v1, v20

    move-object v6, v3

    move v3, v12

    move-object v12, v5

    move-object/from16 v38, v11

    move-object v11, v7

    move-object v7, v9

    move-object/from16 v9, v38

    move-object/from16 v39, v10

    move-object v10, v8

    move-object/from16 v8, v39

    .line 196
    :goto_25a
    invoke-virtual {v12}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "/wp-json/fiction/v1/chapters?category="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "&order=asc&page="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "&per_page="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 197
    sget-object v0, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v21

    iput-object v12, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v14, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v13, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v11, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v10, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v9, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$9:Ljava/lang/Object;

    iput v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->I$0:I

    iput v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->I$1:I

    const/4 v0, 0x2

    iput v0, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const-wide/16 v30, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v36, 0xffe

    const/16 v37, 0x0

    move-object/from16 v35, v2

    invoke-static/range {v21 .. v37}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_2cd

    return-object v4

    :cond_2cd
    move-object/from16 v17, v9

    move-object/from16 v16, v10

    move-object/from16 v18, v11

    move-object v11, v2

    move-object v2, v7

    move-object v7, v15

    move-object v15, v8

    move-object v8, v6

    move-object v6, v14

    move-object v14, v13

    move-object v13, v12

    move-object/from16 v38, v5

    move v5, v1

    move-object/from16 v1, v38

    :goto_2e0
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 198
    iget-object v9, v13, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v10, "mapper"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 355
    new-instance v10, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$$inlined$readValue$1;

    invoke-direct {v10}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$$inlined$readValue$1;-><init>()V

    check-cast v10, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 354
    invoke-virtual {v9, v1, v10}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 198
    check-cast v1, Ljava/util/List;

    .line 200
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2fe
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_374

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    .line 201
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->getTitle()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_311

    goto :goto_2fe

    .line 202
    :cond_311
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->getPermalink()Ljava/lang/String;

    move-result-object v23

    if-nez v23, :cond_318

    goto :goto_2fe

    :cond_318
    move-object/from16 p1, v2

    const/4 v2, 0x0

    move/from16 p2, v3

    const/4 v3, 0x0

    .line 204
    invoke-static {v12, v6, v2, v0, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33b

    .line 205
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v12, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v12, "substring(...)"

    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    .line 208
    :cond_33b
    invoke-virtual {v10}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->getLocked()Ljava/lang/Boolean;

    move-result-object v2

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_358

    .line 209
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v10, "\ud83d\udd12 "

    invoke-direct {v2, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 213
    :cond_358
    move-object/from16 v21, v13

    check-cast v21, Lcom/lagradost/quicknovel/MainAPI;

    .line 214
    invoke-direct {v13, v12}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->unescapeHtmlText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const/16 v26, 0xc

    const/16 v27, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 213
    invoke-static/range {v21 .. v27}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v2

    .line 212
    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p1

    move/from16 v3, p2

    goto :goto_2fe

    :cond_374
    move-object/from16 p1, v2

    move/from16 p2, v3

    const/4 v3, 0x0

    .line 220
    invoke-interface {v1}, Ljava/util/List;->size()I

    add-int/lit8 v2, v5, 0x1

    .line 222
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_3b9

    .line 224
    move-object v5, v13

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;

    const/16 v19, 0x0

    move-object v12, v0

    invoke-direct/range {v12 .. v19}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/functions/Function2;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$5:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$6:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$7:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$8:Ljava/lang/Object;

    iput-object v3, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->L$9:Ljava/lang/Object;

    const/4 v1, 0x3

    iput v1, v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/4 v9, 0x0

    const/16 v12, 0x8

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_3b8

    return-object v4

    :cond_3b8
    :goto_3b8
    return-object v1

    :cond_3b9
    move-object/from16 v0, p0

    move/from16 v3, p2

    move v1, v2

    move-object v2, v11

    move-object v12, v13

    move-object v13, v14

    move-object/from16 v10, v16

    move-object/from16 v9, v17

    move-object/from16 v11, v18

    move-object v14, v6

    move-object v6, v8

    move-object v8, v15

    move-object v15, v7

    move-object/from16 v7, p1

    goto/16 :goto_25a

    nop

    :sswitch_data_3d0
    .sparse-switch
        -0x7f2d954e -> :sswitch_145
        -0x29ff0060 -> :sswitch_139
        0x14a0df5b -> :sswitch_12e
        0x23d3162b -> :sswitch_122
    .end sparse-switch
.end method

.method public loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 44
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

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 233
    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/4 v15, 0x3

    const/4 v14, 0x2

    const/4 v12, 0x1

    const/16 v20, 0x0

    if-eqz v3, :cond_78

    if-eq v3, v12, :cond_64

    if-eq v3, v14, :cond_55

    if-ne v3, v15, :cond_4d

    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->I$1:I

    iget v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->I$0:I

    iget-object v6, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    :try_start_42
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_22d

    move/from16 v21, v12

    move-object/from16 v9, v20

    move v12, v5

    move v5, v15

    goto/16 :goto_1db

    :cond_4d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_55
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    :try_start_5d
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_60} :catch_22d

    move/from16 v21, v12

    goto/16 :goto_141

    :cond_64
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v15, v5

    move/from16 v21, v12

    move-object/from16 v40, v3

    move-object v3, v1

    move-object/from16 v1, v40

    goto :goto_b4

    :cond_78
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 234
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v16, 0x0

    move/from16 v21, v12

    move-wide/from16 v12, v16

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v23, v4

    move-object/from16 v4, p1

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v23

    if-ne v3, v4, :cond_b3

    return-object v4

    :cond_b3
    move-object v15, v0

    :goto_b4
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 235
    const-string v5, "div.contenta"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v5

    if-nez v5, :cond_c3

    return-object v20

    .line 237
    :cond_c3
    const-string v6, "script, .ai-viewports, .ai-viewport-1, .ai-viewport-2, .ai-viewport-3"

    invoke-virtual {v5, v6}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v6

    invoke-virtual {v6}, Lorg/jsoup/select/Elements;->remove()Lorg/jsoup/select/Elements;

    .line 239
    const-string v6, "div.mycred-sell-this-wrapper"

    invoke-virtual {v3, v6}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    const-string v6, "select(...)"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_263

    .line 243
    :try_start_e1
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->nextElementSibling()Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_f8

    .line 244
    const-string v5, "a:not([rel])"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_f8

    const-string v5, "href"

    invoke-virtual {v3, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v3

    goto :goto_fa

    :cond_f8
    move-object/from16 v17, v20

    .line 245
    :goto_fa
    move-object/from16 v3, v17

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_22d

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_108

    goto/16 :goto_22d

    .line 246
    :cond_108
    sget-object v3, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v3}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v15, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v22, v15

    move/from16 v15, v16

    const/16 v16, 0x0

    const/16 v18, 0xffe

    const/16 v19, 0x0

    move-object/from16 v24, v4

    move-object/from16 v4, v17

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v24

    if-ne v3, v4, :cond_13a

    return-object v4

    :cond_13a
    move-object/from16 v5, v22

    move-object/from16 v40, v3

    move-object v3, v1

    move-object/from16 v1, v40

    :goto_141
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getDocument()Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 247
    const-string v6, "ul#chapterList"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_156

    const-string v6, "data-cat"

    invoke-virtual {v1, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_158

    :cond_156
    move-object/from16 v1, v20

    .line 249
    :goto_158
    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_22d

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-nez v6, :cond_165

    goto/16 :goto_22d

    :cond_165
    const/16 v6, 0x1388

    move-object v7, v3

    move-object v8, v5

    move v3, v6

    move/from16 v12, v21

    move-object v6, v1

    move-object/from16 v1, v20

    .line 255
    :goto_16f
    invoke-virtual {v8}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "/wp-json/fiction/v1/chapters?category="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "&order=asc&page="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "&per_page="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 256
    sget-object v5, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v23

    iput-object v8, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput-object v7, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$1:Ljava/lang/Object;

    iput-object v6, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->L$2:Ljava/lang/Object;

    iput v12, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->I$0:I

    iput v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->I$1:I

    const/4 v5, 0x3

    iput v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v38, 0xffe

    const/16 v39, 0x0

    move-object/from16 v37, v2

    invoke-static/range {v23 .. v39}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v9
    :try_end_1d1
    .catch Ljava/lang/Exception; {:try_start_e1 .. :try_end_1d1} :catch_22d

    if-ne v9, v4, :cond_1d4

    return-object v4

    :cond_1d4
    move-object/from16 v40, v20

    move-object/from16 v20, v1

    move-object v1, v9

    move-object/from16 v9, v40

    :goto_1db
    :try_start_1db
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 257
    iget-object v10, v8, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v11, "mapper"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 357
    new-instance v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$$inlined$readValue$1;

    invoke-direct {v11}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$$inlined$readValue$1;-><init>()V

    check-cast v11, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 356
    invoke-virtual {v10, v1, v11}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    .line 257
    check-cast v1, Ljava/util/List;

    .line 259
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_1f9
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_212

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;

    .line 260
    invoke-virtual {v11}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->getPermalink()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1f9

    move-object/from16 v20, v11

    goto :goto_21e

    :cond_212
    add-int/lit8 v12, v12, 0x1

    .line 266
    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_225

    :goto_21e
    if-eqz v20, :cond_22f

    .line 269
    invoke-virtual/range {v20 .. v20}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;->getPrice()Ljava/lang/Integer;

    move-result-object v20
    :try_end_224
    .catch Ljava/lang/Exception; {:try_start_1db .. :try_end_224} :catch_22b

    goto :goto_22d

    :cond_225
    move-object/from16 v1, v20

    move-object/from16 v20, v9

    goto/16 :goto_16f

    :catch_22b
    move-object/from16 v20, v9

    :catch_22d
    :cond_22d
    :goto_22d
    move-object/from16 v9, v20

    :cond_22f
    if-eqz v9, :cond_247

    .line 278
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "This chapter costs "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " coins."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_249

    .line 280
    :cond_247
    const-string v1, "To see the exact price, check the novel\'s landing page in WebView."

    .line 290
    :goto_249
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n                <h3>This chapter is locked.</h3>\n                <p>\n                  Viewing this chapter before it is publicly unlocked (if ever) requires payment.\n                  If you have an account, use WebView to login and unlock the chapter.\n                </p>\n                <p>\n                  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n                </p>\n                <p>\n                  If you\'re certain that you are logged in and have unlocked the chapter, and are\n                  receiving this message in error, feel free to post a bug report.\n                </p>\n            "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-static {v1}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 299
    :cond_263
    invoke-virtual {v5}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 29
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

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 118
    iget v6, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    const/4 v8, 0x1

    if-eqz v6, :cond_45

    if-ne v6, v8, :cond_3d

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_137

    :cond_3d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_45
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 124
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "loadMainPage raw params: page="

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", mainCategory="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", orderBy="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v6, p3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", tag="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ShanghaiFantasy"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    const-string v7, "none"

    const-string v9, "null"

    const-string v10, "all"

    const-string v11, ""

    if-eqz v4, :cond_a2

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_90

    goto :goto_a2

    :cond_90
    invoke-static {v3, v10, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_a2

    invoke-static {v3, v9, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_a2

    invoke-static {v3, v7, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a3

    :cond_a2
    :goto_a2
    move-object v3, v11

    .line 126
    :cond_a3
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_c3

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_af

    goto :goto_c3

    :cond_af
    invoke-static {v2, v10, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_c3

    invoke-static {v2, v9, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_c3

    invoke-static {v2, v7, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_c2

    goto :goto_c3

    :cond_c2
    move-object v11, v2

    .line 131
    :cond_c3
    :goto_c3
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/wp-json/fiction/v1/novels/?novelstatus="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "&term="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&orderby=&order=&query="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    .line 132
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadMainPage URL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    sget-object v2, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v2}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v8, v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v2, 0x0

    move-object v4, v15

    move-wide v15, v2

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0xffe

    const/16 v22, 0x0

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_135

    return-object v4

    :cond_135
    move-object v4, v2

    move-object v2, v0

    :goto_137
    check-cast v4, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v4}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 134
    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v5, "mapper"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    new-instance v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1;-><init>()V

    check-cast v5, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 320
    invoke-virtual {v4, v3, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 322
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 331
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_15c
    :goto_15c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_197

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 330
    check-cast v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    .line 135
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getTitle()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-nez v6, :cond_170

    goto :goto_191

    .line 136
    :cond_170
    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getPermalink()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_177

    goto :goto_191

    .line 137
    :cond_177
    move-object v9, v2

    check-cast v9, Lcom/lagradost/quicknovel/MainAPI;

    invoke-direct {v2, v6}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->unescapeHtmlText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v8}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v6, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;

    invoke-direct {v6, v5, v2}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;)V

    move-object v13, v6

    check-cast v13, Lkotlin/jvm/functions/Function1;

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v7

    :goto_191
    if-eqz v7, :cond_15c

    .line 330
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_15c

    .line 334
    :cond_197
    check-cast v4, Ljava/util/List;

    .line 144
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

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 147
    iget v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    const/4 v5, 0x1

    if-eqz v3, :cond_3a

    if-ne v3, v5, :cond_32

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_8a

    :cond_32
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3a
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 148
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/wp-json/fiction/v1/novels/?novelstatus=&term=&page=1&orderby=&order=&query="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 149
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v3

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->L$0:Ljava/lang/Object;

    iput v5, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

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

    if-ne v1, v2, :cond_89

    return-object v2

    :cond_89
    move-object v2, v0

    :goto_8a
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    .line 150
    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    const-string v4, "mapper"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    new-instance v4, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 335
    invoke-virtual {v3, v1, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 337
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 346
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_af
    :goto_af
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ea

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 345
    check-cast v4, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    .line 151
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getTitle()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    if-nez v5, :cond_c3

    goto :goto_e4

    .line 152
    :cond_c3
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getPermalink()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_ca

    goto :goto_e4

    .line 153
    :cond_ca
    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/MainAPI;

    invoke-direct {v2, v5}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->unescapeHtmlText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v7}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v5, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;

    invoke-direct {v5, v4, v2}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;)V

    move-object v12, v5

    check-cast v12, Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v6

    :goto_e4
    if-eqz v6, :cond_af

    .line 345
    invoke-interface {v3, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_af

    .line 349
    :cond_ea
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider"
    f = "ShanghaiFantasyProvider.kt"
    i = {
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
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0xa2,
        0xc5,
        0xe0
    }
    m = "load"
    n = {
        "this",
        "url",
        "this",
        "url",
        "name",
        "cover",
        "status",
        "author",
        "genresList",
        "synopsis",
        "category",
        "chaptersList",
        "pageNo",
        "maxPageChapters"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "I$0",
        "I$1"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$2)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ShanghaiFantasyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$2"
    f = "ShanghaiFantasyProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $author:Ljava/lang/String;

.field final synthetic $cover:Ljava/lang/String;

.field final synthetic $genresList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $status:Lcom/lagradost/quicknovel/ReleaseStatus;

.field final synthetic $synopsis:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/lagradost/quicknovel/ReleaseStatus;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$cover:Ljava/lang/String;

    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$synopsis:Ljava/lang/String;

    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$author:Ljava/lang/String;

    iput-object p5, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$genresList:Ljava/util/List;

    iput-object p6, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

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

    new-instance v8, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$cover:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$synopsis:Ljava/lang/String;

    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$author:Ljava/lang/String;

    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$genresList:Ljava/util/List;

    iget-object v6, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;-><init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/lagradost/quicknovel/ReleaseStatus;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 224
    iget v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->label:I

    if-nez v0, :cond_32

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 225
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    check-cast v0, Lcom/lagradost/quicknovel/MainAPI;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$cover:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 226
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$synopsis:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 227
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$author:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$genresList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setTags(Ljava/util/List;)V

    .line 229
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$2;->$status:Lcom/lagradost/quicknovel/ReleaseStatus;

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 230
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 224
    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.C01791 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider"
    f = "ShanghaiFantasyProvider.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0xea,
        0xf6,
        0x100
    }
    m = "loadHtml"
    n = {
        "this",
        "url",
        "this",
        "url",
        "this",
        "url",
        "workCategory",
        "pageNo",
        "maxPageChapters"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "I$1"
    }
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.C01801 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider"
    f = "ShanghaiFantasyProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x85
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider.C01811 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "ShanghaiFantasyProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.ShanghaiFantasyProvider"
    f = "ShanghaiFantasyProvider.kt"
    i = {
        0x0
    }
    l = {
        0x95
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$$inlined$readValue$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$load$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$load$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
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
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadHtml$$inlined$readValue$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadHtml$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadHtml$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyChapter;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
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
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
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
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$novels$1$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$loadMainPage$novels$1$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ShanghaiFantasyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;->$item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 137
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;->$item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getNovelImage()Ljava/lang/Object;

    move-result-object v0

    .line 139
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$loadMainPage$novels$1$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 138
    :goto_1b
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$$inlined$readValue$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/fasterxml/jackson/core/type/TypeReference<",
        "Ljava/util/List<",
        "+",
        "Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExtensions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1\n*L\n1#1,132:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00028\u00000\u0001\u00a8\u0006\u0002\u00b8\u0006\u0003"
    }
    d2 = {
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$jacksonTypeRef$1",
        "Lcom/fasterxml/jackson/core/type/TypeReference;",
        "jackson-module-kotlin",
        "com/fasterxml/jackson/module/kotlin/ExtensionsKt$readValue$$inlined$jacksonTypeRef$4"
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
.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/type/TypeReference;-><init>()V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$2$1 (com.lagradost.quicknovel.providers.ShanghaiFantasyProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ShanghaiFantasyProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;)V
    .registers 3

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 153
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 4

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;->$item:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyNovel;->getNovelImage()Ljava/lang/Object;

    move-result-object v0

    .line 155
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider$search$2$1;->this$0:Lcom/lagradost/quicknovel/providers/ShanghaiFantasyProvider;

    check-cast v1, Lcom/lagradost/quicknovel/MainAPI;

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrlNull(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 154
    :goto_1b
    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
