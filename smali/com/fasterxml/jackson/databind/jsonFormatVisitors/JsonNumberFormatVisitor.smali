###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonNumberFormatVisitor (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonNumberFormatVisitor)
.class public interface abstract Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonNumberFormatVisitor;
.super Ljava/lang/Object;
.source "JsonNumberFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonNumberFormatVisitor$Base;
    }
.end annotation


# virtual methods
.method public abstract numberType(Lcom/fasterxml/jackson/core/JsonParser$NumberType;)V
.end method

###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonNumberFormatVisitor.Base (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonNumberFormatVisitor$Base)
.class public Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonNumberFormatVisitor$Base;
.super Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor$Base;
.source "JsonNumberFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonNumberFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonNumberFormatVisitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Base"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor$Base;-><init>()V

    return-void
.end method


# virtual methods
.method public numberType(Lcom/fasterxml/jackson/core/JsonParser$NumberType;)V
    .registers 2

    return-void
.end method
