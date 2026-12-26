###### Class com.lagradost.nicehttp.RequestsKt (com.lagradost.nicehttp.RequestsKt)
.class public final Lcom/lagradost/nicehttp/RequestsKt;
.super Ljava/lang/Object;
.source "Requests.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u00cf\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0014\u0008\u0002\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\u0014\u0008\u0002\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00062\u0014\u0008\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00062\u0016\u0008\u0002\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00062\u0010\u0008\u0002\u0010\u000b\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010\u000c2\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\u0008\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u00a2\u0006\u0002\u0010\u0018\u00a8\u0006\u0019"
    }
    d2 = {
        "requestCreator",
        "Lokhttp3/Request;",
        "method",
        "",
        "url",
        "headers",
        "",
        "referer",
        "params",
        "cookies",
        "data",
        "files",
        "",
        "Lcom/lagradost/nicehttp/NiceFile;",
        "json",
        "",
        "requestBody",
        "Lokhttp3/RequestBody;",
        "cacheTime",
        "",
        "cacheUnit",
        "Ljava/util/concurrent/TimeUnit;",
        "responseParser",
        "Lcom/lagradost/nicehttp/ResponseParser;",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Ljava/lang/Integer;Ljava/util/concurrent/TimeUnit;Lcom/lagradost/nicehttp/ResponseParser;)Lokhttp3/Request;",
        "library"
    }
    k = 0x2
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final requestCreator(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Ljava/lang/Integer;Ljava/util/concurrent/TimeUnit;Lcom/lagradost/nicehttp/ResponseParser;)Lokhttp3/Request;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/lagradost/nicehttp/NiceFile;",
            ">;",
            "Ljava/lang/Object;",
            "Lokhttp3/RequestBody;",
            "Ljava/lang/Integer;",
            "Ljava/util/concurrent/TimeUnit;",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            ")",
            "Lokhttp3/Request;"
        }
    .end annotation

    move-object v6, p0

    move-object v0, p1

    move-object v1, p2

    move-object v2, p4

    move-object v3, p5

    move-object/from16 v7, p11

    const-string v4, "method"

    invoke-static {p0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "url"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "headers"

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "params"

    invoke-static {p4, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "cookies"

    invoke-static {p5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 57
    invoke-static {p1, p4}, Lcom/lagradost/nicehttp/UtilsKt;->addParamsToUrl(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    move-object v2, p3

    .line 58
    invoke-static {p2, p3, p5}, Lcom/lagradost/nicehttp/UtilsKt;->getHeaders(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Lokhttp3/Headers;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v8

    move-object v0, p0

    move-object v1, p6

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    move-object/from16 v5, p12

    .line 59
    invoke-static/range {v0 .. v5}, Lcom/lagradost/nicehttp/UtilsKt;->getData(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Lcom/lagradost/nicehttp/ResponseParser;)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-virtual {v8, p0, v0}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    if-eqz p10, :cond_57

    if-eqz v7, :cond_57

    .line 62
    invoke-virtual/range {p10 .. p10}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1, v7}, Lcom/lagradost/nicehttp/UtilsKt;->getCache(ILjava/util/concurrent/TimeUnit;)Lokhttp3/CacheControl;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    .line 64
    :cond_57
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic requestCreator$default(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Ljava/lang/Integer;Ljava/util/concurrent/TimeUnit;Lcom/lagradost/nicehttp/ResponseParser;ILjava/lang/Object;)Lokhttp3/Request;
    .registers 27

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_b

    .line 44
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    goto :goto_c

    :cond_b
    move-object v1, p2

    :goto_c
    and-int/lit8 v2, v0, 0x8

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    move-object v2, v3

    goto :goto_14

    :cond_13
    move-object v2, p3

    :goto_14
    and-int/lit8 v4, v0, 0x10

    if-eqz v4, :cond_1d

    .line 46
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v4

    goto :goto_1f

    :cond_1d
    move-object/from16 v4, p4

    :goto_1f
    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_28

    .line 47
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_2a

    :cond_28
    move-object/from16 v5, p5

    :goto_2a
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_30

    move-object v6, v3

    goto :goto_32

    :cond_30
    move-object/from16 v6, p6

    :goto_32
    and-int/lit16 v7, v0, 0x80

    if-eqz v7, :cond_38

    move-object v7, v3

    goto :goto_3a

    :cond_38
    move-object/from16 v7, p7

    :goto_3a
    and-int/lit16 v8, v0, 0x100

    if-eqz v8, :cond_40

    move-object v8, v3

    goto :goto_42

    :cond_40
    move-object/from16 v8, p8

    :goto_42
    and-int/lit16 v9, v0, 0x200

    if-eqz v9, :cond_48

    move-object v9, v3

    goto :goto_4a

    :cond_48
    move-object/from16 v9, p9

    :goto_4a
    and-int/lit16 v10, v0, 0x400

    if-eqz v10, :cond_50

    move-object v10, v3

    goto :goto_52

    :cond_50
    move-object/from16 v10, p10

    :goto_52
    and-int/lit16 v11, v0, 0x800

    if-eqz v11, :cond_58

    move-object v11, v3

    goto :goto_5a

    :cond_58
    move-object/from16 v11, p11

    :goto_5a
    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_5f

    goto :goto_61

    :cond_5f
    move-object/from16 v3, p12

    :goto_61
    move-object p2, p0

    move-object p3, p1

    move-object/from16 p4, v1

    move-object/from16 p5, v2

    move-object/from16 p6, v4

    move-object/from16 p7, v5

    move-object/from16 p8, v6

    move-object/from16 p9, v7

    move-object/from16 p10, v8

    move-object/from16 p11, v9

    move-object/from16 p12, v10

    move-object/from16 p13, v11

    move-object/from16 p14, v3

    .line 41
    invoke-static/range {p2 .. p14}, Lcom/lagradost/nicehttp/RequestsKt;->requestCreator(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Ljava/lang/Integer;Ljava/util/concurrent/TimeUnit;Lcom/lagradost/nicehttp/ResponseParser;)Lokhttp3/Request;

    move-result-object v0

    return-object v0
.end method
