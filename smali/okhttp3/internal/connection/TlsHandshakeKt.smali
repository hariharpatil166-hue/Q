###### Class okhttp3.internal.connection.TlsHandshakeKt (okhttp3.internal.connection.TlsHandshakeKt)
.class public final Lokhttp3/internal/connection/TlsHandshakeKt;
.super Ljava/lang/Object;
.source "tlsHandshake.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u00012\n\u0010\u0002\u001a\u00060\u0003j\u0002`\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "retryTlsHandshake",
        "",
        "e",
        "Ljava/io/IOException;",
        "Lokio/IOException;",
        "okhttp"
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
.method public static final retryTlsHandshake(Ljava/io/IOException;)Z
    .registers 3

    const-string v0, "e"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    instance-of v0, p0, Ljava/net/ProtocolException;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    goto :goto_27

    .line 35
    :cond_b
    instance-of v0, p0, Ljava/io/InterruptedIOException;

    if-eqz v0, :cond_10

    goto :goto_27

    .line 38
    :cond_10
    instance-of v0, p0, Ljavax/net/ssl/SSLHandshakeException;

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Ljava/io/IOException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Ljava/security/cert/CertificateException;

    if-eqz v0, :cond_1d

    goto :goto_27

    .line 41
    :cond_1d
    instance-of v0, p0, Ljavax/net/ssl/SSLPeerUnverifiedException;

    if-eqz v0, :cond_22

    goto :goto_27

    .line 44
    :cond_22
    instance-of p0, p0, Ljavax/net/ssl/SSLException;

    if-eqz p0, :cond_27

    const/4 v1, 0x1

    :cond_27
    :goto_27
    return v1
.end method
