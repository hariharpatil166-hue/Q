###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider (com.lagradost.quicknovel.providers.TomatoMTLProvider)
.class public final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.super Lcom/lagradost/quicknovel/MainAPI;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;,
        Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;,
        Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;,
        Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;,
        Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTomatoMTLProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TomatoMTLProvider.kt\ncom/lagradost/quicknovel/providers/TomatoMTLProvider\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Extensions.kt\ncom/fasterxml/jackson/module/kotlin/ExtensionsKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1226:1\n1549#2:1227\n1620#2,3:1228\n1549#2:1231\n1620#2,3:1232\n1855#2:1235\n1856#2:1237\n766#2:1238\n857#2,2:1239\n1747#2,3:1241\n1855#2,2:1244\n1855#2,2:1246\n1855#2,2:1248\n766#2:1250\n857#2,2:1251\n1855#2,2:1253\n1855#2,2:1255\n1855#2,2:1257\n1549#2:1259\n1620#2,3:1260\n766#2:1263\n857#2,2:1264\n1855#2,2:1266\n766#2:1268\n857#2,2:1269\n1549#2:1271\n1620#2,3:1272\n766#2:1275\n857#2,2:1276\n1855#2,2:1278\n1549#2:1280\n1620#2,3:1281\n766#2:1284\n857#2,2:1285\n1855#2,2:1287\n1855#2,2:1289\n1549#2:1291\n1620#2,3:1292\n766#2:1295\n857#2,2:1296\n1747#2,3:1300\n1855#2,2:1307\n1855#2,2:1309\n1559#2:1311\n1590#2,4:1312\n1855#2,2:1316\n1559#2:1318\n1590#2,4:1319\n1855#2,2:1323\n1559#2:1325\n1590#2,4:1326\n1549#2:1330\n1620#2,3:1331\n1549#2:1334\n1620#2,3:1335\n1864#2,3:1338\n1747#2,3:1341\n1864#2,3:1344\n1855#2,2:1347\n1864#2,3:1349\n1747#2,3:1352\n1864#2,3:1355\n1855#2,2:1358\n1549#2:1360\n1620#2,3:1361\n766#2:1364\n857#2,2:1365\n1#3:1236\n50#4:1298\n43#4:1299\n50#4:1303\n43#4:1304\n215#5,2:1305\n*S KotlinDebug\n*F\n+ 1 TomatoMTLProvider.kt\ncom/lagradost/quicknovel/providers/TomatoMTLProvider\n*L\n43#1:1227\n43#1:1228,3\n95#1:1231\n95#1:1232,3\n125#1:1235\n125#1:1237\n132#1:1238\n132#1:1239,2\n155#1:1241,3\n163#1:1244,2\n192#1:1246,2\n212#1:1248,2\n216#1:1250\n216#1:1251,2\n225#1:1253,2\n254#1:1255,2\n274#1:1257,2\n300#1:1259\n300#1:1260,3\n301#1:1263\n301#1:1264,2\n315#1:1266,2\n319#1:1268\n319#1:1269,2\n361#1:1271\n361#1:1272,3\n362#1:1275\n362#1:1276,2\n375#1:1278,2\n415#1:1280\n415#1:1281,3\n416#1:1284\n416#1:1285,2\n430#1:1287,2\n456#1:1289,2\n462#1:1291\n462#1:1292,3\n463#1:1295\n463#1:1296,2\n503#1:1300,3\n563#1:1307,2\n593#1:1309,2\n622#1:1311\n622#1:1312,4\n646#1:1316,2\n660#1:1318\n660#1:1319,4\n686#1:1323,2\n713#1:1325\n713#1:1326,4\n741#1:1330\n741#1:1331,3\n780#1:1334\n780#1:1335,3\n918#1:1338,3\n933#1:1341,3\n936#1:1344,3\n946#1:1347,2\n981#1:1349,3\n1008#1:1352,3\n1011#1:1355,3\n1021#1:1358,2\n1126#1:1360\n1126#1:1361,3\n1127#1:1364\n1127#1:1365,2\n502#1:1298\n502#1:1299\n513#1:1303\n513#1:1304\n546#1:1305,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0013\u0018\u0000 k2\u00020\u0001:\u0005klmnoB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010*\u001a\u00020\u00042\u0008\u0010+\u001a\u0004\u0018\u00010\u0004H\u0002J\u0010\u0010,\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u0004H\u0002J\u0018\u0010.\u001a\u00020\u00042\u0006\u0010/\u001a\u00020\u00042\u0006\u00100\u001a\u00020\u0004H\u0002J\u0016\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\u0004H\u0082@\u00a2\u0006\u0002\u00104J\u0016\u00105\u001a\u0002022\u0006\u00103\u001a\u00020\u0004H\u0082@\u00a2\u0006\u0002\u00104J\u0010\u00106\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0014\u00108\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0007H\u0002J\u0008\u00109\u001a\u00020\u0004H\u0002J\n\u0010:\u001a\u0004\u0018\u00010;H\u0002J\u000e\u0010<\u001a\u0008\u0012\u0004\u0012\u00020=0\u001bH\u0002J\u0008\u0010>\u001a\u00020\u0004H\u0002J\u0010\u0010?\u001a\u00020\u00042\u0006\u0010@\u001a\u00020\u0004H\u0002J\u0010\u0010A\u001a\u00020\u00042\u0006\u00103\u001a\u00020\u0004H\u0002J\u0018\u0010B\u001a\u0004\u0018\u00010C2\u0006\u00103\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J\u0018\u0010D\u001a\u0004\u0018\u00010\u00042\u0006\u00103\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J4\u0010E\u001a\u00020F2\u0006\u0010G\u001a\u00020\u00122\u0008\u0010H\u001a\u0004\u0018\u00010\u00042\u0008\u0010I\u001a\u0004\u0018\u00010\u00042\u0008\u0010J\u001a\u0004\u0018\u00010\u0004H\u0096@\u00a2\u0006\u0002\u0010KJ\u0010\u0010L\u001a\u00020\u000e2\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010M\u001a\u00020N2\u0006\u0010O\u001a\u00020\u0004H\u0002J\u0010\u0010P\u001a\u00020N2\u0006\u0010Q\u001a\u00020RH\u0002J\u0010\u0010S\u001a\u00020N2\u0006\u0010T\u001a\u00020\u0004H\u0002J\u0008\u0010U\u001a\u00020VH\u0002J\u0018\u0010W\u001a\u00020\u00042\u0006\u0010X\u001a\u00020\u00042\u0006\u0010Y\u001a\u00020\u0004H\u0002J\u0010\u0010Z\u001a\u00020\u00042\u0006\u0010[\u001a\u00020\u0004H\u0002J\u001c\u0010\\\u001a\u0008\u0012\u0004\u0012\u00020]0\u001b2\u0006\u0010^\u001a\u00020\u0004H\u0096@\u00a2\u0006\u0002\u00104J\u0010\u0010_\u001a\u00020\u00042\u0006\u0010`\u001a\u00020\u0004H\u0002J\u0018\u0010a\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u00042\u0006\u0010b\u001a\u00020\u0004H\u0002J\u0010\u0010c\u001a\u00020\u00042\u0006\u0010-\u001a\u00020\u0004H\u0002J\u001c\u0010d\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001b2\u000c\u0010e\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u001bH\u0002J\u0010\u0010f\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010g\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010h\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010i\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002J\u0010\u0010j\u001a\u00020\u00042\u0006\u00107\u001a\u00020\u0004H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u00020\t8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0096\u0004\u00a2\u0006\n\n\u0002\u0010\u0015\u001a\u0004\u0008\u0013\u0010\u0014R\u0014\u0010\u0016\u001a\u00020\u000eX\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0010R\u0014\u0010\u0018\u001a\u00020\u0012X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0014R&\u0010\u001a\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001c0\u001bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001eR\u0014\u0010\u001f\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008 \u0010!R\u0016\u0010\"\u001a\n $*\u0004\u0018\u00010#0#X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010%\u001a\u00020\u0004X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010!R&\u0010\'\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u001c0\u001bX\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010\u001eR\u000e\u0010)\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006p"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
        "Lcom/lagradost/quicknovel/MainAPI;",
        "()V",
        "SOURCES_CACHE_KEY",
        "",
        "apiBase",
        "baseHeaders",
        "",
        "client",
        "Lokhttp3/OkHttpClient;",
        "getClient",
        "()Lokhttp3/OkHttpClient;",
        "gardenApiBase",
        "hasMainPage",
        "",
        "getHasMainPage",
        "()Z",
        "iconBackgroundId",
        "",
        "getIconBackgroundId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "iconFullScreen",
        "getIconFullScreen",
        "iconId",
        "getIconId",
        "mainCategories",
        "",
        "Lkotlin/Pair;",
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
        "orderBys",
        "getOrderBys",
        "unlockCode",
        "cleanHtml",
        "text",
        "cleanTitle",
        "title",
        "decryptContent",
        "ivBase64",
        "encryptedBase64",
        "fetchGardenMangaDetails",
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
        "url",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetchRegularMangaDetails",
        "formatContent",
        "content",
        "getHeaders",
        "getLongcatApiKey",
        "getSharedPrefs",
        "Landroid/content/SharedPreferences;",
        "getSourceItems",
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;",
        "getTranslationMode",
        "hexToString",
        "hex",
        "linkCover",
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
        "needsTranslation",
        "parseCategoriesV1bResponse",
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;",
        "responseBody",
        "parseSearchResponse",
        "jsonResult",
        "Lcom/fasterxml/jackson/databind/JsonNode;",
        "parseStatsResponse",
        "body",
        "refreshSources",
        "",
        "resolveGardenSource",
        "source",
        "novelUrl",
        "sanitizeChapterContent",
        "raw",
        "search",
        "Lcom/lagradost/quicknovel/SearchResponse;",
        "query",
        "stringToHex",
        "str",
        "translateContent",
        "mode",
        "translateSingleTitle",
        "translateTitles",
        "titles",
        "translateWithBing",
        "translateWithGoogle",
        "translateWithGoogle2",
        "translateWithLongcat",
        "translateWithYandex",
        "Companion",
        "MangasPage",
        "SimpleChapter",
        "SimpleManga",
        "SourceItem",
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
.field public static final Companion:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;

.field private static final client:Lokhttp3/OkHttpClient;


# instance fields
.field private final SOURCES_CACHE_KEY:Ljava/lang/String;

.field private final apiBase:Ljava/lang/String;

.field private final baseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final gardenApiBase:Ljava/lang/String;

.field private final hasMainPage:Z

.field private final iconBackgroundId:Ljava/lang/Integer;

.field private final iconFullScreen:Z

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

