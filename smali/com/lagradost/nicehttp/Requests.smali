###### Class com.lagradost.nicehttp.Requests (com.lagradost.nicehttp.Requests)
.class public Lcom/lagradost/nicehttp/Requests;
.super Ljava/lang/Object;
.source "Requests.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lagradost/nicehttp/Requests$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRequests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Requests.kt\ncom/lagradost/nicehttp/Requests\n+ 2 Requests.kt\ncom/lagradost/nicehttp/Requests$Companion\n+ 3 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,351:1\n88#2:352\n89#2,4:362\n314#3,9:353\n323#3,2:366\n*S KotlinDebug\n*F\n+ 1 Requests.kt\ncom/lagradost/nicehttp/Requests\n*L\n152#1:352\n152#1:362,4\n152#1:353,9\n152#1:366,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\"\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\r\u0008\u0016\u0018\u0000 T2\u00020\u0001:\u0001TB\u0087\u0001\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0014\u0008\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0006\u0012\u0014\u0008\u0002\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0014\u0008\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\u000b\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\r\u0012\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u000f\u0012\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u00a2\u0006\u0002\u0010\u0012J\u00f8\u0001\u00103\u001a\u0002042\u0006\u00105\u001a\u00020\u00062\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0096@\u00a2\u0006\u0002\u0010JJ\u00f0\u0001\u0010K\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010LJ\u00ae\u0001\u0010M\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010NJ\u00ae\u0001\u0010O\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010NJ\u00f0\u0001\u0010P\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010LJ\u00f0\u0001\u0010Q\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010LJ\u00f0\u0001\u0010R\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010LJ\u00f0\u0001\u0010S\u001a\u0002042\u0006\u00106\u001a\u00020\u00062\u0014\u0008\u0002\u00107\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\n\u0008\u0002\u00108\u001a\u0004\u0018\u00010\u00062\u0014\u0008\u0002\u00109\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0014\u0008\u0002\u0010:\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u00052\u0016\u0008\u0002\u0010;\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u00052\u0010\u0008\u0002\u0010<\u001a\n\u0012\u0004\u0012\u00020>\u0018\u00010=2\n\u0008\u0002\u0010?\u001a\u0004\u0018\u00010\u00012\n\u0008\u0002\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0008\u0002\u0010B\u001a\u00020C2\u0008\u0008\u0002\u0010D\u001a\u00020\u000b2\u0008\u0008\u0002\u0010E\u001a\u00020\r2\u0008\u0008\u0002\u0010F\u001a\u00020\u000f2\n\u0008\u0002\u0010G\u001a\u0004\u0018\u00010H2\u0008\u0008\u0002\u0010I\u001a\u00020C2\n\u0008\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0086@\u00a2\u0006\u0002\u0010LR\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u000c\u001a\u00020\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001eR&\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"R&\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010 \"\u0004\u0008$\u0010\"R&\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010 \"\u0004\u0008&\u0010\"R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010(\"\u0004\u0008)\u0010*R\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008+\u0010,\"\u0004\u0008-\u0010.R\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008/\u00100\"\u0004\u00081\u00102\u00a8\u0006U"
    }
    d2 = {
        "Lcom/lagradost/nicehttp/Requests;",
        "",
        "baseClient",
        "Lokhttp3/OkHttpClient;",
        "defaultHeaders",
        "",
        "",
        "defaultReferer",
        "defaultData",
        "defaultCookies",
        "defaultCacheTime",
        "",
        "defaultCacheTimeUnit",
        "Ljava/util/concurrent/TimeUnit;",
        "defaultTimeOut",
        "",
        "responseParser",
        "Lcom/lagradost/nicehttp/ResponseParser;",
        "(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;)V",
        "getBaseClient",
        "()Lokhttp3/OkHttpClient;",
        "setBaseClient",
        "(Lokhttp3/OkHttpClient;)V",
        "getDefaultCacheTime",
        "()I",
        "setDefaultCacheTime",
        "(I)V",
        "getDefaultCacheTimeUnit",
        "()Ljava/util/concurrent/TimeUnit;",
        "setDefaultCacheTimeUnit",
        "(Ljava/util/concurrent/TimeUnit;)V",
        "getDefaultCookies",
        "()Ljava/util/Map;",
        "setDefaultCookies",
        "(Ljava/util/Map;)V",
        "getDefaultData",
        "setDefaultData",
        "getDefaultHeaders",
        "setDefaultHeaders",
        "getDefaultReferer",
        "()Ljava/lang/String;",
        "setDefaultReferer",
        "(Ljava/lang/String;)V",
        "getDefaultTimeOut",
        "()J",
        "setDefaultTimeOut",
        "(J)V",
        "getResponseParser",
        "()Lcom/lagradost/nicehttp/ResponseParser;",
        "setResponseParser",
        "(Lcom/lagradost/nicehttp/ResponseParser;)V",
        "custom",
        "Lcom/lagradost/nicehttp/NiceResponse;",
        "method",
        "url",
        "headers",
        "referer",
        "params",
        "cookies",
        "data",
        "files",
        "",
        "Lcom/lagradost/nicehttp/NiceFile;",
        "json",
        "requestBody",
        "Lokhttp3/RequestBody;",
        "allowRedirects",
        "",
        "cacheTime",
        "cacheUnit",
        "timeout",
        "interceptor",
        "Lokhttp3/Interceptor;",
        "verify",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "delete",
        "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "get",
        "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "head",
        "options",
        "patch",
        "post",
        "put",
        "Companion",
        "library"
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
.field public static final Companion:Lcom/lagradost/nicehttp/Requests$Companion;


# instance fields
.field private baseClient:Lokhttp3/OkHttpClient;

.field private defaultCacheTime:I

.field private defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

.field private defaultCookies:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private defaultData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private defaultHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private defaultReferer:Ljava/lang/String;

.field private defaultTimeOut:J

.field private responseParser:Lcom/lagradost/nicehttp/ResponseParser;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/lagradost/nicehttp/Requests$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lagradost/nicehttp/Requests$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lagradost/nicehttp/Requests;->Companion:Lcom/lagradost/nicehttp/Requests$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 14

    const/16 v11, 0x1ff

    const/4 v12, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v12}, Lcom/lagradost/nicehttp/Requests;-><init>(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/OkHttpClient;",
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
            ">;I",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            ")V"
        }
    .end annotation

    const-string v0, "baseClient"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultHeaders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultData"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultCookies"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultCacheTimeUnit"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->baseClient:Lokhttp3/OkHttpClient;

    .line 77
    iput-object p2, p0, Lcom/lagradost/nicehttp/Requests;->defaultHeaders:Ljava/util/Map;

    .line 78
    iput-object p3, p0, Lcom/lagradost/nicehttp/Requests;->defaultReferer:Ljava/lang/String;

    .line 79
    iput-object p4, p0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    .line 80
    iput-object p5, p0, Lcom/lagradost/nicehttp/Requests;->defaultCookies:Ljava/util/Map;

    .line 81
    iput p6, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    .line 82
    iput-object p7, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    .line 83
    iput-wide p8, p0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    .line 84
    iput-object p10, p0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    return-void
