.class public interface abstract Lcom/sec/internal/ims/gba/GbaServiceModule$GbaCallback;
.super Ljava/lang/Object;
.source "GbaServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/gba/GbaServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "GbaCallback"
.end annotation


# virtual methods
.method public abstract onComplete(Ljava/lang/String;Ljava/lang/String;ZLcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
.end method

.method public abstract onFail(Ljava/io/IOException;)V
.end method
