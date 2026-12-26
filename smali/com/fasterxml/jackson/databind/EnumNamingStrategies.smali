###### Class com.fasterxml.jackson.databind.EnumNamingStrategies (com.fasterxml.jackson.databind.EnumNamingStrategies)
.class public Lcom/fasterxml/jackson/databind/EnumNamingStrategies;
.super Ljava/lang/Object;
.source "EnumNamingStrategies.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.fasterxml.jackson.databind.EnumNamingStrategies.CamelCaseStrategy (com.fasterxml.jackson.databind.EnumNamingStrategies$CamelCaseStrategy)
.class public Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;
.super Ljava/lang/Object;
.source "EnumNamingStrategies.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/EnumNamingStrategy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/EnumNamingStrategies;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CamelCaseStrategy"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 55
    new-instance v0, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;

    invoke-direct {v0}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;-><init>()V

    sput-object v0, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->INSTANCE:Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static charToLowerCaseIfUpper(C)C
    .registers 2

    .line 126
    invoke-static {p0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    :cond_a
    return p0
.end method

.method private static charToUpperCaseIfLower(C)C
    .registers 2

    .line 122
    invoke-static {p0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result p0

    :cond_a
    return p0
.end method

.method private static indexIn(Ljava/lang/CharSequence;I)I
    .registers 5

    .line 92
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :goto_4
    if-ge p1, v0, :cond_12

    const/16 v1, 0x5f

    .line 94
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    if-ne v1, v2, :cond_f

    return p1

    :cond_f
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_12
    const/4 p0, -0x1

    return p0
.end method

.method private static normalizeWord(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 102
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 106
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->charToUpperCaseIfLower(C)C

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x1

    .line 108
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 109
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toLowerCase(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 113
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_1a

    .line 116
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->charToLowerCaseIfUpper(C)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 118
    :cond_1a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public convertEnumToExternalName(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    const/4 v1, -0x1

    const/4 v2, 0x0

    move v3, v1

    :cond_7
    add-int/lit8 v3, v3, 0x1

    .line 72
    invoke-static {p1, v3}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->indexIn(Ljava/lang/CharSequence;I)I

    move-result v3

    if-eq v3, v1, :cond_35

    if-nez v2, :cond_28

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x4

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 76
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_33

    .line 78
    :cond_28
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->normalizeWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_33
    add-int/lit8 v2, v3, 0x1

    :cond_35
    if-ne v3, v1, :cond_7

    if-nez v2, :cond_3e

    .line 85
    invoke-static {p1}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 87
    :cond_3e
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/fasterxml/jackson/databind/EnumNamingStrategies$CamelCaseStrategy;->normalizeWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
