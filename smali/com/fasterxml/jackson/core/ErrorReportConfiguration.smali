###### Class com.fasterxml.jackson.core.ErrorReportConfiguration (com.fasterxml.jackson.core.ErrorReportConfiguration)
.class public Lcom/fasterxml/jackson/core/ErrorReportConfiguration;
.super Ljava/lang/Object;
.source "ErrorReportConfiguration.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
    }
.end annotation


# static fields
.field private static DEFAULT:Lcom/fasterxml/jackson/core/ErrorReportConfiguration; = null

.field public static final DEFAULT_MAX_ERROR_TOKEN_LENGTH:I = 0x100

.field public static final DEFAULT_MAX_RAW_CONTENT_LENGTH:I = 0x1f4

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field protected final _maxErrorTokenLength:I

.field protected final _maxRawContentLength:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 47
    new-instance v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    const/16 v1, 0x100

    const/16 v2, 0x1f4

    invoke-direct {v0, v1, v2}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;-><init>(II)V

    sput-object v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->DEFAULT:Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    return-void
.end method

.method protected constructor <init>(II)V
    .registers 3

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 136
    iput p1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxErrorTokenLength:I

    .line 137
    iput p2, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxRawContentLength:I

    return-void
.end method

.method public static builder()Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
    .registers 1

    .line 141
    new-instance v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;

    invoke-direct {v0}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;-><init>()V

    return-object v0
.end method

.method public static defaults()Lcom/fasterxml/jackson/core/ErrorReportConfiguration;
    .registers 1

    .line 149
    sget-object v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->DEFAULT:Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    return-object v0
.end method

.method public static overrideDefaultErrorReportConfiguration(Lcom/fasterxml/jackson/core/ErrorReportConfiguration;)V
    .registers 3

    if-nez p0, :cond_e

    .line 68
    new-instance p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    const/16 v0, 0x100

    const/16 v1, 0x1f4

    invoke-direct {p0, v0, v1}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;-><init>(II)V

    sput-object p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->DEFAULT:Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    goto :goto_10

    .line 70
    :cond_e
    sput-object p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->DEFAULT:Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    :goto_10
    return-void
.end method

.method static validateMaxErrorTokenLength(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-ltz p0, :cond_3

    return-void

    .line 199
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 200
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Value of maxErrorTokenLength (%d) cannot be negative"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static validateMaxRawContentLength(I)V
    .registers 3

    if-ltz p0, :cond_3

    return-void

    .line 206
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 207
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "Value of maxRawContentLength (%d) cannot be negative"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getMaxErrorTokenLength()I
    .registers 2

    .line 172
    iget v0, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxErrorTokenLength:I

    return v0
.end method

.method public getMaxRawContentLength()I
    .registers 2

    .line 182
    iget v0, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxRawContentLength:I

    return v0
.end method

.method public rebuild()Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
    .registers 2

    .line 156
    new-instance v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;

    invoke-direct {v0, p0}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;-><init>(Lcom/fasterxml/jackson/core/ErrorReportConfiguration;)V

    return-object v0
.end method

###### Class com.fasterxml.jackson.core.ErrorReportConfiguration.Builder (com.fasterxml.jackson.core.ErrorReportConfiguration$Builder)
.class public final Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
.super Ljava/lang/Object;
.source "ErrorReportConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/core/ErrorReportConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private maxErrorTokenLength:I

.field private maxRawContentLength:I


# direct methods
.method constructor <init>()V
    .registers 3

    const/16 v0, 0x100

    const/16 v1, 0x1f4

    .line 111
    invoke-direct {p0, v0, v1}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;-><init>(II)V

    return-void
.end method

.method constructor <init>(II)V
    .registers 3

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput p1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxErrorTokenLength:I

    .line 116
    iput p2, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxRawContentLength:I

    return-void
.end method

.method constructor <init>(Lcom/fasterxml/jackson/core/ErrorReportConfiguration;)V
    .registers 3

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iget v0, p1, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxErrorTokenLength:I

    iput v0, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxErrorTokenLength:I

    .line 121
    iget p1, p1, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->_maxRawContentLength:I

    iput p1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxRawContentLength:I

    return-void
.end method


# virtual methods
.method public build()Lcom/fasterxml/jackson/core/ErrorReportConfiguration;
    .registers 4

    .line 125
    new-instance v0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;

    iget v1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxErrorTokenLength:I

    iget v2, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxRawContentLength:I

    invoke-direct {v0, v1, v2}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;-><init>(II)V

    return-object v0
.end method

.method public maxErrorTokenLength(I)Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
    .registers 2

    .line 92
    invoke-static {p1}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->validateMaxErrorTokenLength(I)V

    .line 93
    iput p1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxErrorTokenLength:I

    return-object p0
.end method

.method public maxRawContentLength(I)Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;
    .registers 2

    .line 105
    invoke-static {p1}, Lcom/fasterxml/jackson/core/ErrorReportConfiguration;->validateMaxRawContentLength(I)V

    .line 106
    iput p1, p0, Lcom/fasterxml/jackson/core/ErrorReportConfiguration$Builder;->maxRawContentLength:I

    return-object p0
.end method
