###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonIntegerFormatVisitor (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonIntegerFormatVisitor)
.class public interface abstract Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonIntegerFormatVisitor;
.super Ljava/lang/Object;
.source "JsonIntegerFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonIntegerFormatVisitor$Base;
    }
.end annotation


# virtual methods
.method public abstract numberType(Lcom/fasterxml/jackson/core/JsonParser$NumberType;)V
.end method

###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonIntegerFormatVisitor.Base (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonIntegerFormatVisitor$Base)
.class public Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonIntegerFormatVisitor$Base;
.super Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor$Base;
.source "JsonIntegerFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonIntegerFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonIntegerFormatVisitor;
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