.field private final unlockCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->Companion:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;

    .line 1156
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->client:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public constructor <init>()V
    .registers 10

    .line 19
    invoke-direct {p0}, Lcom/lagradost/quicknovel/MainAPI;-><init>()V

    .line 20
    const-string v0, "TomatoMTL"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->name:Ljava/lang/String;

    .line 21
    const-string v0, "https://tomatomtl.com"

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mainUrl:Ljava/lang/String;

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->hasMainPage:Z

    .line 23
    sget v1, Lcom/lagradost/quicknovel/common/R$drawable;->icon_tomatomtl:I

    iput v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->iconId:I

    .line 25
    iput-boolean v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->iconFullScreen:Z

    .line 27
    const-string v1, "https://tomato-api.tomatomtl.com"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->apiBase:Ljava/lang/String;

    .line 28
    const-string v1, "https://tomato-garden-api.tomatomtl.com/api"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->gardenApiBase:Ljava/lang/String;

    .line 29
    const-string v1, "65237366656177646a7671646b65313736383537393230302356523111774562"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->unlockCode:Ljava/lang/String;

    .line 30
    const-string v1, "sourcesCache"

    iput-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->SOURCES_CACHE_KEY:Ljava/lang/String;

    const/4 v1, 0x3

    .line 33
    new-array v2, v1, [Lkotlin/Pair;

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 34
    const-string v3, "Accept"

    const-string v5, "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 35
    const-string v3, "Accept-Language"

    const-string v5, "en-US,en;q=0.9"

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v2, v5

    .line 32
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->baseHeaders:Ljava/util/Map;

    .line 38
    invoke-static {}, Lcom/fasterxml/jackson/module/kotlin/ExtensionsKt;->jacksonObjectMapper()Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    .line 39
    sget-object v3, Lcom/fasterxml/jackson/databind/DeserializationFeature;->FAIL_ON_UNKNOWN_PROPERTIES:Lcom/fasterxml/jackson/databind/DeserializationFeature;

    invoke-virtual {v2, v3, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->configure(Lcom/fasterxml/jackson/databind/DeserializationFeature;Z)Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-result-object v2

    iput-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    .line 43
    sget-object v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->Companion:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;

    invoke-static {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;->access$getCategories(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1227
    new-instance v3, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1228
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_72
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1229
    check-cast v6, Lkotlin/Pair;

    .line 43
    new-instance v7, Lkotlin/Pair;

    invoke-virtual {v6}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v6

    invoke-direct {v7, v8, v6}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1229
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_72

    .line 1230
    :cond_8f
    check-cast v3, Ljava/util/List;

    .line 43
    iput-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mainCategories:Ljava/util/List;

    const/4 v2, 0x4

    .line 46
    new-array v2, v2, [Lkotlin/Pair;

    const-string v3, "Default"

    const-string v6, "sort_default"

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v4

    .line 47
    const-string v3, "New Books"

    const-string v4, "sort_new_book"

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v2, v0

    .line 48
    const-string v0, "High Rating"

    const-string v3, "sort_score"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v5

    .line 49
    const-string v0, "Word Count"

    const-string v3, "sort_word_number"

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v2, v1

    .line 45
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->orderBys:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$fetchGardenMangaDetails(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchGardenMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$fetchRegularMangaDetails(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchRegularMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getClient$cp()Lokhttp3/OkHttpClient;
    .registers 1

    .line 19
    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->client:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final cleanHtml(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 105
    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, ""

    if-eqz p1, :cond_63

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_63

    .line 107
    :cond_d
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "</?span[^>]*>"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, p1, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 108
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "</?p[^>]*>"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, p1, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 109
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "</?div[^>]*>"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, p1, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 110
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "</?a[^>]*>"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, p1, v0}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 111
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "<br\\s*/?>"

    sget-object v2, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v0, v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const-string v1, "\n"

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 112
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_63
    :goto_63
    return-object v0
.end method

.method private final cleanTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 63
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    const-string v2, "stripTitleId"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    :cond_d
    if-eqz v1, :cond_1e

    .line 65
    check-cast p1, Ljava/lang/CharSequence;

    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "\\s+\\(\\d+\\)$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1e
    return-object p1
.end method

.method private final decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 79
    :try_start_0
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->unlockCode:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    const-string v2, "decode(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    const-string v2, "copyOf(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 81
    invoke-static {p2, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p2

    .line 82
    const-string v1, "AES/CBC/PKCS5Padding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 83
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v2, v0, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 84
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 85
    check-cast v2, Ljava/security/Key;

    check-cast v0, Ljava/security/spec/AlgorithmParameterSpec;

    const/4 p1, 0x2

    invoke-virtual {v1, p1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 86
    invoke-virtual {v1, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    .line 87
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_47} :catch_48

    goto :goto_63

    :catch_48
    move-exception p1

    .line 89
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Decryption error: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TomatoMTL"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const-string p2, ""

    :goto_63
    return-object p2
.end method

.method private final fetchGardenMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "\n"

    const-string v4, "----------------------------------\n"

    const-string v5, "Original URL: "

    const-string v6, "https://wsrv.nl/?url=https://tomato-proxy.cachefly.net/"

    const-string v7, "Source: "

    instance-of v8, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;

    if-eqz v8, :cond_24

    move-object v8, v2

    check-cast v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;

    iget v9, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    const/high16 v10, -0x80000000

    and-int/2addr v9, v10

    if-eqz v9, :cond_24

    iget v2, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    sub-int/2addr v2, v10

    iput v2, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    goto :goto_29

    :cond_24
    new-instance v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;

    invoke-direct {v8, v0, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_29
    iget-object v2, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v11

    .line 788
    iget v9, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    const/4 v10, 0x0

    const/4 v15, 0x2

    const/4 v14, 0x1

    const/4 v13, 0x0

    if-eqz v9, :cond_56

    if-ne v9, v14, :cond_4e

    iget-object v1, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v9, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v11, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    iget-object v8, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    :try_start_49
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_4c} :catch_2a3

    goto/16 :goto_105

    :cond_4e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_56
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 789
    new-instance v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;-><init>()V

    invoke-virtual {v2, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setUrl(Ljava/lang/String;)V

    .line 791
    :try_start_61
    const-string v9, "/garden/"

    invoke-static {v1, v9, v13, v15, v13}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/CharSequence;

    new-array v1, v14, [Ljava/lang/String;

    const-string v9, "/"

    aput-object v9, v1, v10

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 792
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v9, v15, :cond_86

    return-object v2

    .line 794
    :cond_86
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 795
    invoke-direct {v0, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->hexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 796
    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->resolveGardenSource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 798
    iget-object v12, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->gardenApiBase:Ljava/lang/String;

    const-string v10, "UTF-8"

    invoke-static {v9, v10}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/source/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/detail?url="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 799
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v23

    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v26

    iput-object v0, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$0:Ljava/lang/Object;

    iput-object v2, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$1:Ljava/lang/Object;

    iput-object v9, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$2:Ljava/lang/Object;

    iput-object v1, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->L$3:Ljava/lang/Object;

    iput v14, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v14, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0xffc

    const/16 v25, 0x0

    move-object/from16 v27, v9

    move-object/from16 v9, v23

    move-object/from16 v28, v11

    move-object/from16 v11, v26

    move-object/from16 v23, v8

    invoke-static/range {v9 .. v25}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_61 .. :try_end_fb} :catch_2a2

    move-object/from16 v9, v28

    if-ne v8, v9, :cond_100

    return-object v9

    :cond_100
    move-object v11, v2

    move-object v2, v8

    move-object/from16 v9, v27

    move-object v8, v0

    .line 788
    :goto_105
    :try_start_105
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 800
    iget-object v10, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 801
    const-string v10, "iv"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    if-eqz v10, :cond_11e

    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v13

    goto :goto_11f

    :cond_11e
    const/4 v13, 0x0

    .line 802
    :goto_11f
    const-string v10, "enc"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_12c

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    goto :goto_12d

    :cond_12c
    const/4 v2, 0x0

    :goto_12d
    if-eqz v13, :cond_2a3

    if-eqz v2, :cond_2a3

    .line 805
    invoke-direct {v8, v13, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 806
    iget-object v10, v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v10, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 808
    const-string v10, "success"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    if-eqz v10, :cond_2a3

    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v10

    const/4 v12, 0x1

    if-ne v10, v12, :cond_2a3

    .line 809
    const-string v10, "data"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_2a3

    .line 811
    const-string v10, "name"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    if-eqz v10, :cond_15f

    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v13

    goto :goto_160

    :cond_15f
    const/4 v13, 0x0

    .line 812
    :goto_160
    const-string v10, "author"

    invoke-virtual {v2, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    if-eqz v10, :cond_16d

    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v10

    goto :goto_16e

    :cond_16d
    const/4 v10, 0x0

    .line 813
    :goto_16e
    const-string v12, "cover"

    invoke-virtual {v2, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    if-eqz v12, :cond_17b

    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    goto :goto_17c

    :cond_17b
    const/4 v12, 0x0

    .line 814
    :goto_17c
    const-string v14, "description"

    invoke-virtual {v2, v14}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v14

    if-eqz v14, :cond_18a

    invoke-virtual {v14}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_198

    :cond_18a
    const-string v14, "intro"

    invoke-virtual {v2, v14}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v14

    if-eqz v14, :cond_197

    invoke-virtual {v14}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v14

    goto :goto_198

    :cond_197
    const/4 v14, 0x0

    .line 815
    :cond_198
    :goto_198
    const-string v15, "status"

    invoke-virtual {v2, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_1a5

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    goto :goto_1a6

    :cond_1a5
    const/4 v2, 0x0

    :goto_1a6
    if-eqz v13, :cond_1b6

    .line 818
    invoke-direct {v8, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 819
    invoke-direct {v8, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateSingleTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v8, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_1b8

    .line 820
    :cond_1b6
    const-string v13, "Unknown"

    .line 817
    :cond_1b8
    invoke-virtual {v11, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setTitle(Ljava/lang/String;)V

    .line 822
    invoke-virtual {v11, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setAuthor(Ljava/lang/String;)V

    if-eqz v12, :cond_1fb

    .line 825
    move-object v10, v12

    check-cast v10, Ljava/lang/CharSequence;

    const-string v13, "wsrv.nl"

    check-cast v13, Ljava/lang/CharSequence;

    move-object/from16 p1, v2

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/4 v15, 0x0

    invoke-static {v10, v13, v15, v0, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1f7

    move-object v10, v12

    check-cast v10, Ljava/lang/CharSequence;

    const-string v13, "cover-img.raudo.eu.org"

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v10, v13, v15, v0, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e0

    goto :goto_1f7

    .line 828
    :cond_1e0
    invoke-direct {v8, v12}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->stringToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 829
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "&w=225&h=300&fit=cover&output=webp"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 825
    :cond_1f7
    :goto_1f7
    invoke-virtual {v11, v12}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setThumbnail_url(Ljava/lang/String;)V

    goto :goto_1fe

    :cond_1fb
    move-object/from16 p1, v2

    const/4 v2, 0x0

    .line 833
    :goto_1fe
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v14, :cond_21b

    .line 835
    invoke-direct {v8, v14}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 836
    invoke-direct {v8, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->needsTranslation(Ljava/lang/String;)Z

    move-result v10
    :try_end_20d
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_20d} :catch_2a3

    if-eqz v10, :cond_213

    .line 838
    :try_start_20f
    invoke-direct {v8, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateSingleTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_213
    .catch Ljava/lang/Exception; {:try_start_20f .. :try_end_213} :catch_213

    .line 845
    :catch_213
    :cond_213
    :try_start_213
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 846
    const-string v6, "\n\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 848
    :cond_21b
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 849
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 850
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 851
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 833
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setDescription(Ljava/lang/String;)V

    if-eqz p1, :cond_265

    .line 854
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v0, "toLowerCase(...)"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_266

    :cond_265
    move-object v13, v2

    :goto_266
    if-eqz v13, :cond_29c

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x539f09b5

    if-eq v0, v1, :cond_291

    const v1, -0x4e97b885

    if-eq v0, v1, :cond_285

    const v1, -0x28273f8e

    if-eq v0, v1, :cond_27c

    goto :goto_29c

    :cond_27c
    const-string v0, "finished"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_299

    goto :goto_29c

    :cond_285
    const-string v0, "ongoing"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28e

    goto :goto_29c

    .line 856
    :cond_28e
    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_29e

    .line 854
    :cond_291
    const-string v0, "completed"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29c

    .line 855
    :cond_299
    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Completed:Lcom/lagradost/quicknovel/ReleaseStatus;

    goto :goto_29e

    .line 857
    :cond_29c
    :goto_29c
    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    .line 854
    :goto_29e
    invoke-virtual {v11, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V
    :try_end_2a1
    .catch Ljava/lang/Exception; {:try_start_213 .. :try_end_2a1} :catch_2a3

    goto :goto_2a3

    :catch_2a2
    move-object v11, v2

    :catch_2a3
    :cond_2a3
    :goto_2a3
    return-object v11
.end method

.method private final fetchRegularMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    instance-of v2, v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;

    iget v3, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    const/high16 v4, -0x80000000

    and-int/2addr v3, v4

    if-eqz v3, :cond_18

    iget v1, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    sub-int/2addr v1, v4

    iput v1, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    goto :goto_1d

    :cond_18
    new-instance v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;

    invoke-direct {v2, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1d
    iget-object v1, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v5

    .line 868
    iget v3, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_3e

    if-ne v3, v4, :cond_36

    iget-object v3, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    iget-object v2, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    :try_start_32
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_35} :catch_da

    goto :goto_7f

    :cond_36
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3e
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 869
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;-><init>()V

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setUrl(Ljava/lang/String;)V

    .line 871
    :try_start_4b
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v17

    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v20

    iput-object v0, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->L$1:Ljava/lang/Object;

    iput v4, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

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

    const/16 v18, 0xffc

    const/16 v19, 0x0

    move-object/from16 v3, v17

    move-object/from16 v4, p1

    move-object/from16 v21, v5

    move-object/from16 v5, v20

    move-object/from16 v17, v2

    invoke-static/range {v3 .. v19}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_77} :catch_d9

    move-object/from16 v3, v21

    if-ne v2, v3, :cond_7c

    return-object v3

    :cond_7c
    move-object v3, v1

    move-object v1, v2

    move-object v2, v0

    .line 868
    :goto_7f
    :try_start_7f
    check-cast v1, Lcom/lagradost/nicehttp/NiceResponse;

    .line 872
    invoke-virtual {v1}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 873
    const-string v4, "h1"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz v4, :cond_97

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_98

    :cond_97
    move-object v4, v5

    :goto_98
    if-nez v4, :cond_9c

    const-string v4, "Unknown"

    :cond_9c
    invoke-virtual {v3, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setTitle(Ljava/lang/String;)V

    .line 874
    const-string v4, ".author, [itemprop=author]"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_ac

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    goto :goto_ad

    :cond_ac
    move-object v4, v5

    :goto_ad
    invoke-virtual {v3, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setAuthor(Ljava/lang/String;)V

    .line 875
    const-string v4, "img.cover, img.book-cover"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v4

    if-eqz v4, :cond_c5

    const-string v6, "src"

    invoke-virtual {v4, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c5

    invoke-direct {v2, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->linkCover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_c6

    :cond_c5
    move-object v2, v5

    :goto_c6
    invoke-virtual {v3, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setThumbnail_url(Ljava/lang/String;)V

    .line 876
    const-string v2, ".description, #synopsis"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_d5

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v5

    :cond_d5
    invoke-virtual {v3, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setDescription(Ljava/lang/String;)V
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_d8} :catch_da

    goto :goto_da

    :catch_d9
    move-object v3, v1

    :catch_da
    :goto_da
    return-object v3
.end method

.method private final formatContent(Ljava/lang/String;)Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 122
    :try_start_4
    iget-object v2, v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 123
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 124
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v4

    if-eqz v4, :cond_39

    .line 125
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v2, Ljava/lang/Iterable;

    .line 1235
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 126
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_20

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_20

    .line 129
    :cond_39
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    const-string v2, "\n\n"

    move-object v6, v2

    check-cast v6, Ljava/lang/CharSequence;

    sget-object v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;

    move-object v11, v2

    check-cast v11, Lkotlin/jvm/functions/Function1;

    const/16 v12, 0x1e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_51} :catch_52

    goto :goto_a4

    .line 131
    :catch_52
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v8, "\n"

    aput-object v8, v3, v4

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1238
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 1239
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_71
    :goto_71
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 132
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v0

    if-eqz v5, :cond_71

    .line 1239
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_71

    .line 1240
    :cond_8b
    check-cast v3, Ljava/util/List;

    .line 1238
    move-object v9, v3

    check-cast v9, Ljava/lang/Iterable;

    .line 133
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;

    move-object v15, v0

    check-cast v15, Lkotlin/jvm/functions/Function1;

    const/16 v16, 0x1e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_a4
    return-object v0
.end method

.method private final getClient()Lokhttp3/OkHttpClient;
    .registers 2

    .line 41
    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->client:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method private final getHeaders()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getTranslationMode()Ljava/lang/String;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->baseHeaders:Ljava/util/Map;

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "machine_translation="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; translator_button=en"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Cookie"

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 73
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private final getLongcatApiKey()Ljava/lang/String;
    .registers 4

    .line 59
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ak_23m7QG2Hh2lb1jD4053bV6Qf4NF7c"

    if-eqz v0, :cond_f

    const-string v2, "longcatApiKey"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-nez v0, :cond_13

    goto :goto_14

    :cond_13
    move-object v1, v0

    :goto_14
    return-object v1
.end method

.method private final getSharedPrefs()Landroid/content/SharedPreferences;
    .registers 4

    .line 52
    invoke-static {}, Lcom/lagradost/quicknovel/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_e

    const-string v1, "source_tomatomtl"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return-object v0
.end method

.method private final getSourceItems()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;",
            ">;"
        }
    .end annotation

    .line 499
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->SOURCES_CACHE_KEY:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_e
    move-object v0, v1

    .line 500
    :goto_f
    const-string v2, "mapper"

    if-eqz v0, :cond_64

    .line 502
    :try_start_13
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1299
    new-instance v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$$inlined$readValue$1;

    invoke-direct {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$$inlined$readValue$1;-><init>()V

    check-cast v4, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 1298
    invoke-virtual {v3, v0, v4}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v0

    .line 502
    check-cast v0, Ljava/util/List;

    .line 503
    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .line 1300
    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_36

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_36

    goto :goto_64

    .line 1301
    :cond_36
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3a
    :goto_3a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_64

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    .line 503
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getRegexp()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-eqz v5, :cond_54

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_63

    :cond_54
    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getBaseUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_3a

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_60} :catch_64

    if-eqz v4, :cond_63

    goto :goto_3a

    :cond_63
    return-object v0

    .line 510
    :catch_64
    :cond_64
    :goto_64
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->refreshSources()V

    .line 511
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_8a

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->SOURCES_CACHE_KEY:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8a

    .line 513
    :try_start_75
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1304
    new-instance v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1;

    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1;-><init>()V

    check-cast v2, Lcom/fasterxml/jackson/core/type/TypeReference;

    .line 1303
    invoke-virtual {v3, v0, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readValue(Ljava/lang/String;Lcom/fasterxml/jackson/core/type/TypeReference;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_87} :catch_88

    move-object v1, v0

    :catch_88
    if-nez v1, :cond_8e

    .line 517
    :cond_8a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    :cond_8e
    return-object v1
.end method

.method private final getTranslationMode()Ljava/lang/String;
    .registers 4

    .line 55
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "bing"

    if-eqz v0, :cond_f

    const-string v2, "translationMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-nez v0, :cond_13

    goto :goto_14

    :cond_13
    move-object v1, v0

    :goto_14
    return-object v1
.end method

.method private final hexToString(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 93
    const-string v0, ""

    .line 94
    :try_start_2
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lkotlin/text/StringsKt;->chunked(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1231
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1232
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1233
    check-cast v2, Ljava/lang/String;

    const/16 v3, 0x10

    .line 95
    invoke-static {v3}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    .line 1233
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    .line 1234
    :cond_3b
    check-cast v1, Ljava/util/List;

    .line 1231
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 96
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_4f} :catch_4f

    :catch_4f
    return-object v0
.end method

.method private final linkCover(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 472
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "/assets/images/noimg_1.jpg"

    if-nez v0, :cond_dc

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto/16 :goto_dc

    :cond_13
    const/4 v6, 0x4

    const/4 v7, 0x0

    .line 475
    const-string v3, "\\/"

    const-string v4, "/"

    const/4 v5, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 476
    move-object v0, v8

    check-cast v0, Ljava/lang/CharSequence;

    const-string p1, "wsrv.nl"

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_af

    const-string p1, "cover-img.raudo.eu.org"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    goto :goto_af

    .line 485
    :cond_3a
    const-string p1, "tomato-proxy.cachefly.net"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_45

    return-object v8

    .line 488
    :cond_45
    const-string p1, "fqnovelpic.com"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_59

    const-string p1, "byteimg.com"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ae

    :cond_59
    const/4 v4, 0x6

    const/4 v5, 0x0

    .line 489
    const-string v1, "/novel-pic/"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_ae

    .line 491
    invoke-virtual {v8, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "substring(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, p1

    check-cast v7, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v8, p1, [Ljava/lang/String;

    const-string v0, "~"

    aput-object v0, v8, v6

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    new-array v8, p1, [Ljava/lang/String;

    const-string p1, "?"

    aput-object p1, v8, v6

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 492
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://wsrv.nl/?url=https://p6-novel.byteimg.com/origin"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&w=225&h=300&fit=cover&output=webp"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_ae
    return-object v8

    .line 477
    :cond_af
    :goto_af
    const-string p1, "wsrv.nl//?url="

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c5

    const/4 v12, 0x4

    const/4 v13, 0x0

    .line 478
    const-string v9, "wsrv.nl//?url="

    const-string v10, "wsrv.nl/?url="

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 480
    :cond_c5
    const-string p1, "wsrv.nl//novel-pic/"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1, v6, v1, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_db

    const/4 v12, 0x4

    const/4 v13, 0x0

    .line 481
    const-string v9, "wsrv.nl//"

    const-string v10, "wsrv.nl/?url=https://p6-novel.byteimg.com/origin/"

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_db
    return-object v8

    .line 473
    :cond_dc
    :goto_dc
    invoke-virtual {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final needsTranslation(Ljava/lang/String;)Z
    .registers 9

    .line 116
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "[\\u4e00-\\u9fff]"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 117
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v1, v4, v2, v3}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->count(Lkotlin/sequences/Sequence;)I

    move-result v0

    int-to-double v0, v0

    .line 118
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-double v2, p1

    const-wide v5, 0x3fb999999999999aL    # 0.1

    mul-double/2addr v2, v5

    cmpl-double p1, v0, v2

    if-lez p1, :cond_26

    const/4 v4, 0x1

    :cond_26
    return v4
.end method

.method private final parseCategoriesV1bResponse(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;
    .registers 14

    const/4 v0, 0x0

    .line 635
    :try_start_1
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object p1

    .line 636
    const-string v1, "success"

    invoke-virtual {p1, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v1

    goto :goto_15

    :cond_14
    move v1, v0

    :goto_15
    if-nez v1, :cond_21

    .line 638
    new-instance p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object p1

    .line 640
    :cond_21
    const-string v1, "books"

    invoke-virtual {p1, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-nez v1, :cond_33

    new-instance p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object p1

    .line 641
    :cond_33
    const-string v2, "has_more"

    invoke-virtual {p1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object p1

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result p1

    goto :goto_41

    :cond_40
    move p1, v0

    .line 643
    :goto_41
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 644
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 646
    check-cast v1, Ljava/lang/Iterable;

    .line 1316
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_55
    :goto_55
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_59} :catch_144

    const-string v5, "Unknown"

    if-eqz v4, :cond_d3

    :try_start_5d
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonNode;
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_63} :catch_144

    .line 648
    :try_start_63
    const-string v6, "book_id"

    invoke-virtual {v4, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_71

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    goto :goto_72

    :cond_71
    move-object v6, v7

    :goto_72
    if-nez v6, :cond_75

    goto :goto_55

    :cond_75
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 649
    const-string v8, "book_name"

    invoke-virtual {v4, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v8

    if-eqz v8, :cond_85

    invoke-virtual {v8}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v8

    goto :goto_86

    :cond_85
    move-object v8, v7

    :goto_86
    if-nez v8, :cond_89

    goto :goto_8d

    :cond_89
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v8

    :goto_8d
    invoke-direct {p0, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 650
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    const-string v5, "thumb_url"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_aa

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_aa

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->linkCover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_ab

    :cond_aa
    move-object v5, v7

    .line 652
    :goto_ab
    const-string v8, "author"

    invoke-virtual {v4, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_b7

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v7

    .line 653
    :cond_b7
    new-instance v4, Lkotlin/Triple;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "/book/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6, v5, v7}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_d2} :catch_55

    goto :goto_55

    .line 659
    :cond_d3
    :try_start_d3
    invoke-direct {p0, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 660
    check-cast v3, Ljava/lang/Iterable;

    .line 1318
    new-instance v4, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1320
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v6, v0

    :goto_eb
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v6, 0x1

    if-gez v6, :cond_fc

    .line 1321
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_fc
    check-cast v7, Lkotlin/Triple;

    .line 660
    invoke-virtual {v7}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v7}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 661
    new-instance v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v11}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;-><init>()V

    .line 662
    invoke-virtual {v11, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setUrl(Ljava/lang/String;)V

    .line 663
    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_12a

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_12a

    move-object v9, v5

    :cond_12a
    invoke-direct {p0, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setTitle(Ljava/lang/String;)V

    .line 664
    invoke-virtual {v11, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setThumbnail_url(Ljava/lang/String;)V

    .line 665
    invoke-virtual {v11, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setAuthor(Ljava/lang/String;)V

    .line 1321
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v6, v8

    goto :goto_eb

    .line 1322
    :cond_13c
    check-cast v4, Ljava/util/List;

    .line 668
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-direct {v1, v4, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V
    :try_end_143
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_143} :catch_144

    return-object v1

    .line 670
    :catch_144
    new-instance p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object p1
.end method

.method private final parseSearchResponse(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;
    .registers 19

    move-object/from16 v0, p0

    .line 675
    const-string v1, "garden:"

    const-string v2, "search_tabs"

    move-object/from16 v3, p1

    invoke-virtual {v3, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1a3

    .line 676
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v4

    if-eqz v4, :cond_1a3

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->size()I

    move-result v4

    if-nez v4, :cond_1d

    goto/16 :goto_1a3

    .line 679
    :cond_1d
    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 680
    const-string v4, "data"

    invoke-virtual {v2, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-nez v4, :cond_33

    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1

    .line 681
    :cond_33
    const-string v5, "has_more"

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_40

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v2

    goto :goto_41

    :cond_40
    move v2, v3

    .line 683
    :goto_41
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 684
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    .line 686
    check-cast v4, Ljava/lang/Iterable;

    .line 1323
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :catch_55
    :goto_55
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const-string v8, "Unknown"

    if-eqz v7, :cond_133

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 688
    :try_start_63
    const-string v9, "book_data"

    invoke-virtual {v7, v9}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    const/4 v9, 0x0

    if-eqz v7, :cond_71

    .line 689
    invoke-virtual {v7, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    goto :goto_72

    :cond_71
    move-object v7, v9

    :goto_72
    if-nez v7, :cond_75

    goto :goto_55

    :cond_75
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 690
    const-string v10, "book_id"

    invoke-virtual {v7, v10}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    if-eqz v10, :cond_85

    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v10

    goto :goto_86

    :cond_85
    move-object v10, v9

    :goto_86
    if-nez v10, :cond_89

    goto :goto_55

    :cond_89
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v11, 0x2

    .line 692
    invoke-static {v10, v1, v3, v11, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d7

    .line 693
    move-object v11, v1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v10, 0x1

    new-array v12, v10, [Ljava/lang/String;

    const-string v13, ":"

    aput-object v13, v12, v3

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x2

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v11

    .line 694
    invoke-interface {v11, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 695
    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 696
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "/garden/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_ea

    .line 698
    :cond_d7
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/book/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 701
    :goto_ea
    const-string v11, "book_name"

    invoke-virtual {v7, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v11

    if-eqz v11, :cond_f7

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_f8

    :cond_f7
    move-object v11, v9

    :goto_f8
    if-nez v11, :cond_fb

    goto :goto_ff

    :cond_fb
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v8, v11

    :goto_ff
    invoke-direct {v0, v8}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 702
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 703
    const-string v8, "thumb_url"

    invoke-virtual {v7, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v8

    if-eqz v8, :cond_11c

    invoke-virtual {v8}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_11c

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v8}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->linkCover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_11d

    :cond_11c
    move-object v8, v9

    .line 704
    :goto_11d
    const-string v11, "author"

    invoke-virtual {v7, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v7

    if-eqz v7, :cond_129

    invoke-virtual {v7}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v9

    .line 706
    :cond_129
    new-instance v7, Lkotlin/Triple;

    invoke-direct {v7, v10, v8, v9}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_131
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_131} :catch_55

    goto/16 :goto_55

    .line 712
    :cond_133
    invoke-direct {v0, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 713
    check-cast v6, Ljava/lang/Iterable;

    .line 1325
    new-instance v4, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v6, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1327
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_14a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_19b

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v9, v3, 0x1

    if-gez v3, :cond_15b

    .line 1328
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_15b
    check-cast v7, Lkotlin/Triple;

    .line 713
    invoke-virtual {v7}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v7}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 714
    new-instance v12, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v12}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;-><init>()V

    .line 715
    invoke-virtual {v12, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setUrl(Ljava/lang/String;)V

    .line 716
    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-nez v10, :cond_189

    invoke-static {v5, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/lang/String;

    if-nez v10, :cond_189

    move-object v10, v8

    :cond_189
    invoke-direct {v0, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setTitle(Ljava/lang/String;)V

    .line 717
    invoke-virtual {v12, v11}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setThumbnail_url(Ljava/lang/String;)V

    .line 718
    invoke-virtual {v12, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setAuthor(Ljava/lang/String;)V

    .line 1328
    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v3, v9

    goto :goto_14a

    .line 1329
    :cond_19b
    check-cast v4, Ljava/util/List;

    .line 721
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-direct {v1, v4, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1

    .line 677
    :cond_1a3
    :goto_1a3
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1
.end method

.method private final parseStatsResponse(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;
    .registers 19

    move-object/from16 v0, p0

    .line 582
    const-string v1, "garden:"

    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 583
    const-string v3, "success"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    goto :goto_1b

    :cond_1a
    move-object v3, v4

    .line 584
    :goto_1b
    const-string v5, "true"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_38

    if-eqz v3, :cond_2e

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    if-ne v3, v6, :cond_2e

    goto :goto_38

    .line 585
    :cond_2e
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1

    .line 587
    :cond_38
    :goto_38
    const-string v3, "items"

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-nez v3, :cond_4a

    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1

    .line 588
    :cond_4a
    const-string v5, "has_more"

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_57

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v2

    goto :goto_58

    :cond_57
    move v2, v7

    .line 590
    :goto_58
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 591
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 593
    check-cast v3, Ljava/lang/Iterable;

    .line 1309
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :catch_6c
    :goto_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "Unknown"

    if-eqz v9, :cond_155

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 595
    :try_start_7a
    const-string v11, "book_id"

    invoke-virtual {v9, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v11

    if-eqz v11, :cond_87

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_88

    :cond_87
    move-object v11, v4

    :goto_88
    if-nez v11, :cond_8b

    goto :goto_6c

    :cond_8b
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 597
    const-string v12, "name_raw"

    invoke-virtual {v9, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    if-eqz v12, :cond_9f

    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_9d

    goto :goto_9f

    :cond_9d
    move-object v10, v12

    goto :goto_af

    .line 598
    :cond_9f
    :goto_9f
    const-string v12, "book_name"

    invoke-virtual {v9, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    if-eqz v12, :cond_ac

    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    goto :goto_ad

    :cond_ac
    move-object v12, v4

    :goto_ad
    if-nez v12, :cond_9d

    .line 596
    :goto_af
    invoke-direct {v0, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 601
    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x2

    .line 603
    invoke-static {v11, v1, v7, v10, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_100

    .line 604
    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v11, v10}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    new-array v12, v6, [Ljava/lang/String;

    const-string v10, ":"

    aput-object v10, v12, v7

    const/4 v15, 0x2

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x2

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 605
    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 606
    invoke-interface {v10, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 607
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "/garden/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_113

    .line 609
    :cond_100
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "/book/"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 612
    :goto_113
    const-string v11, "cover_raw"

    invoke-virtual {v9, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v11

    if-eqz v11, :cond_121

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_12f

    :cond_121
    const-string v11, "thumb_url"

    invoke-virtual {v9, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v11

    if-eqz v11, :cond_12e

    invoke-virtual {v11}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_12f

    :cond_12e
    move-object v11, v4

    .line 613
    :cond_12f
    :goto_12f
    const-string v12, "author_raw"

    invoke-virtual {v9, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12

    if-eqz v12, :cond_13d

    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_14b

    :cond_13d
    const-string v12, "author"

    invoke-virtual {v9, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v9

    if-eqz v9, :cond_14a

    invoke-virtual {v9}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12

    goto :goto_14b

    :cond_14a
    move-object v12, v4

    .line 615
    :cond_14b
    :goto_14b
    new-instance v9, Lkotlin/Triple;

    invoke-direct {v9, v10, v11, v12}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_153
    .catch Ljava/lang/Exception; {:try_start_7a .. :try_end_153} :catch_6c

    goto/16 :goto_6c

    .line 621
    :cond_155
    invoke-direct {v0, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 622
    check-cast v8, Ljava/lang/Iterable;

    .line 1311
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v8, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1313
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_16c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1bd

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v8, v7, 0x1

    if-gez v7, :cond_17d

    .line 1314
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_17d
    check-cast v6, Lkotlin/Triple;

    .line 622
    invoke-virtual {v6}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v6}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v6}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 623
    new-instance v12, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v12}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;-><init>()V

    .line 624
    invoke-virtual {v12, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setUrl(Ljava/lang/String;)V

    .line 625
    invoke-static {v1, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1ab

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_1ab

    move-object v9, v10

    :cond_1ab
    invoke-direct {v0, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setTitle(Ljava/lang/String;)V

    .line 626
    invoke-virtual {v12, v11}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setThumbnail_url(Ljava/lang/String;)V

    .line 627
    invoke-virtual {v12, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->setAuthor(Ljava/lang/String;)V

    .line 1314
    invoke-interface {v3, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v7, v8

    goto :goto_16c

    .line 1315
    :cond_1bd
    check-cast v3, Ljava/util/List;

    .line 630
    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    invoke-direct {v1, v3, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;-><init>(Ljava/util/List;Z)V

    return-object v1
.end method

.method private final refreshSources()V
    .registers 10

    .line 544
    :try_start_0
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 545
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->gardenApiBase:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/sources"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 546
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v1

    .line 1305
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 546
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_2a

    .line 547
    :cond_46
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 549
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 550
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    .line 551
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 552
    const-string v1, "iv"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_76

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    goto :goto_77

    :cond_76
    move-object v1, v2

    .line 553
    :goto_77
    const-string v3, "enc"

    invoke-virtual {v0, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_84

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    goto :goto_85

    :cond_84
    move-object v0, v2

    :goto_85
    if-eqz v1, :cond_144

    if-eqz v0, :cond_144

    .line 556
    invoke-direct {p0, v1, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 557
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, v0}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 559
    const-string v1, "success"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_144

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_144

    .line 560
    const-string v1, "data"

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 561
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v1

    if-eqz v1, :cond_144

    .line 562
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 563
    check-cast v0, Ljava/lang/Iterable;

    .line 1307
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_bd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 564
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_d6

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v4

    goto :goto_d7

    :cond_d6
    move-object v4, v2

    :goto_d7
    if-nez v4, :cond_da

    goto :goto_bd

    :cond_da
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 565
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_ea

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    goto :goto_eb

    :cond_ea
    move-object v5, v2

    :goto_eb
    if-nez v5, :cond_ef

    move-object v5, v4

    goto :goto_f2

    :cond_ef
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 566
    :goto_f2
    const-string v6, "base_url"

    invoke-virtual {v3, v6}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_ff

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_fe} :catch_144

    goto :goto_100

    :cond_ff
    move-object v6, v2

    :goto_100
    const-string v7, ""

    if-nez v6, :cond_106

    move-object v6, v7

    goto :goto_109

    :cond_106
    :try_start_106
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 567
    :goto_109
    const-string v8, "regexp"

    invoke-virtual {v3, v8}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_116

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    goto :goto_117

    :cond_116
    move-object v3, v2

    :goto_117
    if-nez v3, :cond_11a

    goto :goto_11e

    :cond_11a
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v7, v3

    .line 568
    :goto_11e
    new-instance v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bd

    .line 570
    :cond_127
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSharedPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_144

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 571
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->SOURCES_CACHE_KEY:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_144

    .line 572
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_144
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_144} :catch_144

    :catch_144
    :cond_144
    return-void
.end method

.method private final resolveGardenSource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .line 521
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSourceItems()Ljava/util/List;

    move-result-object v0

    .line 522
    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_24

    :cond_23
    move-object v2, v3

    :goto_24
    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    if-eqz v2, :cond_29

    return-object p1

    .line 525
    :cond_29
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v4, "https?://"

    invoke-direct {v2, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v5, ""

    invoke-virtual {v2, v1, v5}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v6, "/.*"

    invoke-direct {v2, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1, v5}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 526
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_aa

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    .line 527
    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getRegexp()Ljava/lang/String;

    move-result-object v8

    .line 528
    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    if-eqz v9, :cond_77

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_68

    goto :goto_77

    .line 530
    :cond_68
    :try_start_68
    new-instance v7, Lkotlin/text/Regex;

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v7, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object v8, p2

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v10
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_76} :catch_a7

    goto :goto_a7

    .line 535
    :cond_77
    :goto_77
    invoke-virtual {v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getBaseUrl()Ljava/lang/String;

    move-result-object v7

    .line 536
    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_a7

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_86

    goto :goto_a7

    :cond_86
    move-object v8, v1

    check-cast v8, Ljava/lang/CharSequence;

    new-instance v9, Lkotlin/text/Regex;

    invoke-direct {v9, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7, v5}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v9, Lkotlin/text/Regex;

    invoke-direct {v9, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7, v5}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    invoke-static {v8, v7, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_a7

    move v10, v9

    :catch_a7
    :cond_a7
    :goto_a7
    if-eqz v10, :cond_4a

    move-object v3, v2

    .line 526
    :cond_aa
    check-cast v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    if-eqz v3, :cond_b6

    .line 539
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->getId()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_b5

    goto :goto_b6

    :cond_b5
    move-object p1, p2

    :cond_b6
    :goto_b6
    return-object p1
.end method

.method private final sanitizeChapterContent(Ljava/lang/String;)Ljava/lang/String;
    .registers 19

    .line 1113
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_d

    return-object v2

    .line 1115
    :cond_d
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "</img\\s*>"

    sget-object v4, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x4

    const/4 v10, 0x0

    .line 1116
    const-string v6, "\r\n"

    const-string v7, "\n"

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const/4 v15, 0x4

    const/16 v16, 0x0

    .line 1117
    const-string v12, "\u00a0"

    const-string v13, " "

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 1118
    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "\\{!-- PGC_VOICE:[\\s\\S]*? --\\}\\n[^\\n]*\\n"

    sget-object v4, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1120
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "<[a-z][\\s\\S]*>"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 1121
    invoke-static {v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v0

    .line 1122
    invoke-virtual {v0}, Lorg/jsoup/nodes/Document;->body()Lorg/jsoup/nodes/Element;

    move-result-object v0

    invoke-virtual {v0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    const-string v1, "text(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_63
    const/4 v1, 0x0

    .line 1124
    invoke-static {v0, v1}, Lorg/jsoup/parser/Parser;->unescapeEntities(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const-string v2, "unescapeEntities(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1125
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const-string v2, "\n"

    aput-object v2, v4, v1

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1360
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1361
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_92
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1362
    check-cast v4, Ljava/lang/String;

    .line 1126
    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "\\s+"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v4, v6}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1362
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_92

    .line 1363
    :cond_bb
    check-cast v3, Ljava/util/List;

    .line 1360
    check-cast v3, Ljava/lang/Iterable;

    .line 1364
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1365
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_ca
    :goto_ca
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 1127
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v0

    if-eqz v5, :cond_ca

    .line 1365
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ca

    .line 1366
    :cond_e4
    check-cast v1, Ljava/util/List;

    .line 1364
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .line 1128
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v10, 0x3e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final stringToHex(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 102
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string p1, "getBytes(...)"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, ""

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    sget-object p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;

    move-object v7, p1

    check-cast v7, Lkotlin/jvm/functions/Function1;

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 136
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_62

    goto :goto_5c

    :sswitch_8
    const-string v0, "longcat"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_5c

    .line 141
    :cond_11
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithLongcat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 136
    :sswitch_16
    const-string v0, "google2"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1f

    goto :goto_5c

    .line 138
    :cond_1f
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 136
    :sswitch_24
    const-string v0, "bing"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2d

    goto :goto_5c

    .line 140
    :cond_2d
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithBing(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 136
    :sswitch_32
    const-string v0, "yandex"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    goto :goto_5c

    .line 142
    :cond_3b
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithYandex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 136
    :sswitch_40
    const-string v0, "google"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_49

    goto :goto_5c

    .line 137
    :cond_49
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 136
    :sswitch_4e
    const-string v0, "gemini"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_57

    goto :goto_5c

    .line 139
    :cond_57
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_60

    .line 143
    :goto_5c
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_60
    return-object p1

    nop

    :sswitch_data_62
    .sparse-switch
        -0x4a7a6dcb -> :sswitch_4e
        -0x49eca1c7 -> :sswitch_40
        -0x2bfb300f -> :sswitch_32
        0x2e2440 -> :sswitch_24
        0xc586919 -> :sswitch_16
        0x14c957da -> :sswitch_8
    .end sparse-switch
.end method

.method private final translateSingleTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 147
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 148
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_11

    goto :goto_12

    :cond_11
    move-object p1, v0

    :goto_12
    return-object p1
.end method

.method private final translateTitles(Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 152
    const-string v0, "application/json+protobuf"

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 154
    :cond_d
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[\\u4e00-\\u9fff]"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 155
    move-object v2, p1

    check-cast v2, Ljava/lang/Iterable;

    .line 1241
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_26

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_26

    goto/16 :goto_127

    .line 1242
    :cond_26
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 155
    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 159
    :try_start_3e
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v1

    .line 160
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v2

    .line 161
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v3

    .line 162
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v1

    .line 163
    move-object v4, p1

    check-cast v4, Ljava/lang/Iterable;

    .line 1244
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_57
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_67

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 163
    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    goto :goto_57

    .line 162
    :cond_67
    check-cast v1, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 165
    const-string v1, "zh-CN"

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 166
    const-string v1, "en"

    invoke-virtual {v3, v1}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 161
    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 168
    const-string v1, "te"

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 172
    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 171
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v3, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "writeValueAsString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    sget-object v3, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v3, v0}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    .line 174
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 175
    const-string v3, "https://translate-pa.googleapis.com/v1/translateHtml"

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 176
    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 177
    const-string v2, "Content-Type"

    invoke-virtual {v1, v2, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 178
    const-string v1, "x-goog-api-key"

    const-string v2, "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520"

    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 181
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_d3

    return-object p1

    .line 188
    :cond_d3
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 189
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v1

    if-eqz v1, :cond_127

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->size()I

    move-result v1

    if-lez v1, :cond_127

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v2

    if-eqz v2, :cond_127

    .line 190
    invoke-virtual {v0, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 191
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 192
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1246
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_104
    :goto_104
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_126

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 193
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_104

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 194
    invoke-static {v3, v1}, Lorg/jsoup/parser/Parser;->unescapeEntities(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "unescapeEntities(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_125
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_125} :catch_127

    goto :goto_104

    :cond_126
    move-object p1, v2

    :catch_127
    :cond_127
    :goto_127
    return-object p1
.end method

.method private final translateWithBing(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 370
    const-string v0, "\n"

    .line 372
    :try_start_2
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 373
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 374
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 375
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1278
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 375
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "asText(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 377
    :cond_37
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/16 v12, 0x3e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_49} :catch_4a

    goto :goto_4b

    :catch_4a
    move-object v1, p1

    .line 382
    :goto_4b
    :try_start_4b
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 384
    :cond_59
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v2

    .line 385
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v3

    .line 386
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v2

    .line 387
    const-string v4, "Text"

    invoke-virtual {v2, v4, v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 386
    check-cast v2, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v3, v2}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 392
    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 391
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "writeValueAsString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 392
    sget-object v3, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v4, "application/json"

    invoke-virtual {v3, v4}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v1

    .line 394
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 395
    const-string v3, "https://api.cognitive.microsofttranslator.com/translate?from=&to=en&api-version=3.0&textType=html&includeSentenceLength=true"

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 396
    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 397
    const-string v2, "Content-Type"

    const-string v3, "application/json; charset=utf-8"

    invoke-virtual {v1, v2, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 398
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 400
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 401
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2

    .line 403
    invoke-virtual {v1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    if-nez v1, :cond_c4

    .line 404
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 407
    :cond_c4
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 408
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v2

    if-nez v2, :cond_d5

    .line 409
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d5
    const/4 v2, 0x0

    .line 412
    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_f7

    const-string v3, "translations"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_f7

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_f7

    const-string v3, "text"

    invoke-virtual {v1, v3}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_f7

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    goto :goto_f8

    :cond_f7
    const/4 v1, 0x0

    :goto_f8
    if-eqz v1, :cond_177

    .line 414
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    aput-object v0, v4, v2

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_177

    check-cast v2, Ljava/lang/Iterable;

    .line 1280
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1281
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_133

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1282
    check-cast v4, Ljava/lang/String;

    .line 415
    invoke-direct {p0, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1282
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_11f

    .line 1283
    :cond_133
    check-cast v3, Ljava/util/List;

    .line 415
    check-cast v3, Ljava/lang/Iterable;

    .line 1284
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1285
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_142
    :goto_142
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 416
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v1

    if-eqz v5, :cond_142

    .line 1285
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_142

    .line 1286
    :cond_15c
    check-cast v2, Ljava/util/List;

    .line 416
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 417
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_177

    goto :goto_17b

    .line 418
    :cond_177
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_17b
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_17b} :catch_17c

    :goto_17b
    return-object v0

    .line 420
    :catch_17c
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 207
    const-string v0, "application/json+protobuf"

    const-string v1, "\n"

    const/4 v2, 0x0

    .line 209
    :try_start_5
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v3, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    .line 210
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 211
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v5

    if-eqz v5, :cond_74

    .line 212
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Iterable;

    .line 1248
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_74

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 212
    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v5

    const-string v6, "asText(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_39} :catch_3a

    goto :goto_21

    .line 216
    :catch_3a
    :try_start_3a
    move-object v7, p1

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    new-array v8, v3, [Ljava/lang/String;

    aput-object v1, v8, v2

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 1250
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1251
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_57
    :goto_57
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/String;

    .line 216
    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    xor-int/2addr v7, v3

    if-eqz v7, :cond_57

    .line 1251
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 1252
    :cond_71
    move-object v4, v5

    check-cast v4, Ljava/util/List;

    .line 219
    :cond_74
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7f

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 221
    :cond_7f
    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v3

    .line 222
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v5

    .line 223
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v6

    .line 224
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v3

    .line 225
    check-cast v4, Ljava/lang/Iterable;

    .line 1253
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_97
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 225
    invoke-virtual {v3, v7}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    goto :goto_97

    .line 224
    :cond_a7
    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v6, v3}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 227
    const-string v3, "zh-CN"

    invoke-virtual {v6, v3}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 228
    const-string v3, "en"

    invoke-virtual {v6, v3}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 223
    check-cast v6, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v5, v6}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 230
    const-string v3, "te"

    invoke-virtual {v5, v3}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 234
    sget-object v3, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 233
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "writeValueAsString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    sget-object v5, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v5, v0}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v3

    .line 236
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 237
    const-string v5, "https://translate-pa.googleapis.com/v1/translateHtml"

    invoke-virtual {v4, v5}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 238
    invoke-virtual {v4, v3}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v3

    .line 239
    const-string v4, "Content-Type"

    invoke-virtual {v3, v4, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 240
    const-string v3, "x-goog-api-key"

    const-string v4, "AIzaSyATBXajvzQLTDHEQbcpq0Ihe0vWDHmO520"

    invoke-virtual {v0, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 243
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v3

    invoke-virtual {v3, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 244
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v3

    .line 246
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0

    if-nez v0, :cond_117

    .line 247
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 250
    :cond_117
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v0, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v3

    if-eqz v3, :cond_17b

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->size()I

    move-result v3

    if-lez v3, :cond_17b

    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v3

    if-eqz v3, :cond_17b

    .line 252
    invoke-virtual {v0, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    .line 253
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 254
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 1255
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_147
    :goto_147
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_164

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 255
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_147

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 256
    invoke-direct {p0, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_147

    .line 259
    :cond_164
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 262
    :cond_17b
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_17f
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_17f} :catch_180

    return-object p1

    .line 264
    :catch_180
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateWithGoogle2(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 269
    const-string v0, "\n"

    .line 271
    :try_start_2
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 272
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 273
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 274
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1257
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 274
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "asText(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 276
    :cond_37
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/16 v12, 0x3e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_49} :catch_4a

    goto :goto_4b

    :catch_4a
    move-object v1, p1

    .line 281
    :goto_4b
    :try_start_4b
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 283
    :cond_59
    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://translate.google.com/translate_a/t?client=te&format=html&v=1.0&sl=zh-CN&tl=en&query.display_language=en-US&data_types=TRANSLATION&data_types=1&key=AIzaSyDLEeFI5OtFBwYBIoK_jj5m32rZK5CkCXA&query.text="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 288
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 289
    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 290
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v1

    .line 291
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 293
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 294
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1

    .line 296
    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 297
    const-string v2, "translation"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_aa

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    goto :goto_ab

    :cond_aa
    const/4 v1, 0x0

    :goto_ab
    if-eqz v1, :cond_12b

    .line 299
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_12b

    check-cast v2, Ljava/lang/Iterable;

    .line 1259
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1260
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1261
    check-cast v4, Ljava/lang/String;

    .line 300
    invoke-direct {p0, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1261
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 1262
    :cond_e7
    check-cast v3, Ljava/util/List;

    .line 300
    check-cast v3, Ljava/lang/Iterable;

    .line 1263
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1264
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f6
    :goto_f6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_110

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 301
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v1

    if-eqz v5, :cond_f6

    .line 1264
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    .line 1265
    :cond_110
    check-cast v2, Ljava/util/List;

    .line 301
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 302
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12b

    goto :goto_12f

    .line 303
    :cond_12b
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_12f
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_12f} :catch_130

    :goto_12f
    return-object v0

    .line 305
    :catch_130
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateWithLongcat(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 310
    const-string v0, "content"

    const-string v1, "\n"

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 312
    :try_start_6
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v4, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    .line 313
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 314
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v6

    if-eqz v6, :cond_73

    .line 315
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/Iterable;

    .line 1266
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_73

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 315
    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6

    const-string v7, "asText(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_3a} :catch_3b

    goto :goto_22

    .line 319
    :catch_3b
    :try_start_3b
    move-object v8, p1

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v3, [Ljava/lang/String;

    aput-object v1, v9, v2

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 1268
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1269
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_57
    :goto_57
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_71

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/String;

    .line 319
    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    xor-int/2addr v7, v3

    if-eqz v7, :cond_57

    .line 1269
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_57

    .line 1270
    :cond_71
    check-cast v5, Ljava/util/List;

    .line 322
    :cond_73
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7e

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 324
    :cond_7e
    move-object v4, v5

    check-cast v4, Ljava/lang/Iterable;

    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const/16 v11, 0x3e

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 325
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "You are a translator. Translate the following text into English. Requirements: accurate translation, natural flow, preserve the original style. Translate names and proper nouns. Do not omit any sentence or add extra commentary. Keep line breaks, and the number of output lines must equal the number of input lines.\n\nSource:\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 327
    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->getNodeFactory()Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;

    move-result-object v5

    .line 328
    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v6

    .line 329
    const-string v7, "model"

    const-string v8, "LongCat-Flash-Chat"

    invoke-virtual {v6, v7, v8}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 330
    const-string v7, "temperature"

    const-wide v8, 0x3fc999999999999aL    # 0.2

    invoke-virtual {v6, v7, v8, v9}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;D)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 331
    const-string v7, "messages"

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->arrayNode()Lcom/fasterxml/jackson/databind/node/ArrayNode;

    move-result-object v8

    .line 332
    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/node/JsonNodeFactory;->objectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v5

    .line 333
    const-string v9, "role"

    const-string v10, "user"

    invoke-virtual {v5, v9, v10}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 334
    invoke-virtual {v5, v0, v4}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 332
    check-cast v5, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v8, v5}, Lcom/fasterxml/jackson/databind/node/ArrayNode;->add(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/node/ArrayNode;

    .line 336
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 331
    check-cast v8, Lcom/fasterxml/jackson/databind/JsonNode;

    invoke-virtual {v6, v7, v8}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->set(Ljava/lang/String;Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/fasterxml/jackson/databind/JsonNode;

    .line 340
    sget-object v4, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 339
    iget-object v5, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v5, v6}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "writeValueAsString(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 340
    sget-object v6, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v7, "application/json"

    invoke-virtual {v6, v7}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v4

    .line 342
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    .line 343
    const-string v6, "https://api.longcat.chat/openai/v1/chat/completions"

    invoke-virtual {v5, v6}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 344
    invoke-virtual {v5, v4}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 345
    const-string v5, "Authorization"

    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getLongcatApiKey()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Bearer "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 346
    invoke-virtual {v4}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v4

    .line 348
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v5

    invoke-virtual {v5, v4}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v4

    invoke-interface {v4}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v4

    .line 349
    invoke-virtual {v4}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v5

    .line 351
    invoke-virtual {v4}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-nez v4, :cond_146

    .line 352
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 355
    :cond_146
    iget-object v4, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    .line 356
    const-string v5, "choices"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_16d

    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(I)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_16d

    const-string v5, "message"

    invoke-virtual {v4, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_16d

    invoke-virtual {v4, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0

    if-eqz v0, :cond_16d

    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0

    goto :goto_16e

    :cond_16d
    const/4 v0, 0x0

    .line 358
    :goto_16e
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    if-eqz v4, :cond_1fd

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_17b

    goto/16 :goto_1fd

    .line 360
    :cond_17b
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    new-array v6, v3, [Ljava/lang/String;

    aput-object v1, v6, v2

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1271
    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1272
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1bb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1273
    check-cast v4, Ljava/lang/String;

    .line 361
    invoke-direct {p0, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1273
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_19d

    .line 1274
    :cond_1bb
    check-cast v2, Ljava/util/List;

    .line 1271
    check-cast v2, Ljava/lang/Iterable;

    .line 1275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 1276
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1ca
    :goto_1ca
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1e4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 362
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v3

    if-eqz v5, :cond_1ca

    .line 1276
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1ca

    .line 1277
    :cond_1e4
    check-cast v0, Ljava/util/List;

    .line 1275
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .line 363
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/functions/Function1;

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 358
    :cond_1fd
    :goto_1fd
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_201
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_201} :catch_202

    return-object p1

    .line 365
    :catch_202
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final translateWithYandex(Ljava/lang/String;)Ljava/lang/String;
    .registers 16

    .line 425
    const-string v0, "\n"

    .line 427
    :try_start_2
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, p1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 428
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 429
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v3

    if-eqz v3, :cond_37

    .line 430
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 1287
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 430
    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "asText(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 432
    :cond_37
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    const/16 v12, 0x3e

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_49} :catch_4a

    goto :goto_4b

    :catch_4a
    move-object v1, p1

    .line 437
    :goto_4b
    :try_start_4b
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 439
    :cond_59
    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 440
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 441
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://translate.yandex.net/api/v1/tr.json/translate?lang=zh-en&text="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "&format=html"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 442
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v1

    .line 443
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 445
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getClient()Lokhttp3/OkHttpClient;

    move-result-object v2

    invoke-virtual {v2, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 446
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v2

    .line 448
    invoke-virtual {v1}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    if-nez v1, :cond_a8

    .line 449
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 452
    :cond_a8
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 453
    const-string v2, "text"

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 455
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x1

    if-eqz v1, :cond_ef

    .line 456
    check-cast v1, Ljava/lang/Iterable;

    .line 1289
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c4
    :goto_c4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ef

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/fasterxml/jackson/databind/JsonNode;

    .line 457
    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_c4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 458
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    new-array v6, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v0, v6, v4

    const/4 v9, 0x6

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_c4

    .line 462
    :cond_ef
    check-cast v2, Ljava/lang/Iterable;

    .line 1291
    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1292
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_102
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_116

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1293
    check-cast v4, Ljava/lang/String;

    .line 462
    invoke-direct {p0, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1293
    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_102

    .line 1294
    :cond_116
    check-cast v1, Ljava/util/List;

    .line 462
    check-cast v1, Ljava/lang/Iterable;

    .line 1295
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1296
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_125
    :goto_125
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_13f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .line 463
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v3

    if-eqz v5, :cond_125

    .line 1296
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_125

    .line 1297
    :cond_13f
    check-cast v2, Ljava/util/List;

    .line 463
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .line 464
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;

    move-object v9, v0

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_15d

    .line 465
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_15d
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_15d} :catch_15e

    :cond_15d
    return-object v0

    .line 467
    :catch_15e
    invoke-direct {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getHasMainPage()Z
    .registers 2

    .line 22
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->hasMainPage:Z

    return v0
.end method

.method public getIconBackgroundId()Ljava/lang/Integer;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->iconBackgroundId:Ljava/lang/Integer;

    return-object v0
.end method

.method public getIconFullScreen()Z
    .registers 2

    .line 25
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->iconFullScreen:Z

    return v0
.end method

.method public getIconId()Ljava/lang/Integer;
    .registers 2

    .line 23
    iget v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->iconId:I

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

    .line 43
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mainCategories:Ljava/util/List;

    return-object v0
.end method

.method public getMainUrl()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mainUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->name:Ljava/lang/String;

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

    .line 45
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->orderBys:Ljava/util/List;

    return-object v0
.end method

.method public load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 59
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 883
    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    const-string v5, "Chapter "

    const-string v15, "name"

    const-string v13, "title"

    const-string v14, "UTF-8"

    const-string v12, "enc"

    const-string v11, "iv"

    const-string v10, "/book/"

    const/4 v7, 0x4

    const/4 v8, 0x3

    move-object/from16 p2, v15

    const-string v15, "chapters"

    move-object/from16 v16, v15

    const-string v15, "data"

    move-object/from16 v17, v15

    const-string v15, "/garden/"

    move-object/from16 v18, v13

    const-string v13, "/"

    const/4 v9, 0x2

    move-object/from16 v20, v12

    const/4 v12, 0x0

    move-object/from16 v21, v11

    const/4 v11, 0x1

    move-object/from16 v22, v10

    const/4 v10, 0x0

    if-eqz v4, :cond_104

    if-eq v4, v11, :cond_e9

    if-eq v4, v9, :cond_d0

    const/4 v1, 0x5

    if-eq v4, v8, :cond_9d

    if-eq v4, v7, :cond_6b

    if-ne v4, v1, :cond_63

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7b4

    :cond_63
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6b
    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/util/List;

    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    iget-object v9, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v14, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    :try_start_7f
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_82} :catch_9a

    move-object/from16 v46, p2

    move-object v0, v5

    move/from16 v26, v11

    move-object/from16 v48, v13

    move-object/from16 v50, v16

    move-object/from16 v51, v17

    move-object/from16 v47, v18

    move-object/from16 v52, v20

    move-object/from16 v53, v21

    move-object/from16 v49, v22

    move-object v13, v6

    move/from16 v21, v12

    goto/16 :goto_51f

    :catch_9a
    move-object v13, v6

    goto/16 :goto_77e

    :cond_9d
    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    :try_start_b5
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_b8} :catch_44a

    move-object/from16 v40, p2

    move-object/from16 v44, v5

    move-object/from16 v39, v13

    move-object/from16 v38, v14

    move-object/from16 v43, v15

    move-object/from16 v41, v16

    move-object/from16 v42, v17

    move-object/from16 v37, v18

    move-object/from16 v36, v20

    move-object/from16 v33, v21

    move/from16 v21, v12

    goto/16 :goto_22b

    :cond_d0
    iget-boolean v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->Z$0:Z

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v19, v7

    move v7, v1

    move-object v1, v11

    move-object v11, v4

    const/4 v4, 0x5

    goto/16 :goto_152

    :cond_e9
    iget-boolean v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->Z$0:Z

    iget-object v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v19, v11

    move-object v11, v4

    const/4 v4, 0x5

    move-object/from16 v55, v7

    move v7, v1

    move-object/from16 v1, v55

    goto :goto_135

    :cond_104
    const/4 v4, 0x5

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 884
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v10, v9, v10}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 885
    move-object v7, v2

    check-cast v7, Ljava/lang/CharSequence;

    move-object v11, v15

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v12, v9, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_13a

    .line 888
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-boolean v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->Z$0:Z

    const/4 v11, 0x1

    iput v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    invoke-direct {v0, v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchGardenMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v6, :cond_12e

    return-object v6

    :cond_12e
    move-object/from16 v19, v0

    move-object/from16 v55, v11

    move-object v11, v2

    move-object/from16 v2, v55

    :goto_135
    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    :goto_137
    move-object/from16 v10, v19

    goto :goto_155

    .line 890
    :cond_13a
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-boolean v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->Z$0:Z

    iput v9, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    invoke-direct {v0, v1, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchRegularMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v6, :cond_14b

    return-object v6

    :cond_14b
    move-object/from16 v19, v0

    move-object/from16 v55, v11

    move-object v11, v2

    move-object/from16 v2, v55

    .line 883
    :goto_152
    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    goto :goto_137

    .line 893
    :goto_155
    new-instance v25, Ljava/util/ArrayList;

    invoke-direct/range {v25 .. v25}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v8, v25

    check-cast v8, Ljava/util/List;

    if-eqz v7, :cond_451

    .line 897
    :try_start_160
    move-object v7, v15

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v11, v7}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v27, v7

    check-cast v27, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    new-array v11, v7, [Ljava/lang/String;

    aput-object v13, v11, v12

    const/16 v31, 0x6

    const/16 v32, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v28, v11

    invoke-static/range {v27 .. v32}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 898
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11

    if-lt v11, v9, :cond_43c

    const/4 v11, 0x1

    .line 899
    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 900
    invoke-direct {v10, v9}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->hexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 901
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v10, v7, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->resolveGardenSource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 903
    iget-object v11, v10, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->gardenApiBase:Ljava/lang/String;

    invoke-static {v4, v14}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/source/"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/chapters?url="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 904
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-direct {v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v27

    iput-object v10, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v8, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v9, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v11, 0x3

    iput v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I
    :try_end_1d7
    .catch Ljava/lang/Exception; {:try_start_160 .. :try_end_1d7} :catch_443

    const/4 v11, 0x0

    move-object/from16 v26, v7

    move-object v7, v11

    move-object v12, v8

    move-object v8, v11

    move-object/from16 v23, v9

    move-object v9, v11

    const/4 v11, 0x0

    move-object/from16 p1, v10

    move v10, v11

    move-object/from16 v33, v21

    const/16 v19, 0x0

    move-object/from16 v35, v12

    move-object/from16 v36, v20

    const/16 v21, 0x0

    move-object/from16 v12, v19

    const-wide/16 v19, 0x0

    move-object/from16 v39, v13

    move-object/from16 v38, v14

    move-object/from16 v37, v18

    move-wide/from16 v13, v19

    const/16 v18, 0x0

    move-object/from16 v40, p2

    move-object/from16 v43, v15

    move-object/from16 v41, v16

    move-object/from16 v42, v17

    move-object/from16 v15, v18

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v44, v5

    move-object/from16 v5, v24

    move-object/from16 v45, v6

    move-object/from16 v6, v27

    move-object/from16 v18, v3

    :try_start_218
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_21c
    .catch Ljava/lang/Exception; {:try_start_218 .. :try_end_21c} :catch_434

    move-object/from16 v6, v45

    if-ne v4, v6, :cond_221

    return-object v6

    :cond_221
    move-object/from16 v11, p1

    move-object v9, v2

    move-object v2, v4

    move-object/from16 v7, v23

    move-object/from16 v4, v26

    move-object/from16 v8, v35

    .line 883
    :goto_22b
    :try_start_22b
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 905
    iget-object v5, v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    move-object/from16 v5, v33

    .line 906
    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5
    :try_end_23d
    .catch Ljava/lang/Exception; {:try_start_22b .. :try_end_23d} :catch_42f

    if-eqz v5, :cond_246

    :try_start_23f
    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v10
    :try_end_243
    .catch Ljava/lang/Exception; {:try_start_23f .. :try_end_243} :catch_44a

    move-object/from16 v15, v36

    goto :goto_249

    :cond_246
    move-object/from16 v15, v36

    const/4 v10, 0x0

    .line 907
    :goto_249
    :try_start_249
    invoke-virtual {v2, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2
    :try_end_24d
    .catch Ljava/lang/Exception; {:try_start_249 .. :try_end_24d} :catch_42f

    if-eqz v2, :cond_254

    :try_start_24f
    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2
    :try_end_253
    .catch Ljava/lang/Exception; {:try_start_24f .. :try_end_253} :catch_44a

    goto :goto_255

    :cond_254
    const/4 v2, 0x0

    :goto_255
    if-eqz v10, :cond_422

    if-eqz v2, :cond_422

    .line 910
    :try_start_259
    invoke-direct {v11, v10, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 911
    iget-object v5, v11, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v5, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 913
    const-string v5, "success"

    invoke-virtual {v2, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5

    if-eqz v5, :cond_422

    invoke-virtual {v5}, Lcom/fasterxml/jackson/databind/JsonNode;->asBoolean()Z

    move-result v5

    const/4 v13, 0x1

    if-ne v5, v13, :cond_422

    move-object/from16 v14, v42

    .line 914
    invoke-virtual {v2, v14}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5
    :try_end_278
    .catch Ljava/lang/Exception; {:try_start_259 .. :try_end_278} :catch_42f

    if-nez v5, :cond_280

    move-object/from16 v12, v41

    :try_start_27c
    invoke-virtual {v2, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v5
    :try_end_280
    .catch Ljava/lang/Exception; {:try_start_27c .. :try_end_280} :catch_44a

    .line 915
    :cond_280
    :try_start_280
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 916
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/List;

    if-eqz v5, :cond_383

    .line 918
    check-cast v5, Ljava/lang/Iterable;

    .line 1339
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v12, v21

    :goto_298
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_37c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14
    :try_end_2a2
    .catch Ljava/lang/Exception; {:try_start_280 .. :try_end_2a2} :catch_42f

    add-int/lit8 v15, v12, 0x1

    if-gez v12, :cond_2a9

    :try_start_2a6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
    :try_end_2a9
    .catch Ljava/lang/Exception; {:try_start_2a6 .. :try_end_2a9} :catch_44a

    :cond_2a9
    :try_start_2a9
    check-cast v14, Lcom/fasterxml/jackson/databind/JsonNode;
    :try_end_2ab
    .catch Ljava/lang/Exception; {:try_start_2a9 .. :try_end_2ab} :catch_42f

    move-object/from16 p1, v9

    move-object/from16 v9, v40

    .line 919
    :try_start_2af
    invoke-virtual {v14, v9}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v16
    :try_end_2b3
    .catch Ljava/lang/Exception; {:try_start_2af .. :try_end_2b3} :catch_376

    if-eqz v16, :cond_2c3

    :try_start_2b5
    invoke-virtual/range {v16 .. v16}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v16
    :try_end_2b9
    .catch Ljava/lang/Exception; {:try_start_2b5 .. :try_end_2b9} :catch_378

    if-nez v16, :cond_2bc

    goto :goto_2c3

    :cond_2bc
    move-object/from16 v40, v9

    move-object/from16 v13, v16

    move-object/from16 v9, v44

    goto :goto_2f2

    :cond_2c3
    :goto_2c3
    move-object/from16 v40, v9

    move-object/from16 v9, v37

    .line 920
    :try_start_2c7
    invoke-virtual {v14, v9}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v16
    :try_end_2cb
    .catch Ljava/lang/Exception; {:try_start_2c7 .. :try_end_2cb} :catch_376

    if-eqz v16, :cond_2d2

    :try_start_2cd
    invoke-virtual/range {v16 .. v16}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v16

    goto :goto_2d4

    :cond_2d2
    const/16 v16, 0x0

    :goto_2d4
    if-nez v16, :cond_2ec

    .line 921
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v37, v9

    move-object/from16 v9, v44

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16
    :try_end_2eb
    .catch Ljava/lang/Exception; {:try_start_2cd .. :try_end_2eb} :catch_378

    goto :goto_2f0

    :cond_2ec
    move-object/from16 v37, v9

    move-object/from16 v9, v44

    :goto_2f0
    move-object/from16 v13, v16

    .line 922
    :goto_2f2
    :try_start_2f2
    invoke-direct {v11, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 923
    const-string v0, "url"

    invoke-virtual {v14, v0}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v0
    :try_end_2fc
    .catch Ljava/lang/Exception; {:try_start_2f2 .. :try_end_2fc} :catch_376

    if-eqz v0, :cond_303

    :try_start_2fe
    invoke-virtual {v0}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v0
    :try_end_302
    .catch Ljava/lang/Exception; {:try_start_2fe .. :try_end_302} :catch_378

    goto :goto_304

    :cond_303
    const/4 v0, 0x0

    :goto_304
    if-nez v0, :cond_311

    move-object/from16 p2, v1

    move-object/from16 v16, v5

    move-object/from16 v44, v9

    move-object/from16 v9, v39

    move-object/from16 v5, v43

    goto :goto_366

    :cond_311
    :try_start_311
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 925
    new-instance v14, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    invoke-direct {v14}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;-><init>()V
    :try_end_319
    .catch Ljava/lang/Exception; {:try_start_311 .. :try_end_319} :catch_376

    move-object/from16 p2, v1

    move-object/from16 v1, v38

    .line 926
    :try_start_31d
    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v38, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v5

    move-object/from16 v5, v43

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v44, v9

    move-object/from16 v9, v39

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setUrl(Ljava/lang/String;)V

    .line 927
    invoke-virtual {v14, v13}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setName(Ljava/lang/String;)V

    int-to-float v0, v15

    .line 928
    invoke-virtual {v14, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setChapter_number(F)V

    .line 925
    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 930
    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_366
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v43, v5

    move-object/from16 v39, v9

    move v12, v15

    move-object/from16 v5, v16

    const/4 v13, 0x1

    move-object/from16 v9, p1

    goto/16 :goto_298

    :catch_376
    move-object/from16 p2, v1

    :catch_378
    move-object/from16 v9, p1

    goto/16 :goto_44a

    :cond_37c
    move-object/from16 p2, v1

    move-object/from16 p1, v9

    .line 1340
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_387

    :cond_383
    move-object/from16 p2, v1

    move-object/from16 p1, v9

    .line 933
    :goto_387
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_3ea

    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    .line 1341
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_3a3

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3a3

    goto :goto_3ea

    .line 1342
    :cond_3a3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3ea

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 933
    invoke-direct {v11, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->needsTranslation(Ljava/lang/String;)Z

    move-result v1
    :try_end_3b7
    .catch Ljava/lang/Exception; {:try_start_31d .. :try_end_3b7} :catch_41d

    if-eqz v1, :cond_3a7

    .line 935
    :try_start_3b9
    invoke-direct {v11, v10}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 936
    move-object v1, v2

    check-cast v1, Ljava/lang/Iterable;

    .line 1345
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move/from16 v12, v21

    :goto_3c6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3ea

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v12, 0x1

    if-gez v12, :cond_3d7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_3d7
    check-cast v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    .line 937
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v12, v7, :cond_3e8

    .line 938
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v4, v7}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setName(Ljava/lang/String;)V
    :try_end_3e8
    .catch Ljava/lang/Exception; {:try_start_3b9 .. :try_end_3e8} :catch_3ea

    :cond_3e8
    move v12, v5

    goto :goto_3c6

    .line 946
    :catch_3ea
    :cond_3ea
    :goto_3ea
    :try_start_3ea
    check-cast v2, Ljava/lang/Iterable;

    .line 1347
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3f0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_426

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    .line 947
    move-object v12, v11

    check-cast v12, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->getName()Ljava/lang/String;

    move-result-object v13

    move-object v2, v11

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0xc

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v12 .. v18}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_41c
    .catch Ljava/lang/Exception; {:try_start_3ea .. :try_end_41c} :catch_41d

    goto :goto_3f0

    :catch_41d
    move-object/from16 v9, p1

    move-object/from16 v1, p2

    goto :goto_44a

    :cond_422
    move-object/from16 p2, v1

    move-object/from16 p1, v9

    :cond_426
    move-object/from16 v2, p1

    move-object v13, v6

    move-object v7, v8

    move-object v10, v11

    move-object/from16 v6, p2

    goto/16 :goto_781

    :catch_42f
    move-object/from16 p2, v1

    move-object/from16 p1, v9

    goto :goto_44a

    :catch_434
    move-object/from16 v6, v45

    move-object/from16 v11, p1

    move-object v9, v2

    move-object/from16 v8, v35

    goto :goto_44a

    :cond_43c
    move-object v13, v6

    move-object/from16 v22, v8

    move-object/from16 v24, v10

    goto/16 :goto_76d

    :catch_443
    move-object/from16 v35, v8

    move-object/from16 p1, v10

    move-object/from16 v11, p1

    move-object v9, v2

    :catch_44a
    :goto_44a
    move-object v13, v6

    move-object v7, v8

    move-object v2, v9

    move-object v10, v11

    move-object v6, v1

    goto/16 :goto_781

    :cond_451
    move-object/from16 v40, p2

    move-object/from16 v44, v5

    move-object/from16 v35, v8

    move-object/from16 p1, v10

    move-object v9, v13

    move-object/from16 v14, v17

    move-object/from16 v37, v18

    move-object/from16 v15, v20

    move-object/from16 v5, v21

    move/from16 v21, v12

    move-object/from16 v12, v16

    .line 957
    :try_start_466
    move-object/from16 v10, v22

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v11, v10}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    aput-object v9, v4, v21

    const/16 v29, 0x6

    const/16 v30, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v26, v4

    invoke-static/range {v25 .. v30}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 958
    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_768

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_498

    goto/16 :goto_768

    .line 959
    :cond_498
    invoke-virtual/range {p1 .. p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/catalog/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 960
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v23

    invoke-direct/range {p1 .. p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v25
    :try_end_4bb
    .catch Ljava/lang/Exception; {:try_start_466 .. :try_end_4bb} :catch_773

    move-object/from16 v13, p1

    :try_start_4bd
    iput-object v13, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;
    :try_end_4c3
    .catch Ljava/lang/Exception; {:try_start_4bd .. :try_end_4c3} :catch_762

    move-object/from16 v11, v35

    :try_start_4c5
    iput-object v11, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$4:Ljava/lang/Object;

    const/4 v7, 0x4

    iput v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I
    :try_end_4cc
    .catch Ljava/lang/Exception; {:try_start_4c5 .. :try_end_4cc} :catch_75d

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object/from16 v48, v9

    move-object/from16 v47, v37

    move-object/from16 v46, v40

    move-object/from16 v0, v44

    move-object v9, v10

    const/4 v10, 0x0

    move-object/from16 v49, v22

    const/16 v16, 0x0

    move-object/from16 v22, v11

    move/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v50, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v24, v13

    move-object/from16 v51, v14

    const/16 v26, 0x1

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v52, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v27, v4

    move-object/from16 v4, v23

    move-object/from16 v53, v5

    move-object/from16 v5, v18

    move-object/from16 v54, v6

    move-object/from16 v6, v25

    move-object/from16 v18, v3

    :try_start_50d
    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_511
    .catch Ljava/lang/Exception; {:try_start_50d .. :try_end_511} :catch_75a

    move-object/from16 v13, v54

    if-ne v4, v13, :cond_516

    return-object v13

    :cond_516
    move-object v9, v1

    move-object v8, v2

    move-object v2, v4

    move-object/from16 v7, v22

    move-object/from16 v14, v24

    move-object/from16 v4, v27

    .line 883
    :goto_51f
    :try_start_51f
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 961
    iget-object v1, v14, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v10

    .line 964
    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v1

    if-eqz v1, :cond_532

    goto :goto_58d

    .line 966
    :cond_532
    invoke-virtual {v10}, Lcom/fasterxml/jackson/databind/JsonNode;->isObject()Z

    move-result v1
    :try_end_536
    .catch Ljava/lang/Exception; {:try_start_51f .. :try_end_536} :catch_757

    if-eqz v1, :cond_58c

    move-object/from16 v1, v53

    .line 967
    :try_start_53a
    invoke-virtual {v10, v1}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-eqz v1, :cond_547

    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, v52

    goto :goto_54a

    :cond_547
    move-object/from16 v2, v52

    const/4 v1, 0x0

    .line 968
    :goto_54a
    invoke-virtual {v10, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-eqz v2, :cond_555

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v2

    goto :goto_556

    :cond_555
    const/4 v2, 0x0

    :goto_556
    if-eqz v1, :cond_57d

    if-eqz v2, :cond_57d

    .line 970
    invoke-direct {v14, v1, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 971
    iget-object v2, v14, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2, v1}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    .line 972
    invoke-virtual {v1}, Lcom/fasterxml/jackson/databind/JsonNode;->isArray()Z

    move-result v2

    if-eqz v2, :cond_56c

    :cond_56a
    :goto_56a
    move-object v10, v1

    goto :goto_58d

    :cond_56c
    move-object/from16 v2, v51

    invoke-virtual {v1, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    if-nez v2, :cond_57b

    move-object/from16 v5, v50

    invoke-virtual {v1, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    goto :goto_56a

    :cond_57b
    move-object v10, v2

    goto :goto_58d

    :cond_57d
    move-object/from16 v5, v50

    move-object/from16 v2, v51

    .line 974
    invoke-virtual {v10, v2}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1

    if-nez v1, :cond_56a

    invoke-virtual {v10, v5}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v1
    :try_end_58b
    .catch Ljava/lang/Exception; {:try_start_53a .. :try_end_58b} :catch_77e

    goto :goto_56a

    :cond_58c
    const/4 v10, 0x0

    .line 978
    :goto_58d
    :try_start_58d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 979
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    if-eqz v10, :cond_6b8

    .line 981
    check-cast v10, Ljava/lang/Iterable;

    .line 1350
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move/from16 v12, v21

    :goto_5a5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6b3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6
    :try_end_5af
    .catch Ljava/lang/Exception; {:try_start_58d .. :try_end_5af} :catch_757

    add-int/lit8 v10, v12, 0x1

    if-gez v12, :cond_5b6

    :try_start_5b3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
    :try_end_5b6
    .catch Ljava/lang/Exception; {:try_start_5b3 .. :try_end_5b6} :catch_77e

    :cond_5b6
    :try_start_5b6
    check-cast v6, Lcom/fasterxml/jackson/databind/JsonNode;

    move-object/from16 v11, v47

    .line 982
    invoke-virtual {v6, v11}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v12
    :try_end_5be
    .catch Ljava/lang/Exception; {:try_start_5b6 .. :try_end_5be} :catch_757

    if-eqz v12, :cond_5cc

    :try_start_5c0
    invoke-virtual {v12}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v12
    :try_end_5c4
    .catch Ljava/lang/Exception; {:try_start_5c0 .. :try_end_5c4} :catch_77e

    if-nez v12, :cond_5c7

    goto :goto_5cc

    :cond_5c7
    move-object/from16 v27, v12

    move-object/from16 v12, v46

    goto :goto_5ef

    :cond_5cc
    :goto_5cc
    move-object/from16 v12, v46

    :try_start_5ce
    invoke-virtual {v6, v12}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v15
    :try_end_5d2
    .catch Ljava/lang/Exception; {:try_start_5ce .. :try_end_5d2} :catch_757

    if-eqz v15, :cond_5d9

    :try_start_5d4
    invoke-virtual {v15}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v15

    goto :goto_5da

    :cond_5d9
    const/4 v15, 0x0

    :goto_5da
    if-nez v15, :cond_5ed

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15
    :try_end_5ed
    .catch Ljava/lang/Exception; {:try_start_5d4 .. :try_end_5ed} :catch_77e

    :cond_5ed
    move-object/from16 v27, v15

    .line 983
    :goto_5ef
    :try_start_5ef
    const-string v15, "id"

    invoke-virtual {v6, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v15
    :try_end_5f5
    .catch Ljava/lang/Exception; {:try_start_5ef .. :try_end_5f5} :catch_757

    if-eqz v15, :cond_5fd

    :try_start_5f7
    invoke-virtual {v15}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v15
    :try_end_5fb
    .catch Ljava/lang/Exception; {:try_start_5f7 .. :try_end_5fb} :catch_77e

    if-nez v15, :cond_62c

    .line 984
    :cond_5fd
    :try_start_5fd
    const-string v15, "item_id"

    invoke-virtual {v6, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v15
    :try_end_603
    .catch Ljava/lang/Exception; {:try_start_5fd .. :try_end_603} :catch_757

    if-eqz v15, :cond_60a

    :try_start_605
    invoke-virtual {v15}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v15

    goto :goto_60b

    :cond_60a
    const/4 v15, 0x0

    :goto_60b
    if-nez v15, :cond_62c

    .line 985
    const-string v15, "chapter_id"

    invoke-virtual {v6, v15}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v6

    if-eqz v6, :cond_61a

    invoke-virtual {v6}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v6
    :try_end_619
    .catch Ljava/lang/Exception; {:try_start_605 .. :try_end_619} :catch_77e

    goto :goto_61b

    :cond_61a
    const/4 v6, 0x0

    :goto_61b
    if-nez v6, :cond_62b

    move-object/from16 v44, v0

    move-object/from16 v16, v4

    move-object/from16 p1, v5

    move-object/from16 p2, v8

    move-object/from16 v4, v48

    move-object/from16 v8, v49

    goto/16 :goto_6a0

    :cond_62b
    move-object v15, v6

    .line 989
    :cond_62c
    :try_start_62c
    new-instance v6, Lkotlin/text/Regex;
    :try_end_62e
    .catch Ljava/lang/Exception; {:try_start_62c .. :try_end_62e} :catch_654

    move-object/from16 v44, v0

    :try_start_630
    const-string v0, "\\\\u([0-9a-fA-F]{4})"

    invoke-direct {v6, v0}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 990
    move-object/from16 v0, v27

    check-cast v0, Ljava/lang/CharSequence;

    sget-object v16, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;
    :try_end_63b
    .catch Ljava/lang/Exception; {:try_start_630 .. :try_end_63b} :catch_656

    move-object/from16 p1, v5

    :try_start_63d
    move-object/from16 v5, v16

    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-virtual {v6, v0, v5}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;)Ljava/lang/String;

    move-result-object v33

    .line 994
    const-string v34, "\\/"

    const-string v35, "/"

    const/16 v37, 0x4

    const/16 v38, 0x0

    const/16 v36, 0x0

    invoke-static/range {v33 .. v38}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_653
    .catch Ljava/lang/Exception; {:try_start_63d .. :try_end_653} :catch_658

    goto :goto_666

    :catch_654
    move-object/from16 v44, v0

    :catch_656
    move-object/from16 p1, v5

    .line 996
    :catch_658
    :try_start_658
    const-string v28, "\\/"

    const-string v29, "/"

    const/16 v31, 0x4

    const/16 v32, 0x0

    const/16 v30, 0x0

    invoke-static/range {v27 .. v32}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 998
    :goto_666
    invoke-direct {v14, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->cleanHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1000
    new-instance v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    invoke-direct {v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;-><init>()V

    .line 1001
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_674
    .catch Ljava/lang/Exception; {:try_start_658 .. :try_end_674} :catch_757

    move-object/from16 p2, v8

    move-object/from16 v8, v49

    :try_start_678
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v16, v4

    move-object/from16 v4, v48

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setUrl(Ljava/lang/String;)V

    .line 1002
    invoke-virtual {v5, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setName(Ljava/lang/String;)V

    int-to-float v6, v10

    .line 1003
    invoke-virtual {v5, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setChapter_number(F)V

    .line 1000
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1005
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6a0
    move-object/from16 v5, p1

    move-object/from16 v48, v4

    move-object/from16 v49, v8

    move-object/from16 v47, v11

    move-object/from16 v46, v12

    move-object/from16 v4, v16

    move-object/from16 v0, v44

    move-object/from16 v8, p2

    move v12, v10

    goto/16 :goto_5a5

    :cond_6b3
    move-object/from16 p2, v8

    .line 1351
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_6ba

    :cond_6b8
    move-object/from16 p2, v8

    .line 1008
    :goto_6ba
    move-object v0, v1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_71d

    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 1352
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_6d6

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6d6

    goto :goto_71d

    .line 1353
    :cond_6d6
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6da
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_71d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1008
    invoke-direct {v14, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->needsTranslation(Ljava/lang/String;)Z

    move-result v4
    :try_end_6ea
    .catch Ljava/lang/Exception; {:try_start_678 .. :try_end_6ea} :catch_754

    if-eqz v4, :cond_6da

    .line 1010
    :try_start_6ec
    invoke-direct {v14, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateTitles(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 1011
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .line 1356
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v12, v21

    :goto_6f9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_71d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v12, 0x1

    if-gez v12, :cond_70a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_70a
    check-cast v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    .line 1012
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v12, v6, :cond_71b

    .line 1013
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->setName(Ljava/lang/String;)V
    :try_end_71b
    .catch Ljava/lang/Exception; {:try_start_6ec .. :try_end_71b} :catch_71d

    :cond_71b
    move v12, v5

    goto :goto_6f9

    .line 1021
    :catch_71d
    :cond_71d
    :goto_71d
    :try_start_71d
    check-cast v1, Ljava/lang/Iterable;

    .line 1358
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_723
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_751

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;

    .line 1022
    move-object v15, v14

    check-cast v15, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->getName()Ljava/lang/String;

    move-result-object v16

    move-object v2, v14

    check-cast v2, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0xc

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v15 .. v21}, Lcom/lagradost/quicknovel/MainAPIKt;->newChapterData$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/ChapterData;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_750
    .catch Ljava/lang/Exception; {:try_start_71d .. :try_end_750} :catch_754

    goto :goto_723

    :cond_751
    move-object/from16 v2, p2

    goto :goto_77f

    :catch_754
    move-object/from16 v8, p2

    goto :goto_77e

    :catch_757
    move-object/from16 p2, v8

    goto :goto_77e

    :catch_75a
    move-object/from16 v13, v54

    goto :goto_778

    :catch_75d
    move-object/from16 v22, v11

    move-object/from16 v24, v13

    goto :goto_766

    :catch_762
    move-object/from16 v24, v13

    move-object/from16 v22, v35

    :goto_766
    move-object v13, v6

    goto :goto_778

    :cond_768
    :goto_768
    move-object/from16 v24, p1

    move-object v13, v6

    move-object/from16 v22, v35

    :goto_76d
    move-object v6, v1

    move-object/from16 v7, v22

    move-object/from16 v10, v24

    goto :goto_781

    :catch_773
    move-object/from16 v24, p1

    move-object v13, v6

    move-object/from16 v22, v35

    :goto_778
    move-object v9, v1

    move-object v8, v2

    move-object/from16 v7, v22

    move-object/from16 v14, v24

    :catch_77e
    :goto_77e
    move-object v2, v8

    :goto_77f
    move-object v6, v9

    move-object v10, v14

    .line 1030
    :goto_781
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_789

    const/4 v0, 0x0

    return-object v0

    :cond_789
    const/4 v0, 0x0

    .line 1032
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getTitle()Ljava/lang/String;

    move-result-object v5

    move-object v4, v10

    check-cast v4, Lcom/lagradost/quicknovel/MainAPI;

    new-instance v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;

    invoke-direct {v1, v2, v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;Lkotlin/coroutines/Continuation;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function2;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$0:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$1:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$2:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$3:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$4:Ljava/lang/Object;

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->L$5:Ljava/lang/Object;

    const/4 v0, 0x5

    iput v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v10, v3

    invoke-static/range {v4 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newStreamResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_7b4

    return-object v13

    :cond_7b4
    :goto_7b4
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

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "UTF-8"

    instance-of v3, v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;

    if-eqz v3, :cond_1a

    move-object v3, v1

    check-cast v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    sub-int/2addr v1, v5

    iput v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;

    invoke-direct {v3, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 1040
    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    const-string v13, "none"

    const/4 v5, 0x0

    const/4 v14, 0x2

    const/4 v12, 0x1

    const/4 v11, 0x0

    if-eqz v4, :cond_51

    if-eq v4, v12, :cond_46

    if-ne v4, v14, :cond_3e

    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    move-object v1, v13

    goto/16 :goto_1eb

    :cond_3e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_46
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    move-object v1, v13

    goto/16 :goto_12c

    :cond_51
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1041
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v10, p1

    invoke-static {v10, v1, v11, v14, v11}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1042
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const-string v6, "/garden/"

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v4, v7, v5, v14, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b9

    .line 1045
    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v1, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/CharSequence;

    new-array v1, v12, [Ljava/lang/String;

    const-string v4, "/"

    aput-object v4, v1, v5

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1046
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x3

    if-ge v4, v6, :cond_94

    const-string v1, "Invalid chapter URL format"

    return-object v1

    .line 1048
    :cond_94
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->hexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v4, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->resolveGardenSource(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1049
    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1050
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1052
    move-object/from16 v16, v1

    check-cast v16, Ljava/lang/CharSequence;

    const/16 v20, 0x6

    const/16 v21, 0x0

    const-string v17, "-"

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v6

    if-lez v6, :cond_d1

    .line 1053
    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v5, "substring(...)"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1055
    :cond_d1
    :try_start_d1
    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_d5
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_d5} :catch_d5

    .line 1060
    :catch_d5
    iget-object v5, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->gardenApiBase:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "/source/"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/chapter?url="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1061
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v6

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v12, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v1, 0x0

    move-object v2, v11

    move v11, v1

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object v1, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object v2, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_12b

    return-object v2

    :cond_12b
    move-object v2, v0

    .line 1040
    :goto_12c
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 1062
    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    .line 1063
    const-string v4, "iv"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_145

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_146

    :cond_145
    const/4 v11, 0x0

    .line 1064
    :goto_146
    const-string v4, "enc"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_153

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v3

    goto :goto_154

    :cond_153
    const/4 v3, 0x0

    :goto_154
    if-eqz v11, :cond_1b6

    if-eqz v3, :cond_1b6

    .line 1067
    invoke-direct {v2, v11, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1068
    iget-object v4, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v4, v3}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    .line 1069
    const-string v4, "data"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_178

    .line 1070
    const-string v4, "content"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_178

    invoke-virtual {v4}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_188

    :cond_178
    if-eqz v3, :cond_187

    const-string v4, "text"

    invoke-virtual {v3, v4}, Lcom/fasterxml/jackson/databind/JsonNode;->get(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v3

    if-eqz v3, :cond_187

    invoke-virtual {v3}, Lcom/fasterxml/jackson/databind/JsonNode;->asText()Ljava/lang/String;

    move-result-object v11

    goto :goto_188

    :cond_187
    const/4 v11, 0x0

    .line 1071
    :cond_188
    :goto_188
    move-object v3, v11

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_1b4

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_194

    goto :goto_1b4

    .line 1072
    :cond_194
    invoke-direct {v2, v11}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->sanitizeChapterContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1074
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getTranslationMode()Ljava/lang/String;

    move-result-object v4

    .line 1075
    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ae

    invoke-direct {v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->needsTranslation(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1ae

    .line 1076
    invoke-direct {v2, v3, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto/16 :goto_278

    .line 1078
    :cond_1ae
    invoke-direct {v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto/16 :goto_278

    :cond_1b4
    :goto_1b4
    const/4 v1, 0x0

    return-object v1

    :cond_1b6
    const/4 v11, 0x0

    goto/16 :goto_278

    :cond_1b9
    move-object v1, v13

    move-object v2, v15

    .line 1082
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v6

    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->L$0:Ljava/lang/Object;

    iput v14, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move v10, v11

    const/4 v13, 0x0

    move v15, v12

    move-object v12, v13

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xffc

    const/16 v20, 0x0

    move-object/from16 v5, p1

    move-object/from16 v18, v3

    invoke-static/range {v4 .. v20}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_1ea

    return-object v2

    :cond_1ea
    move-object v2, v0

    .line 1040
    :goto_1eb
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 1083
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 1085
    new-instance v4, Lkotlin/text/Regex;

    const-string v5, "[\"\']iv[\"\']\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    invoke-direct {v4, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v4

    .line 1086
    new-instance v9, Lkotlin/text/Regex;

    const-string v10, "[\"\']enc[\"\']\\s*:\\s*[\"\']([^\"\']+)[\"\']"

    invoke-direct {v9, v10}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v5, v6, v7, v8}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    .line 1088
    const-string v6, ""

    if-eqz v4, :cond_22d

    if-eqz v5, :cond_22d

    .line 1089
    invoke-interface {v4}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v4

    const/4 v7, 0x1

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1090
    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1091
    invoke-direct {v2, v4, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->decryptContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_22f

    :cond_22d
    const/4 v7, 0x1

    move-object v4, v6

    .line 1094
    :goto_22f
    move-object v5, v4

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_23e

    .line 1095
    invoke-direct {v2, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->sanitizeChapterContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_254

    .line 1097
    :cond_23e
    invoke-static {v3}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v3

    .line 1098
    const-string v4, "#chapter-content, .chapter-content, #content, .content"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Document;->selectFirst(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    move-result-object v3

    if-eqz v3, :cond_24f

    .line 1099
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->html()Ljava/lang/String;

    move-result-object v11

    goto :goto_250

    :cond_24f
    const/4 v11, 0x0

    :goto_250
    if-nez v11, :cond_253

    goto :goto_254

    :cond_253
    move-object v6, v11

    .line 1102
    :goto_254
    move-object v3, v6

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_25f

    const/4 v3, 0x0

    return-object v3

    .line 1103
    :cond_25f
    invoke-direct {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getTranslationMode()Ljava/lang/String;

    move-result-object v3

    .line 1104
    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_274

    invoke-direct {v2, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->needsTranslation(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_274

    .line 1105
    invoke-direct {v2, v6, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateContent(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_278

    .line 1107
    :cond_274
    invoke-direct {v2, v6}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :goto_278
    return-object v11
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

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    instance-of v5, v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;

    if-eqz v5, :cond_1e

    move-object v5, v4

    check-cast v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;

    iget v6, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_1e

    iget v4, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    sub-int/2addr v4, v7

    iput v4, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;

    invoke-direct {v5, v0, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v4, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 748
    iget v6, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    const/4 v15, 0x0

    const/4 v9, 0x1

    if-eqz v6, :cond_48

    if-ne v6, v9, :cond_40

    iget-object v1, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v4

    move-object v4, v15

    goto/16 :goto_184

    :cond_40
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_48
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 754
    const-string v4, "null"

    const-string v6, "none"

    const-string v8, ""

    const v10, 0x33c587

    const v11, 0x33af38

    if-eqz v2, :cond_87

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->hashCode()I

    move-result v12

    if-eqz v12, :cond_80

    const v13, 0x10181

    if-eq v12, v13, :cond_77

    if-eq v12, v11, :cond_70

    if-eq v12, v10, :cond_69

    goto :goto_88

    :cond_69
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_87

    goto :goto_88

    :cond_70
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_88

    goto :goto_87

    :cond_77
    const-string v12, "All"

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_87

    goto :goto_88

    :cond_80
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_87

    goto :goto_88

    :cond_87
    :goto_87
    move-object v2, v15

    :cond_88
    :goto_88
    if-eqz v3, :cond_aa

    .line 755
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->hashCode()I

    move-result v12

    if-eqz v12, :cond_a3

    if-eq v12, v11, :cond_9c

    if-eq v12, v10, :cond_95

    goto :goto_ab

    :cond_95
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_aa

    goto :goto_ab

    :cond_9c
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ab

    goto :goto_aa

    :cond_a3
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_aa

    goto :goto_ab

    :cond_aa
    :goto_aa
    move-object v3, v15

    :cond_ab
    :goto_ab
    if-eqz v2, :cond_118

    sub-int/2addr v1, v9

    mul-int/lit8 v1, v1, 0x12

    if-eqz v3, :cond_e0

    .line 759
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v6, -0x2e890457

    if-eq v4, v6, :cond_d8

    const v6, -0x161d974f

    if-eq v4, v6, :cond_cf

    const v6, -0x11e83703

    if-eq v4, v6, :cond_c6

    goto :goto_e0

    :cond_c6
    const-string v4, "sort_word_number"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e2

    goto :goto_e0

    :cond_cf
    const-string v4, "sort_score"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e2

    goto :goto_e0

    :cond_d8
    const-string v4, "sort_new_book"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e2

    .line 763
    :cond_e0
    :goto_e0
    const-string v4, "sort_default"

    .line 765
    :cond_e2
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/api/categories_v1b.php?category_id="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&gender=1&creation_status=creation_status_default&word_count=word_num_default&sort="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&sub_category_id=&offset="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&limit=18&genre_type=0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_156

    .line 767
    :cond_118
    const-string v2, "recent"

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12b

    const-string v4, "new_update"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_129

    goto :goto_12b

    :cond_129
    const-string v2, "popular"

    .line 768
    :cond_12b
    :goto_12b
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/api/garden-stats.php?action="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "&period=all&page="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "&page_size=20"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 771
    :goto_156
    invoke-static {}, Lcom/lagradost/quicknovel/MainAPIKt;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v6

    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v8

    iput-object v0, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->L$0:Ljava/lang/Object;

    iput-object v1, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->L$1:Ljava/lang/Object;

    iput v9, v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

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

    const/16 v21, 0xffc

    const/16 v22, 0x0

    move-object v2, v7

    move-object v7, v1

    move-object/from16 v20, v5

    invoke-static/range {v6 .. v22}, Lcom/lagradost/nicehttp/Requests;->get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_183

    return-object v2

    :cond_183
    move-object v2, v0

    .line 748
    :goto_184
    check-cast v3, Lcom/lagradost/nicehttp/NiceResponse;

    .line 772
    invoke-virtual {v3}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v3

    .line 774
    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "categories_v1b.php"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v8, 0x2

    invoke-static {v5, v6, v7, v8, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19e

    .line 775
    invoke-direct {v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->parseCategoriesV1bResponse(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    move-result-object v3

    goto :goto_1a2

    .line 777
    :cond_19e
    invoke-direct {v2, v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->parseStatsResponse(Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    move-result-object v3

    .line 780
    :goto_1a2
    invoke-virtual {v3}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->getMangas()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 1334
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1335
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1b9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1336
    check-cast v5, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    .line 781
    move-object v6, v2

    check-cast v6, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getUrl()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;

    invoke-direct {v9, v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;)V

    move-object v10, v9

    check-cast v10, Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v12}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v5

    .line 1336
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1b9

    .line 1337
    :cond_1e7
    check-cast v4, Ljava/util/List;

    .line 785
    new-instance v2, Lcom/lagradost/quicknovel/HeadMainPageResponse;

    invoke-direct {v2, v1, v4}, Lcom/lagradost/quicknovel/HeadMainPageResponse;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object v2
.end method

.method public search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 28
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

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;

    if-eqz v3, :cond_1a

    move-object v3, v2

    check-cast v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;

    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_1a

    iget v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    goto :goto_1f

    :cond_1a
    new-instance v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;

    invoke-direct {v3, v0, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V

    :goto_1f
    iget-object v2, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v15

    .line 724
    iget v4, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    const/4 v7, 0x1

    if-eqz v4, :cond_3d

    if-ne v4, v7, :cond_35

    iget-object v1, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c1

    :cond_35
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3d
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 725
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 726
    :cond_4e
    iget-object v2, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->createObjectNode()Lcom/fasterxml/jackson/databind/node/ObjectNode;

    move-result-object v2

    .line 727
    const-string v4, "query"

    invoke-virtual {v2, v4, v1}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 728
    const-string v1, "offset"

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4}, Lcom/fasterxml/jackson/databind/node/ObjectNode;->put(Ljava/lang/String;I)Lcom/fasterxml/jackson/databind/node/ObjectNode;

    .line 731
    sget-object v1, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    .line 730
    iget-object v4, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v4, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->writeValueAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "writeValueAsString(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 731
    sget-object v4, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string v5, "application/json"

    invoke-virtual {v4, v5}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v13

    .line 733
    sget-object v1, Lcom/lagradost/quicknovel/MainActivity;->Companion:Lcom/lagradost/quicknovel/MainActivity$Companion;

    invoke-virtual {v1}, Lcom/lagradost/quicknovel/MainActivity$Companion;->getApp()Lcom/lagradost/nicehttp/Requests;

    move-result-object v4

    .line 734
    invoke-virtual/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getMainUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/api/search-proxy.php"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 735
    invoke-direct/range {p0 .. p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getHeaders()Ljava/util/Map;

    move-result-object v6

    .line 733
    iput-object v0, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->L$0:Ljava/lang/Object;

    iput v7, v3, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v1, 0x0

    move-object v2, v15

    move v15, v1

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0xfefc

    const/16 v24, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v4 .. v24}, Lcom/lagradost/nicehttp/Requests;->post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v2, :cond_bf

    return-object v2

    :cond_bf
    move-object v2, v1

    move-object v1, v0

    .line 724
    :goto_c1
    check-cast v2, Lcom/lagradost/nicehttp/NiceResponse;

    .line 738
    iget-object v3, v1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->mapper:Lcom/fasterxml/jackson/databind/ObjectMapper;

    invoke-virtual {v2}, Lcom/lagradost/nicehttp/NiceResponse;->getText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/fasterxml/jackson/databind/ObjectMapper;->readTree(Ljava/lang/String;)Lcom/fasterxml/jackson/databind/JsonNode;

    move-result-object v2

    .line 739
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->parseSearchResponse(Lcom/fasterxml/jackson/databind/JsonNode;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;

    move-result-object v2

    .line 741
    invoke-virtual {v2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->getMangas()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1330
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1331
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_eb
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_119

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1332
    check-cast v4, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    .line 742
    move-object v5, v1

    check-cast v5, Lcom/lagradost/quicknovel/MainAPI;

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/lagradost/quicknovel/MainAPIKt;->fixUrl(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;

    invoke-direct {v8, v4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;)V

    move-object v9, v8

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v11}, Lcom/lagradost/quicknovel/MainAPIKt;->newSearchResponse$default(Lcom/lagradost/quicknovel/MainAPI;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/lagradost/quicknovel/SearchResponse;

    move-result-object v4

    .line 1332
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    .line 1333
    :cond_119
    check-cast v3, Ljava/util/List;

    return-object v3
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.Companion (com.lagradost.quicknovel.providers.TomatoMTLProvider$Companion)
.class public final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;
.super Ljava/lang/Object;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\t0\u0008H\u0002R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;",
        "",
        "()V",
        "client",
        "Lokhttp3/OkHttpClient;",
        "getClient",
        "()Lokhttp3/OkHttpClient;",
        "getCategories",
        "",
        "Lkotlin/Pair;",
        "",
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

    .line 1155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getCategories(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;)Ljava/util/List;
    .registers 1

    .line 1155
    invoke-direct {p0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$Companion;->getCategories()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final getCategories()Ljava/util/List;
    .registers 5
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

    const/16 v0, 0x40

    .line 1159
    new-array v0, v0, [Lkotlin/Pair;

    new-instance v1, Lkotlin/Pair;

    const-string v2, ""

    const-string v3, "Any"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 1160
    new-instance v1, Lkotlin/Pair;

    const-string v2, "1"

    const-string v3, "Urban"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 1161
    new-instance v1, Lkotlin/Pair;

    const-string v2, "7"

    const-string v3, "Fantasy"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 1162
    new-instance v1, Lkotlin/Pair;

    const-string v2, "23"

    const-string v3, "Farming"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 1163
    new-instance v1, Lkotlin/Pair;

    const-string v2, "12"

    const-string v3, "History"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 1164
    new-instance v1, Lkotlin/Pair;

    const-string v2, "538"

    const-string v3, "Doujin"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 1165
    new-instance v1, Lkotlin/Pair;

    const-string v2, "8"

    const-string v3, "Post-apocalyptic Sci-Fi"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 1166
    new-instance v1, Lkotlin/Pair;

    const-string v2, "259"

    const-string v3, "Fantasy Xianxia"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 1167
    new-instance v1, Lkotlin/Pair;

    const-string v2, "746"

    const-string v3, "Gaming And Sports"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 1168
    new-instance v1, Lkotlin/Pair;

    const-string v2, "100"

    const-string v3, "Supernatural"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 1169
    new-instance v1, Lkotlin/Pair;

    const-string v2, "27"

    const-string v3, "Warlord As A Live-In Son-in-Law"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 1170
    new-instance v1, Lkotlin/Pair;

    const-string v2, "26"

    const-string v3, "Divine Doctor"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 1171
    new-instance v1, Lkotlin/Pair;

    const-string v2, "10"

    const-string v3, "Suspense"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 1172
    new-instance v1, Lkotlin/Pair;

    const-string v2, "751"

    const-string v3, "Suspense And Supernatural"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 1173
    new-instance v1, Lkotlin/Pair;

    const-string v2, "37"

    const-string v3, "Transmigration"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 1174
    new-instance v1, Lkotlin/Pair;

    const-string v2, "36"

    const-string v3, "Rebirth"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 1175
    new-instance v1, Lkotlin/Pair;

    const-string v2, "262"

    const-string v3, "Urban Brainstorming"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    .line 1176
    new-instance v1, Lkotlin/Pair;

    const-string v2, "124"

    const-string v3, "Urban Cultivation"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    .line 1177
    new-instance v1, Lkotlin/Pair;

    const-string v2, "19"

    const-string v3, "System"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    .line 1178
    new-instance v1, Lkotlin/Pair;

    const-string v2, "25"

    const-string v3, "Live-in Son-in-law"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    .line 1179
    new-instance v1, Lkotlin/Pair;

    const-string v2, "20"

    const-string v3, "Divine Tycoon"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    .line 1180
    new-instance v1, Lkotlin/Pair;

    const-string v2, "261"

    const-string v3, "Urban Daily Life"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    .line 1181
    new-instance v1, Lkotlin/Pair;

    const-string v2, "522"

    const-string v3, "Face-Slapping Moments"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    .line 1182
    new-instance v1, Lkotlin/Pair;

    const-string v2, "2"

    const-string v3, "Urban Life"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    .line 1183
    new-instance v1, Lkotlin/Pair;

    const-string v2, "273"

    const-string v3, "Ancient History"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    .line 1184
    new-instance v1, Lkotlin/Pair;

    const-string v2, "373"

    const-string v3, "Journey To The West Derivative"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    .line 1185
    new-instance v1, Lkotlin/Pair;

    const-string v2, "90"

    const-string v3, "Genius"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    .line 1186
    new-instance v1, Lkotlin/Pair;

    const-string v2, "71"

    const-string v3, "Myriad Worlds And Realms"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    .line 1187
    new-instance v1, Lkotlin/Pair;

    const-string v2, "17"

    const-string v3, "Antique Appraisal"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    .line 1188
    new-instance v1, Lkotlin/Pair;

    const-string v2, "263"

    const-string v3, "Urban Farming"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    .line 1189
    new-instance v1, Lkotlin/Pair;

    const-string v2, "61"

    const-string v3, "Mystery And Deduction"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    .line 1190
    new-instance v1, Lkotlin/Pair;

    const-string v2, "452"

    const-string v3, "Alternate History"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    .line 1191
    new-instance v1, Lkotlin/Pair;

    const-string v2, "511"

    const-string v3, "Eastern Fantasy"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    .line 1192
    new-instance v1, Lkotlin/Pair;

    const-string v2, "16"

    const-string v3, "Martial Arts"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    .line 1193
    new-instance v1, Lkotlin/Pair;

    const-string v2, "375"

    const-string v3, "Special Forces"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    .line 1194
    new-instance v1, Lkotlin/Pair;

    const-string v2, "81"

    const-string v3, "Tomb Raiding"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x23

    aput-object v1, v0, v2

    .line 1195
    new-instance v1, Lkotlin/Pair;

    const-string v2, "80"

    const-string v3, "Way Of The Sword"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x24

    aput-object v1, v0, v2

    .line 1196
    new-instance v1, Lkotlin/Pair;

    const-string v2, "44"

    const-string v3, "Space/Dimension"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x25

    aput-object v1, v0, v2

    .line 1197
    new-instance v1, Lkotlin/Pair;

    const-string v2, "384"

    const-string v3, "Invincible"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x26

    aput-object v1, v0, v2

    .line 1198
    new-instance v1, Lkotlin/Pair;

    const-string v2, "67"

    const-string v3, "Three Kingdoms"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x27

    aput-object v1, v0, v2

    .line 1199
    new-instance v1, Lkotlin/Pair;

    const-string v2, "75"

    const-string v3, "Food Delivery"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x28

    aput-object v1, v0, v2

    .line 1200
    new-instance v1, Lkotlin/Pair;

    const-string v2, "42"

    const-string v3, "Stay-at-Home Dad"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x29

    aput-object v1, v0, v2

    .line 1201
    new-instance v1, Lkotlin/Pair;

    const-string v2, "11"

    const-string v3, "Countryside"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    .line 1202
    new-instance v1, Lkotlin/Pair;

    const-string v2, "68"

    const-string v3, "Apocalypse"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    .line 1203
    new-instance v1, Lkotlin/Pair;

    const-string v2, "516"

    const-string v3, "Urban Superpowers"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2c

    aput-object v1, v0, v2

    .line 1204
    new-instance v1, Lkotlin/Pair;

    const-string v2, "40"

    const-string v3, "Islands"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2d

    aput-object v1, v0, v2

    .line 1205
    new-instance v1, Lkotlin/Pair;

    const-string v2, "39"

    const-string v3, "Anime/2D Culture"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2e

    aput-object v1, v0, v2

    .line 1206
    new-instance v1, Lkotlin/Pair;

    const-string v2, "66"

    const-string v3, "Prehistoric/Mythical Era"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x2f

    aput-object v1, v0, v2

    .line 1207
    new-instance v1, Lkotlin/Pair;

    const-string v2, "379"

    const-string v3, "Survival"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x30

    aput-object v1, v0, v2

    .line 1208
    new-instance v1, Lkotlin/Pair;

    const-string v2, "15"

    const-string v3, "Sports"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x31

    aput-object v1, v0, v2

    .line 1209
    new-instance v1, Lkotlin/Pair;

    const-string v2, "91"

    const-string v3, "Multiple Heroines"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x32

    aput-object v1, v0, v2

    .line 1210
    new-instance v1, Lkotlin/Pair;

    const-string v2, "92"

    const-string v3, "Cunning And Manipulative"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x33

    aput-object v1, v0, v2

    .line 1211
    new-instance v1, Lkotlin/Pair;

    const-string v2, "389"

    const-string v3, "Single Female Heroine"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x34

    aput-object v1, v0, v2

    .line 1212
    new-instance v1, Lkotlin/Pair;

    const-string v2, "369"

    const-string v3, "Villain"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x35

    aput-object v1, v0, v2

    .line 1213
    new-instance v1, Lkotlin/Pair;

    const-string v2, "381"

    const-string v3, "Chat Groups"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x36

    aput-object v1, v0, v2

    .line 1214
    new-instance v1, Lkotlin/Pair;

    const-string v2, "382"

    const-string v3, "Transmigration Into A Book"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x37

    aput-object v1, v0, v2

    .line 1215
    new-instance v1, Lkotlin/Pair;

    const-string v2, "374"

    const-string v3, "Marvel"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x38

    aput-object v1, v0, v2

    .line 1216
    new-instance v1, Lkotlin/Pair;

    const-string v2, "368"

    const-string v3, "Naruto"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x39

    aput-object v1, v0, v2

    .line 1217
    new-instance v1, Lkotlin/Pair;

    const-string v2, "376"

    const-string v3, "Dragon Ball"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    .line 1218
    new-instance v1, Lkotlin/Pair;

    const-string v2, "371"

    const-string v3, "PokAcmon"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    .line 1219
    new-instance v1, Lkotlin/Pair;

    const-string v2, "370"

    const-string v3, "Pirates"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    .line 1220
    new-instance v1, Lkotlin/Pair;

    const-string v2, "367"

    const-string v3, "Ultraman Doujin"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3d

    aput-object v1, v0, v2

    .line 1221
    new-instance v1, Lkotlin/Pair;

    const-string v2, "465"

    const-string v3, "Comprehensive Anime"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3e

    aput-object v1, v0, v2

    .line 1222
    new-instance v1, Lkotlin/Pair;

    const-string v2, "718"

    const-string v3, "Anime Derivatives"

    invoke-direct {v1, v2, v3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x3f

    aput-object v1, v0, v2

    .line 1158
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final getClient()Lokhttp3/OkHttpClient;
    .registers 2

    .line 1156
    invoke-static {}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->access$getClient$cp()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.MangasPage (com.lagradost.quicknovel.providers.TomatoMTLProvider$MangasPage)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;
.super Ljava/lang/Object;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MangasPage"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0006\u0008\u0002\u0018\u00002\u00020\u0001B\u001b\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;",
        "",
        "mangas",
        "",
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
        "hasMore",
        "",
        "(Ljava/util/List;Z)V",
        "getHasMore",
        "()Z",
        "getMangas",
        "()Ljava/util/List;",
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
.field private final hasMore:Z

.field private final mangas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "mangas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->mangas:Ljava/util/List;

    iput-boolean p2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->hasMore:Z

    return-void
.end method


# virtual methods
.method public final getHasMore()Z
    .registers 2

    .line 1153
    iget-boolean v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->hasMore:Z

    return v0
.end method

.method public final getMangas()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            ">;"
        }
    .end annotation

    .line 1153
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$MangasPage;->mangas:Ljava/util/List;

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.SimpleChapter (com.lagradost.quicknovel.providers.TomatoMTLProvider$SimpleChapter)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;
.super Ljava/lang/Object;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SimpleChapter"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0008\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u000c\"\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;",
        "",
        "()V",
        "chapter_number",
        "",
        "getChapter_number",
        "()F",
        "setChapter_number",
        "(F)V",
        "name",
        "",
        "getName",
        "()Ljava/lang/String;",
        "setName",
        "(Ljava/lang/String;)V",
        "url",
        "getUrl",
        "setUrl",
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
.field private chapter_number:F

.field private name:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1148
    const-string v0, ""

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->url:Ljava/lang/String;

    .line 1149
    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getChapter_number()F
    .registers 2

    .line 1150
    iget v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->chapter_number:F

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 1149
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 1148
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final setChapter_number(F)V
    .registers 2

    .line 1150
    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->chapter_number:F

    return-void
.end method

.method public final setName(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1149
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->name:Ljava/lang/String;

    return-void
.end method

.method public final setUrl(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1148
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleChapter;->url:Ljava/lang/String;

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.SimpleManga (com.lagradost.quicknovel.providers.TomatoMTLProvider$SimpleManga)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;
.super Ljava/lang/Object;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SimpleManga"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002R\u001c\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u001c\u0010\t\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u0006\"\u0004\u0008\u000b\u0010\u0008R\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0006\"\u0004\u0008\u0014\u0010\u0008R\u001a\u0010\u0015\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0006\"\u0004\u0008\u0017\u0010\u0008R\u001a\u0010\u0018\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u0006\"\u0004\u0008\u001a\u0010\u0008\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
        "",
        "()V",
        "author",
        "",
        "getAuthor",
        "()Ljava/lang/String;",
        "setAuthor",
        "(Ljava/lang/String;)V",
        "description",
        "getDescription",
        "setDescription",
        "status",
        "Lcom/lagradost/quicknovel/ReleaseStatus;",
        "getStatus",
        "()Lcom/lagradost/quicknovel/ReleaseStatus;",
        "setStatus",
        "(Lcom/lagradost/quicknovel/ReleaseStatus;)V",
        "thumbnail_url",
        "getThumbnail_url",
        "setThumbnail_url",
        "title",
        "getTitle",
        "setTitle",
        "url",
        "getUrl",
        "setUrl",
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
.field private author:Ljava/lang/String;

.field private description:Ljava/lang/String;

.field private status:Lcom/lagradost/quicknovel/ReleaseStatus;

.field private thumbnail_url:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1139
    const-string v0, ""

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->url:Ljava/lang/String;

    .line 1140
    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->title:Ljava/lang/String;

    .line 1144
    sget-object v0, Lcom/lagradost/quicknovel/ReleaseStatus;->Ongoing:Lcom/lagradost/quicknovel/ReleaseStatus;

    iput-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->status:Lcom/lagradost/quicknovel/ReleaseStatus;

    return-void
.end method


# virtual methods
.method public final getAuthor()Ljava/lang/String;
    .registers 2

    .line 1142
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->author:Ljava/lang/String;

    return-object v0
.end method

.method public final getDescription()Ljava/lang/String;
    .registers 2

    .line 1143
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->description:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()Lcom/lagradost/quicknovel/ReleaseStatus;
    .registers 2

    .line 1144
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->status:Lcom/lagradost/quicknovel/ReleaseStatus;

    return-object v0
.end method

.method public final getThumbnail_url()Ljava/lang/String;
    .registers 2

    .line 1141
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->thumbnail_url:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 1140
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final getUrl()Ljava/lang/String;
    .registers 2

    .line 1139
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->url:Ljava/lang/String;

    return-object v0
.end method

.method public final setAuthor(Ljava/lang/String;)V
    .registers 2

    .line 1142
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->author:Ljava/lang/String;

    return-void
.end method

.method public final setDescription(Ljava/lang/String;)V
    .registers 2

    .line 1143
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->description:Ljava/lang/String;

    return-void
.end method

.method public final setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1144
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->status:Lcom/lagradost/quicknovel/ReleaseStatus;

    return-void
.end method

.method public final setThumbnail_url(Ljava/lang/String;)V
    .registers 2

    .line 1141
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->thumbnail_url:Ljava/lang/String;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1140
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->title:Ljava/lang/String;

    return-void
.end method

.method public final setUrl(Ljava/lang/String;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1139
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->url:Ljava/lang/String;

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.SourceItem (com.lagradost.quicknovel.providers.TomatoMTLProvider$SourceItem)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;
.super Ljava/lang/Object;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SourceItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B-\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J9\u0010\u0011\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\tR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\t\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;",
        "",
        "id",
        "",
        "name",
        "baseUrl",
        "regexp",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V",
        "getBaseUrl",
        "()Ljava/lang/String;",
        "getId",
        "getName",
        "getRegexp",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final baseUrl:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final regexp:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1132
    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    .line 1133
    iput-object p2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    .line 1134
    iput-object p3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    .line 1135
    iput-object p4, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;
    .registers 6

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    iget-object p1, p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getBaseUrl()Ljava/lang/String;
    .registers 2

    .line 1134
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()Ljava/lang/String;
    .registers 2

    .line 1132
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 1133
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getRegexp()Ljava/lang/String;
    .registers 2

    .line 1135
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move v0, v1

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    if-nez v2, :cond_13

    move v2, v1

    goto :goto_17

    :cond_13
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_17
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    if-nez v2, :cond_20

    move v2, v1

    goto :goto_24

    :cond_20
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_24
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    if-nez v2, :cond_2c

    goto :goto_30

    :cond_2c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_30
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->name:Ljava/lang/String;

    iget-object v2, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->baseUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;->regexp:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SourceItem(id="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", name="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", baseUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", regexp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.AnonymousClass1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$fetchGardenMangaDetails$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchGardenMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x31f
    }
    m = "fetchGardenMangaDetails"
    n = {
        "this",
        "manga",
        "novelUrl",
        "source"
    }
    s = {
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchGardenMangaDetails$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->access$fetchGardenMangaDetails(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02031 (com.lagradost.quicknovel.providers.TomatoMTLProvider$fetchRegularMangaDetails$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->fetchRegularMangaDetails(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x367
    }
    m = "fetchRegularMangaDetails"
    n = {
        "this",
        "manga"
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$fetchRegularMangaDetails$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->access$fetchRegularMangaDetails(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.AnonymousClass2 (com.lagradost.quicknovel.providers.TomatoMTLProvider$formatContent$2)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 129
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$2;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.AnonymousClass4 (com.lagradost.quicknovel.providers.TomatoMTLProvider$formatContent$4)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->formatContent(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 133
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$formatContent$4;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02041 (com.lagradost.quicknovel.providers.TomatoMTLProvider$load$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x378,
        0x37a,
        0x388,
        0x3c0,
        0x408
    }
    m = "load"
    n = {
        "this",
        "url",
        "path",
        "isGarden",
        "this",
        "url",
        "path",
        "isGarden",
        "this",
        "url",
        "manga",
        "chaptersList",
        "hexId",
        "source",
        "this",
        "url",
        "manga",
        "chaptersList",
        "bookId"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "Z$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.AnonymousClass10 (com.lagradost.quicknovel.providers.TomatoMTLProvider$load$10)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider$load$10"
    f = "TomatoMTLProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;

    iget-object v1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-direct {v0, v1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;-><init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->L$0:Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->invoke(Lcom/lagradost/quicknovel/StreamResponse;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1032
    iget v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->label:I

    if-nez v0, :cond_35

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/lagradost/quicknovel/StreamResponse;

    .line 1033
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getThumbnail_url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setPosterUrl(Ljava/lang/String;)V

    .line 1034
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setSynopsis(Ljava/lang/String;)V

    .line 1035
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setAuthor(Ljava/lang/String;)V

    .line 1036
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$10;->$manga:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getStatus()Lcom/lagradost/quicknovel/ReleaseStatus;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/StreamResponse;->setStatus(Lcom/lagradost/quicknovel/ReleaseStatus;)V

    .line 1037
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1032
    :cond_35
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02051 (com.lagradost.quicknovel.providers.TomatoMTLProvider$loadHtml$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0,
        0x1
    }
    l = {
        0x425,
        0x43a
    }
    m = "loadHtml"
    n = {
        "this",
        "this"
    }
    s = {
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadHtml$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->loadHtml(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02061 (com.lagradost.quicknovel.providers.TomatoMTLProvider$loadMainPage$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x303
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->label:I

    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v4, 0x0

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02071 (com.lagradost.quicknovel.providers.TomatoMTLProvider$search$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "TomatoMTLProvider.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.quicknovel.providers.TomatoMTLProvider"
    f = "TomatoMTLProvider.kt"
    i = {
        0x0
    }
    l = {
        0x2dd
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

.field final synthetic this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->result:Ljava/lang/Object;

    iget p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->label:I

    iget-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$1;->this$0:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02081 (com.lagradost.quicknovel.providers.TomatoMTLProvider$stringToHex$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->stringToHex(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Byte;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0005\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(B)Ljava/lang/CharSequence;
    .registers 3

    .line 102
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%02x"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 102
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$stringToHex$1;->invoke(B)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.AnonymousClass3 (com.lagradost.quicknovel.providers.TomatoMTLProvider$translateWithBing$3)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithBing(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 417
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithBing$3;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02092 (com.lagradost.quicknovel.providers.TomatoMTLProvider$translateWithGoogle$2)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 259
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle$2;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02103 (com.lagradost.quicknovel.providers.TomatoMTLProvider$translateWithGoogle2$3)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithGoogle2(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 302
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithGoogle2$3;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02113 (com.lagradost.quicknovel.providers.TomatoMTLProvider$translateWithLongcat$3)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithLongcat(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 363
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithLongcat$3;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider.C02124 (com.lagradost.quicknovel.providers.TomatoMTLProvider$translateWithYandex$4)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->translateWithYandex(Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/String;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 4

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<p>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "</p>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 464
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$translateWithYandex$4;->invoke(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$$inlined$readValue$1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSourceItems()Ljava/util/List;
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
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;",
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

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1)
.class public final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$getSourceItems$lambda$41$$inlined$readValue$1;
.super Lcom/fasterxml/jackson/core/type/TypeReference;
.source "Extensions.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->getSourceItems()Ljava/util/List;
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
        "Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SourceItem;",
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

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$load$6$decodedTitle$decoded$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->load(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/text/MatchResult;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\r\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "matchResult",
        "Lkotlin/text/MatchResult;",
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
.field public static final INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;

    invoke-direct {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;-><init>()V

    sput-object v0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;->INSTANCE:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;
    .registers 3

    const-string v0, "matchResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 991
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/16 v0, 0x10

    invoke-static {v0}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    int-to-char p1, p1

    .line 992
    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 990
    check-cast p1, Lkotlin/text/MatchResult;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$load$6$decodedTitle$decoded$1;->invoke(Lkotlin/text/MatchResult;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider$loadMainPage$list$1$1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$loadMainPage$list$1$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->loadMainPage(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;->$m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 781
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 782
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$loadMainPage$list$1$1;->$m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getThumbnail_url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method

###### Class com.lagradost.quicknovel.providers.TomatoMTLProvider$search$2$1 (com.lagradost.quicknovel.providers.TomatoMTLProvider$search$2$1)
.class final Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "TomatoMTLProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/quicknovel/providers/TomatoMTLProvider;->search(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;


# direct methods
.method constructor <init>(Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;)V
    .registers 2

    iput-object p1, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;->$m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 742
    check-cast p1, Lcom/lagradost/quicknovel/SearchResponse;

    invoke-virtual {p0, p1}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;->invoke(Lcom/lagradost/quicknovel/SearchResponse;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/lagradost/quicknovel/SearchResponse;)V
    .registers 3

    const-string v0, "$this$newSearchResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 743
    iget-object v0, p0, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$search$2$1;->$m:Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;

    invoke-virtual {v0}, Lcom/lagradost/quicknovel/providers/TomatoMTLProvider$SimpleManga;->getThumbnail_url()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lagradost/quicknovel/SearchResponse;->setPosterUrl(Ljava/lang/String;)V

    return-void
.end method