.end method

.method public synthetic constructor <init>(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 24

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_c

    .line 76
    new-instance v1, Lokhttp3/OkHttpClient;

    invoke-direct {v1}, Lokhttp3/OkHttpClient;-><init>()V

    goto :goto_d

    :cond_c
    move-object v1, p1

    :goto_d
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1e

    .line 77
    const-string v2, "user-agent"

    const-string v3, "NiceHttp"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    goto :goto_1f

    :cond_1e
    move-object v2, p2

    :goto_1f
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_26

    move-object v3, v4

    goto :goto_27

    :cond_26
    move-object v3, p3

    :goto_27
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_30

    .line 79
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_31

    :cond_30
    move-object v5, p4

    :goto_31
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_3a

    .line 80
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_3c

    :cond_3a
    move-object/from16 v6, p5

    :goto_3c
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_42

    const/4 v7, 0x0

    goto :goto_44

    :cond_42
    move/from16 v7, p6

    :goto_44
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_4b

    .line 82
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    goto :goto_4d

    :cond_4b
    move-object/from16 v8, p7

    :goto_4d
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_54

    const-wide/16 v9, 0x0

    goto :goto_56

    :cond_54
    move-wide/from16 v9, p8

    :goto_56
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_5b

    goto :goto_5d

    :cond_5b
    move-object/from16 v4, p10

    :goto_5d
    move-object p1, p0

    move-object p2, v1

    move-object p3, v2

    move-object p4, v3

    move-object/from16 p5, v5

    move-object/from16 p6, v6

    move/from16 p7, v7

    move-object/from16 p8, v8

    move-wide/from16 p9, v9

    move-object/from16 p11, v4

    .line 75
    invoke-direct/range {p1 .. p11}, Lcom/lagradost/nicehttp/Requests;-><init>(Lokhttp3/OkHttpClient;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ILjava/util/concurrent/TimeUnit;JLcom/lagradost/nicehttp/ResponseParser;)V

    return-void
.end method

.method public static synthetic custom$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 43

    move-object/from16 v0, p0

    move/from16 v1, p20

    if-nez p21, :cond_be

    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_10

    .line 105
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    move-object v3, v2

    goto :goto_12

    :cond_10
    move-object/from16 v3, p3

    :goto_12
    and-int/lit8 v2, v1, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_19

    move-object v5, v4

    goto :goto_1b

    :cond_19
    move-object/from16 v5, p4

    :goto_1b
    and-int/lit8 v2, v1, 0x10

    if-eqz v2, :cond_25

    .line 107
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    move-object v6, v2

    goto :goto_27

    :cond_25
    move-object/from16 v6, p5

    :goto_27
    and-int/lit8 v2, v1, 0x20

    if-eqz v2, :cond_31

    .line 108
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    move-object v7, v2

    goto :goto_33

    :cond_31
    move-object/from16 v7, p6

    :goto_33
    and-int/lit8 v2, v1, 0x40

    if-eqz v2, :cond_3b

    .line 109
    iget-object v2, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    move-object v8, v2

    goto :goto_3d

    :cond_3b
    move-object/from16 v8, p7

    :goto_3d
    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_43

    move-object v9, v4

    goto :goto_45

    :cond_43
    move-object/from16 v9, p8

    :goto_45
    and-int/lit16 v2, v1, 0x100

    if-eqz v2, :cond_4b

    move-object v10, v4

    goto :goto_4d

    :cond_4b
    move-object/from16 v10, p9

    :goto_4d
    and-int/lit16 v2, v1, 0x200

    if-eqz v2, :cond_53

    move-object v11, v4

    goto :goto_55

    :cond_53
    move-object/from16 v11, p10

    :goto_55
    and-int/lit16 v2, v1, 0x400

    if-eqz v2, :cond_5b

    const/4 v13, 0x1

    goto :goto_5d

    :cond_5b
    move/from16 v13, p11

    :goto_5d
    and-int/lit16 v2, v1, 0x800

    if-eqz v2, :cond_65

    .line 114
    iget v2, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    move v14, v2

    goto :goto_67

    :cond_65
    move/from16 v14, p12

    :goto_67
    and-int/lit16 v2, v1, 0x1000

    if-eqz v2, :cond_6f

    .line 115
    iget-object v2, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    move-object v15, v2

    goto :goto_71

    :cond_6f
    move-object/from16 v15, p13

    :goto_71
    and-int/lit16 v2, v1, 0x2000

    move/from16 p4, v13

    if-eqz v2, :cond_7c

    .line 116
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide/from16 v16, v12

    goto :goto_7e

    :cond_7c
    move-wide/from16 v16, p14

    :goto_7e
    and-int/lit16 v2, v1, 0x4000

    if-eqz v2, :cond_85

    move-object/from16 v18, v4

    goto :goto_87

    :cond_85
    move-object/from16 v18, p16

    :goto_87
    const v2, 0x8000

    and-int/2addr v2, v1

    if-eqz v2, :cond_90

    const/16 v19, 0x1

    goto :goto_92

    :cond_90
    move/from16 v19, p17

    :goto_92
    const/high16 v2, 0x10000

    and-int/2addr v1, v2

    if-eqz v1, :cond_9c

    .line 119
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v20, v1

    goto :goto_9e

    :cond_9c
    move-object/from16 v20, p18

    :goto_9e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move/from16 v11, p4

    move v12, v14

    move-object v13, v15

    move-wide/from16 v14, v16

    move-object/from16 v16, v18

    move/from16 v17, v19

    move-object/from16 v18, v20

    move-object/from16 v19, p19

    .line 102
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_be
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: custom"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic custom$suspendImpl(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 43
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/nicehttp/Requests;",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p11

    move-wide/from16 v2, p14

    move-object/from16 v4, p16

    move-object/from16 v5, p19

    instance-of v6, v5, Lcom/lagradost/nicehttp/Requests$custom$1;

    if-eqz v6, :cond_1e

    move-object v6, v5

    check-cast v6, Lcom/lagradost/nicehttp/Requests$custom$1;

    iget v7, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    const/high16 v8, -0x80000000

    and-int/2addr v7, v8

    if-eqz v7, :cond_1e

    iget v5, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    sub-int/2addr v5, v8

    iput v5, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    goto :goto_23

    :cond_1e
    new-instance v6, Lcom/lagradost/nicehttp/Requests$custom$1;

    invoke-direct {v6, v0, v5}, Lcom/lagradost/nicehttp/Requests$custom$1;-><init>(Lcom/lagradost/nicehttp/Requests;Lkotlin/coroutines/Continuation;)V

    :goto_23
    iget-object v5, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    .line 102
    iget v8, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    const/4 v9, 0x1

    if-eqz v8, :cond_45

    if-ne v8, v9, :cond_3d

    iget-object v0, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Call;

    iget-object v0, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/lagradost/nicehttp/ResponseParser;

    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_fc

    :cond_3d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_45
    invoke-static {v5}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 121
    iget-object v5, v0, Lcom/lagradost/nicehttp/Requests;->baseClient:Lokhttp3/OkHttpClient;

    .line 122
    invoke-virtual {v5}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v5

    .line 123
    invoke-virtual {v5, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v5

    .line 124
    invoke-virtual {v5, v1}, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 125
    new-instance v5, Lcom/lagradost/nicehttp/CacheInterceptor;

    invoke-direct {v5}, Lcom/lagradost/nicehttp/CacheInterceptor;-><init>()V

    check-cast v5, Lokhttp3/Interceptor;

    invoke-virtual {v1, v5}, Lokhttp3/OkHttpClient$Builder;->addNetworkInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    .line 126
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v5}, Lokhttp3/OkHttpClient$Builder;->callTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v1

    const-wide/16 v10, 0x0

    cmp-long v5, v2, v10

    if-lez v5, :cond_7e

    .line 129
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v5}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v5

    .line 130
    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v2, v3, v8}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v5

    .line 131
    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v2, v3, v8}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    :cond_7e
    if-nez p17, :cond_83

    .line 132
    invoke-static {v1}, Lcom/lagradost/nicehttp/UtilsKt;->ignoreAllSSLErrors(Lokhttp3/OkHttpClient$Builder;)Lokhttp3/OkHttpClient$Builder;

    :cond_83
    if-eqz v4, :cond_88

    .line 134
    invoke-virtual {v1, v4}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    .line 139
    :cond_88
    iget-object v2, v0, Lcom/lagradost/nicehttp/Requests;->defaultHeaders:Ljava/util/Map;

    move-object/from16 v3, p3

    invoke-static {v2, v3}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v12

    if-nez p4, :cond_96

    .line 140
    iget-object v2, v0, Lcom/lagradost/nicehttp/Requests;->defaultReferer:Ljava/lang/String;

    move-object v13, v2

    goto :goto_98

    :cond_96
    move-object/from16 v13, p4

    .line 142
    :goto_98
    iget-object v0, v0, Lcom/lagradost/nicehttp/Requests;->defaultCookies:Ljava/util/Map;

    move-object/from16 v2, p6

    invoke-static {v0, v2}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v15

    .line 147
    invoke-static/range {p12 .. p12}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v20

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v14, p5

    move-object/from16 v16, p7

    move-object/from16 v17, p8

    move-object/from16 v18, p9

    move-object/from16 v19, p10

    move-object/from16 v21, p13

    move-object/from16 v22, p18

    .line 136
    invoke-static/range {v10 .. v22}, Lcom/lagradost/nicehttp/RequestsKt;->requestCreator(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;Ljava/lang/Integer;Ljava/util/concurrent/TimeUnit;Lcom/lagradost/nicehttp/ResponseParser;)Lokhttp3/Request;

    move-result-object v0

    .line 152
    invoke-virtual {v1}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    move-object/from16 v1, p18

    .line 353
    iput-object v1, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->L$0:Ljava/lang/Object;

    iput-object v0, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->L$1:Ljava/lang/Object;

    iput v9, v6, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 354
    new-instance v2, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {v6}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v3

    invoke-direct {v2, v3, v9}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 360
    invoke-virtual {v2}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 361
    move-object v3, v2

    check-cast v3, Lkotlinx/coroutines/CancellableContinuation;

    .line 362
    new-instance v4, Lcom/lagradost/nicehttp/ContinuationCallback;

    invoke-direct {v4, v0, v3}, Lcom/lagradost/nicehttp/ContinuationCallback;-><init>(Lokhttp3/Call;Lkotlinx/coroutines/CancellableContinuation;)V

    .line 363
    move-object v5, v4

    check-cast v5, Lokhttp3/Callback;

    invoke-interface {v0, v5}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 364
    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-interface {v3, v4}, Lkotlinx/coroutines/CancellableContinuation;->invokeOnCancellation(Lkotlin/jvm/functions/Function1;)V

    .line 366
    invoke-virtual {v2}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object v5

    .line 353
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne v5, v0, :cond_f8

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_f8
    if-ne v5, v7, :cond_fb

    return-object v7

    :cond_fb
    move-object v0, v1

    .line 152
    :goto_fc
    check-cast v5, Lokhttp3/Response;

    .line 153
    new-instance v1, Lcom/lagradost/nicehttp/NiceResponse;

    invoke-direct {v1, v5, v0}, Lcom/lagradost/nicehttp/NiceResponse;-><init>(Lokhttp3/Response;Lcom/lagradost/nicehttp/ResponseParser;)V

    return-object v1
