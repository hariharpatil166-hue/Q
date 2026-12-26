###### Class com.fasterxml.jackson.core.io.doubleparser.AbstractBigIntegerParser (com.fasterxml.jackson.core.io.doubleparser.AbstractBigIntegerParser)
.class abstract Lcom/fasterxml/jackson/core/io/doubleparser/AbstractBigIntegerParser;
.super Lcom/fasterxml/jackson/core/io/doubleparser/AbstractNumberParser;
.source "AbstractBigIntegerParser.java"


# static fields
.field private static final MAX_DECIMAL_DIGITS:I = 0x268826a1

.field private static final MAX_HEX_DIGITS:I = 0x20000000

.field static final RECURSION_THRESHOLD:I = 0x190


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Lcom/fasterxml/jackson/core/io/doubleparser/AbstractNumberParser;-><init>()V

    return-void
.end method

.method protected static checkDecBigIntegerBounds(I)V
    .registers 2

    const v0, 0x268826a1

    if-gt p0, v0, :cond_6

    return-void

    .line 48
    :cond_6
    new-instance p0, Ljava/lang/NumberFormatException;

    const-string v0, "value exceeds limits"

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static checkHexBigIntegerBounds(I)V
    .registers 2

    const/high16 v0, 0x20000000

    if-gt p0, v0, :cond_5

    return-void

    .line 42
    :cond_5
    new-instance p0, Ljava/lang/NumberFormatException;

    const-string v0, "value exceeds limits"

    invoke-direct {p0, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method protected static hasManyDigits(I)Z
    .registers 2

    const/16 v0, 0x12

    if-le p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method
