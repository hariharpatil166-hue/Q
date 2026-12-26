###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonAnyFormatVisitor (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonAnyFormatVisitor)
.class public interface abstract Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonAnyFormatVisitor;
.super Ljava/lang/Object;
.source "JsonAnyFormatVisitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonAnyFormatVisitor$Base;
    }
.end annotation

###### Class com.fasterxml.jackson.databind.jsonFormatVisitors.JsonAnyFormatVisitor.Base (com.fasterxml.jackson.databind.jsonFormatVisitors.JsonAnyFormatVisitor$Base)
.class public Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonAnyFormatVisitor$Base;
.super Ljava/lang/Object;
.source "JsonAnyFormatVisitor.java"

# interfaces
.implements Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonAnyFormatVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fasterxml/jackson/databind/jsonFormatVisitors/JsonAnyFormatVisitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Base"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