.end method

.method public static synthetic delete$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p19

    if-nez p20, :cond_b2

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 246
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 248
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 249
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    .line 250
    iget-object v7, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    move-object v8, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_47

    move-object v9, v4

    goto :goto_49

    :cond_47
    move-object/from16 v9, p8

    :goto_49
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    move-object v10, v4

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_57

    const/4 v11, 0x1

    goto :goto_59

    :cond_57
    move/from16 v11, p10

    :goto_59
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_60

    .line 255
    iget v13, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_62

    :cond_60
    move/from16 v13, p11

    :goto_62
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_69

    .line 256
    iget-object v14, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_6b

    :cond_69
    move-object/from16 v14, p12

    :goto_6b
    and-int/lit16 v15, v1, 0x1000

    move/from16 p3, v13

    if-eqz v15, :cond_75

    .line 257
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide v15, v12

    goto :goto_77

    :cond_75
    move-wide/from16 v15, p13

    :goto_77
    and-int/lit16 v12, v1, 0x2000

    if-eqz v12, :cond_7e

    move-object/from16 v17, v4

    goto :goto_80

    :cond_7e
    move-object/from16 v17, p15

    :goto_80
    and-int/lit16 v4, v1, 0x4000

    if-eqz v4, :cond_87

    const/16 v18, 0x1

    goto :goto_89

    :cond_87
    move/from16 v18, p16

    :goto_89
    const v4, 0x8000

    and-int/2addr v1, v4

    if-eqz v1, :cond_94

    .line 260
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v19, v1

    goto :goto_96

    :cond_94
    move-object/from16 v19, p17

    :goto_96
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move/from16 v11, p3

    move-object v12, v14

    move-wide v13, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, p18

    .line 244
    invoke-virtual/range {v0 .. v18}, Lcom/lagradost/nicehttp/Requests;->delete(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_b2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: delete"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic get$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 33

    move-object/from16 v0, p0

    move/from16 v1, p15

    if-nez p16, :cond_82

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 163
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 165
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 166
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    const/4 v8, 0x1

    if-eqz v7, :cond_37

    move v7, v8

    goto :goto_39

    :cond_37
    move/from16 v7, p6

    :goto_39
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_40

    .line 168
    iget v9, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_42

    :cond_40
    move/from16 v9, p7

    :goto_42
    and-int/lit16 v10, v1, 0x80

    if-eqz v10, :cond_49

    .line 169
    iget-object v10, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_4b

    :cond_49
    move-object/from16 v10, p8

    :goto_4b
    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_52

    .line 170
    iget-wide v11, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    goto :goto_54

    :cond_52
    move-wide/from16 v11, p9

    :goto_54
    and-int/lit16 v13, v1, 0x200

    if-eqz v13, :cond_5a

    move-object v13, v4

    goto :goto_5c

    :cond_5a
    move-object/from16 v13, p11

    :goto_5c
    and-int/lit16 v4, v1, 0x400

    if-eqz v4, :cond_62

    move v14, v8

    goto :goto_64

    :cond_62
    move/from16 v14, p12

    :goto_64
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_6c

    .line 173
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object v15, v1

    goto :goto_6e

    :cond_6c
    move-object/from16 v15, p13

    :goto_6e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v9

    move-object v8, v10

    move-wide v9, v11

    move-object v11, v13

    move v12, v14

    move-object v13, v15

    move-object/from16 v14, p14

    .line 161
    invoke-virtual/range {v0 .. v14}, Lcom/lagradost/nicehttp/Requests;->get(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_82
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: get"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic head$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 33

    move-object/from16 v0, p0

    move/from16 v1, p15

    if-nez p16, :cond_82

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 275
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 277
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 278
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    const/4 v8, 0x1

    if-eqz v7, :cond_37

    move v7, v8

    goto :goto_39

    :cond_37
    move/from16 v7, p6

    :goto_39
    and-int/lit8 v9, v1, 0x40

    if-eqz v9, :cond_40

    .line 280
    iget v9, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_42

    :cond_40
    move/from16 v9, p7

    :goto_42
    and-int/lit16 v10, v1, 0x80

    if-eqz v10, :cond_49

    .line 281
    iget-object v10, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_4b

    :cond_49
    move-object/from16 v10, p8

    :goto_4b
    and-int/lit16 v11, v1, 0x100

    if-eqz v11, :cond_52

    .line 282
    iget-wide v11, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    goto :goto_54

    :cond_52
    move-wide/from16 v11, p9

    :goto_54
    and-int/lit16 v13, v1, 0x200

    if-eqz v13, :cond_5a

    move-object v13, v4

    goto :goto_5c

    :cond_5a
    move-object/from16 v13, p11

    :goto_5c
    and-int/lit16 v4, v1, 0x400

    if-eqz v4, :cond_62

    move v14, v8

    goto :goto_64

    :cond_62
    move/from16 v14, p12

    :goto_64
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_6c

    .line 285
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object v15, v1

    goto :goto_6e

    :cond_6c
    move-object/from16 v15, p13

    :goto_6e
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move v6, v7

    move v7, v9

    move-object v8, v10

    move-wide v9, v11

    move-object v11, v13

    move v12, v14

    move-object v13, v15

    move-object/from16 v14, p14

    .line 273
    invoke-virtual/range {v0 .. v14}, Lcom/lagradost/nicehttp/Requests;->head(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_82
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: head"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic options$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p19

    if-nez p20, :cond_b2

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 329
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 331
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 332
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    .line 333
    iget-object v7, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    move-object v8, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_47

    move-object v9, v4

    goto :goto_49

    :cond_47
    move-object/from16 v9, p8

    :goto_49
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    move-object v10, v4

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_57

    const/4 v11, 0x1

    goto :goto_59

    :cond_57
    move/from16 v11, p10

    :goto_59
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_60

    .line 338
    iget v13, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_62

    :cond_60
    move/from16 v13, p11

    :goto_62
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_69

    .line 339
    iget-object v14, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_6b

    :cond_69
    move-object/from16 v14, p12

    :goto_6b
    and-int/lit16 v15, v1, 0x1000

    move/from16 p3, v13

    if-eqz v15, :cond_75

    .line 340
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide v15, v12

    goto :goto_77

    :cond_75
    move-wide/from16 v15, p13

    :goto_77
    and-int/lit16 v12, v1, 0x2000

    if-eqz v12, :cond_7e

    move-object/from16 v17, v4

    goto :goto_80

    :cond_7e
    move-object/from16 v17, p15

    :goto_80
    and-int/lit16 v4, v1, 0x4000

    if-eqz v4, :cond_87

    const/16 v18, 0x1

    goto :goto_89

    :cond_87
    move/from16 v18, p16

    :goto_89
    const v4, 0x8000

    and-int/2addr v1, v4

    if-eqz v1, :cond_94

    .line 343
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v19, v1

    goto :goto_96

    :cond_94
    move-object/from16 v19, p17

    :goto_96
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move/from16 v11, p3

    move-object v12, v14

    move-wide v13, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, p18

    .line 327
    invoke-virtual/range {v0 .. v18}, Lcom/lagradost/nicehttp/Requests;->options(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_b2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: options"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic patch$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p19

    if-nez p20, :cond_b2

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 300
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 302
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 303
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    .line 304
    iget-object v7, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    move-object v8, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_47

    move-object v9, v4

    goto :goto_49

    :cond_47
    move-object/from16 v9, p8

    :goto_49
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    move-object v10, v4

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_57

    const/4 v11, 0x1

    goto :goto_59

    :cond_57
    move/from16 v11, p10

    :goto_59
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_60

    .line 309
    iget v13, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_62

    :cond_60
    move/from16 v13, p11

    :goto_62
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_69

    .line 310
    iget-object v14, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_6b

    :cond_69
    move-object/from16 v14, p12

    :goto_6b
    and-int/lit16 v15, v1, 0x1000

    move/from16 p3, v13

    if-eqz v15, :cond_75

    .line 311
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide v15, v12

    goto :goto_77

    :cond_75
    move-wide/from16 v15, p13

    :goto_77
    and-int/lit16 v12, v1, 0x2000

    if-eqz v12, :cond_7e

    move-object/from16 v17, v4

    goto :goto_80

    :cond_7e
    move-object/from16 v17, p15

    :goto_80
    and-int/lit16 v4, v1, 0x4000

    if-eqz v4, :cond_87

    const/16 v18, 0x1

    goto :goto_89

    :cond_87
    move/from16 v18, p16

    :goto_89
    const v4, 0x8000

    and-int/2addr v1, v4

    if-eqz v1, :cond_94

    .line 314
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v19, v1

    goto :goto_96

    :cond_94
    move-object/from16 v19, p17

    :goto_96
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move/from16 v11, p3

    move-object v12, v14

    move-wide v13, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, p18

    .line 298
    invoke-virtual/range {v0 .. v18}, Lcom/lagradost/nicehttp/Requests;->patch(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_b2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: patch"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic post$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p19

    if-nez p20, :cond_b2

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 188
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 190
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 191
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    .line 192
    iget-object v7, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    move-object v8, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_47

    move-object v9, v4

    goto :goto_49

    :cond_47
    move-object/from16 v9, p8

    :goto_49
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    move-object v10, v4

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_57

    const/4 v11, 0x1

    goto :goto_59

    :cond_57
    move/from16 v11, p10

    :goto_59
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_60

    .line 197
    iget v13, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_62

    :cond_60
    move/from16 v13, p11

    :goto_62
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_69

    .line 198
    iget-object v14, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_6b

    :cond_69
    move-object/from16 v14, p12

    :goto_6b
    and-int/lit16 v15, v1, 0x1000

    move/from16 p3, v13

    if-eqz v15, :cond_75

    .line 199
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide v15, v12

    goto :goto_77

    :cond_75
    move-wide/from16 v15, p13

    :goto_77
    and-int/lit16 v12, v1, 0x2000

    if-eqz v12, :cond_7e

    move-object/from16 v17, v4

    goto :goto_80

    :cond_7e
    move-object/from16 v17, p15

    :goto_80
    and-int/lit16 v4, v1, 0x4000

    if-eqz v4, :cond_87

    const/16 v18, 0x1

    goto :goto_89

    :cond_87
    move/from16 v18, p16

    :goto_89
    const v4, 0x8000

    and-int/2addr v1, v4

    if-eqz v1, :cond_94

    .line 202
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v19, v1

    goto :goto_96

    :cond_94
    move-object/from16 v19, p17

    :goto_96
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move/from16 v11, p3

    move-object v12, v14

    move-wide v13, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, p18

    .line 186
    invoke-virtual/range {v0 .. v18}, Lcom/lagradost/nicehttp/Requests;->post(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_b2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: post"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic put$default(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 41

    move-object/from16 v0, p0

    move/from16 v1, p19

    if-nez p20, :cond_b2

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_f

    .line 217
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    goto :goto_11

    :cond_f
    move-object/from16 v2, p2

    :goto_11
    and-int/lit8 v3, v1, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move-object v3, v4

    goto :goto_1a

    :cond_18
    move-object/from16 v3, p3

    :goto_1a
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_23

    .line 219
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    goto :goto_25

    :cond_23
    move-object/from16 v5, p4

    :goto_25
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_2e

    .line 220
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    goto :goto_30

    :cond_2e
    move-object/from16 v6, p5

    :goto_30
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_37

    .line 221
    iget-object v7, v0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    goto :goto_39

    :cond_37
    move-object/from16 v7, p6

    :goto_39
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_3f

    move-object v8, v4

    goto :goto_41

    :cond_3f
    move-object/from16 v8, p7

    :goto_41
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_47

    move-object v9, v4

    goto :goto_49

    :cond_47
    move-object/from16 v9, p8

    :goto_49
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_4f

    move-object v10, v4

    goto :goto_51

    :cond_4f
    move-object/from16 v10, p9

    :goto_51
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_57

    const/4 v11, 0x1

    goto :goto_59

    :cond_57
    move/from16 v11, p10

    :goto_59
    and-int/lit16 v13, v1, 0x400

    if-eqz v13, :cond_60

    .line 226
    iget v13, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    goto :goto_62

    :cond_60
    move/from16 v13, p11

    :goto_62
    and-int/lit16 v14, v1, 0x800

    if-eqz v14, :cond_69

    .line 227
    iget-object v14, v0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    goto :goto_6b

    :cond_69
    move-object/from16 v14, p12

    :goto_6b
    and-int/lit16 v15, v1, 0x1000

    move/from16 p3, v13

    if-eqz v15, :cond_75

    .line 228
    iget-wide v12, v0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    move-wide v15, v12

    goto :goto_77

    :cond_75
    move-wide/from16 v15, p13

    :goto_77
    and-int/lit16 v12, v1, 0x2000

    if-eqz v12, :cond_7e

    move-object/from16 v17, v4

    goto :goto_80

    :cond_7e
    move-object/from16 v17, p15

    :goto_80
    and-int/lit16 v4, v1, 0x4000

    if-eqz v4, :cond_87

    const/16 v18, 0x1

    goto :goto_89

    :cond_87
    move/from16 v18, p16

    :goto_89
    const v4, 0x8000

    and-int/2addr v1, v4

    if-eqz v1, :cond_94

    .line 231
    iget-object v1, v0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    move-object/from16 v19, v1

    goto :goto_96

    :cond_94
    move-object/from16 v19, p17

    :goto_96
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v11

    move/from16 v11, p3

    move-object v12, v14

    move-wide v13, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, p18

    .line 215
    invoke-virtual/range {v0 .. v18}, Lcom/lagradost/nicehttp/Requests;->put(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_b2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: put"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 21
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static/range {p0 .. p19}, Lcom/lagradost/nicehttp/Requests;->custom$suspendImpl(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final delete(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    move/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    .line 263
    const-string v1, "DELETE"

    .line 262
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final get(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            ">;ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    move-wide/from16 v14, p9

    move-object/from16 v16, p11

    move/from16 v17, p12

    move-object/from16 v18, p13

    move-object/from16 v19, p14

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 175
    const-string v1, "GET"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getBaseClient()Lokhttp3/OkHttpClient;
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->baseClient:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method public final getDefaultCacheTime()I
    .registers 2

    .line 81
    iget v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    return v0
.end method

.method public final getDefaultCacheTimeUnit()Ljava/util/concurrent/TimeUnit;
    .registers 2

    .line 82
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    return-object v0
.end method

.method public final getDefaultCookies()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultCookies:Ljava/util/Map;

    return-object v0
.end method

.method public final getDefaultData()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    return-object v0
.end method

.method public final getDefaultHeaders()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultHeaders:Ljava/util/Map;

    return-object v0
.end method

.method public final getDefaultReferer()Ljava/lang/String;
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultReferer:Ljava/lang/String;

    return-object v0
.end method

.method public final getDefaultTimeOut()J
    .registers 3

    .line 83
    iget-wide v0, p0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    return-wide v0
.end method

.method public final getResponseParser()Lcom/lagradost/nicehttp/ResponseParser;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    return-object v0
.end method

.method public final head(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            ">;ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    move-wide/from16 v14, p9

    move-object/from16 v16, p11

    move/from16 v17, p12

    move-object/from16 v18, p13

    move-object/from16 v19, p14

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 287
    const-string v1, "HEAD"

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final options(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    move/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    .line 346
    const-string v1, "OPTIONS"

    .line 345
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final patch(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    move/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    .line 317
    const-string v1, "PATCH"

    .line 316
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final post(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    move/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    .line 205
    const-string v1, "POST"

    .line 204
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final put(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
            "ZI",
            "Ljava/util/concurrent/TimeUnit;",
            "J",
            "Lokhttp3/Interceptor;",
            "Z",
            "Lcom/lagradost/nicehttp/ResponseParser;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/NiceResponse;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move-object/from16 v16, p15

    move/from16 v17, p16

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    .line 234
    const-string v1, "PUT"

    .line 233
    invoke-virtual/range {v0 .. v19}, Lcom/lagradost/nicehttp/Requests;->custom(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final setBaseClient(Lokhttp3/OkHttpClient;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->baseClient:Lokhttp3/OkHttpClient;

    return-void
.end method

.method public final setDefaultCacheTime(I)V
    .registers 2

    .line 81
    iput p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTime:I

    return-void
.end method

.method public final setDefaultCacheTimeUnit(Ljava/util/concurrent/TimeUnit;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultCacheTimeUnit:Ljava/util/concurrent/TimeUnit;

    return-void
.end method

.method public final setDefaultCookies(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultCookies:Ljava/util/Map;

    return-void
.end method

.method public final setDefaultData(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultData:Ljava/util/Map;

    return-void
.end method

.method public final setDefaultHeaders(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultHeaders:Ljava/util/Map;

    return-void
.end method

.method public final setDefaultReferer(Ljava/lang/String;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultReferer:Ljava/lang/String;

    return-void
.end method

.method public final setDefaultTimeOut(J)V
    .registers 3

    .line 83
    iput-wide p1, p0, Lcom/lagradost/nicehttp/Requests;->defaultTimeOut:J

    return-void
.end method

.method public final setResponseParser(Lcom/lagradost/nicehttp/ResponseParser;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests;->responseParser:Lcom/lagradost/nicehttp/ResponseParser;

    return-void
.end method

###### Class com.lagradost.nicehttp.Requests.Companion (com.lagradost.nicehttp.Requests$Companion)
.class public final Lcom/lagradost/nicehttp/Requests$Companion;
.super Ljava/lang/Object;
.source "Requests.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lagradost/nicehttp/Requests;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRequests.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Requests.kt\ncom/lagradost/nicehttp/Requests$Companion\n+ 2 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,351:1\n314#2,11:352\n*S KotlinDebug\n*F\n+ 1 Requests.kt\ncom/lagradost/nicehttp/Requests$Companion\n*L\n88#1:352,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u0004*\u00020\u0005H\u0086H\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/lagradost/nicehttp/Requests$Companion;",
        "",
        "()V",
        "await",
        "Lokhttp3/Response;",
        "Lokhttp3/Call;",
        "(Lokhttp3/Call;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "library"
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

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/lagradost/nicehttp/Requests$Companion;-><init>()V

    return-void
.end method

.method private final await$$forInline(Lokhttp3/Call;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Call;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lokhttp3/Response;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 352
    invoke-static {v0}, Lkotlin/jvm/internal/InlineMarker;->mark(I)V

    move-object v0, p2

    check-cast v0, Lkotlin/coroutines/Continuation;

    .line 353
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {p2}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 359
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 360
    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CancellableContinuation;

    .line 89
    new-instance v3, Lcom/lagradost/nicehttp/ContinuationCallback;

    invoke-direct {v3, p1, v1}, Lcom/lagradost/nicehttp/ContinuationCallback;-><init>(Lokhttp3/Call;Lkotlinx/coroutines/CancellableContinuation;)V

    .line 90
    move-object v4, v3

    check-cast v4, Lokhttp3/Callback;

    invoke-interface {p1, v4}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 91
    check-cast v3, Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, v3}, Lkotlinx/coroutines/CancellableContinuation;->invokeOnCancellation(Lkotlin/jvm/functions/Function1;)V

    .line 92
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 361
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 352
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_36

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_36
    invoke-static {v2}, Lkotlin/jvm/internal/InlineMarker;->mark(I)V

    return-object p1
.end method


# virtual methods
.method public final await(Lokhttp3/Call;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Call;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lokhttp3/Response;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 353
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {p2}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 359
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 360
    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CancellableContinuation;

    .line 89
    new-instance v2, Lcom/lagradost/nicehttp/ContinuationCallback;

    invoke-direct {v2, p1, v1}, Lcom/lagradost/nicehttp/ContinuationCallback;-><init>(Lokhttp3/Call;Lkotlinx/coroutines/CancellableContinuation;)V

    .line 90
    move-object v3, v2

    check-cast v3, Lokhttp3/Callback;

    invoke-interface {p1, v3}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    .line 91
    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/CancellableContinuation;->invokeOnCancellation(Lkotlin/jvm/functions/Function1;)V

    .line 361
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 352
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_2d

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_2d
    return-object p1
.end method

###### Class com.lagradost.nicehttp.Requests.AnonymousClass1 (com.lagradost.nicehttp.Requests$custom$1)
.class final Lcom/lagradost/nicehttp/Requests$custom$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "Requests.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lagradost/nicehttp/Requests;->custom$suspendImpl(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "com.lagradost.nicehttp.Requests"
    f = "Requests.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x161
    }
    m = "custom$suspendImpl"
    n = {
        "responseParser",
        "$this$await$iv"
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

.field final synthetic this$0:Lcom/lagradost/nicehttp/Requests;


# direct methods
.method constructor <init>(Lcom/lagradost/nicehttp/Requests;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lagradost/nicehttp/Requests;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/lagradost/nicehttp/Requests$custom$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/lagradost/nicehttp/Requests$custom$1;->this$0:Lcom/lagradost/nicehttp/Requests;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lcom/lagradost/nicehttp/Requests$custom$1;->result:Ljava/lang/Object;

    iget v1, v0, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    const/high16 v2, -0x80000000

    or-int/2addr v1, v2

    iput v1, v0, Lcom/lagradost/nicehttp/Requests$custom$1;->label:I

    iget-object v2, v0, Lcom/lagradost/nicehttp/Requests$custom$1;->this$0:Lcom/lagradost/nicehttp/Requests;

    const/16 v20, 0x0

    move-object/from16 v21, v0

    check-cast v21, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v2 .. v21}, Lcom/lagradost/nicehttp/Requests;->custom$suspendImpl(Lcom/lagradost/nicehttp/Requests;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Lokhttp3/RequestBody;ZILjava/util/concurrent/TimeUnit;JLokhttp3/Interceptor;ZLcom/lagradost/nicehttp/ResponseParser;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method
