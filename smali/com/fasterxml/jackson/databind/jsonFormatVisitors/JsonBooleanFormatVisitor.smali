###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonBooleanFormatVisitor (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonBooleanFormatVisitor)
.class public interface abstract Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonBooleanFormatVisitor;
.super Ljava/lang/Object;
.source "JsonBooleanFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonBooleanFormatVisitor$Base;
    }
.end annotation

###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonBooleanFormatVisitor.Base (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonBooleanFormatVisitor$Base)
.class public Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonBooleanFormatVisitor$Base;
.super Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor$Base;
.source "JsonBooleanFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonBooleanFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonBooleanFormatVisitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Base"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonValueFormatVisitor$Base;-><init>()V

    return-void
.end method
