.class public interface abstract Lcom/sec/internal/ims/util/httpclient/HttpRequestParams$HttpRequestCallback;
.super Ljava/lang/Object;
.source "HttpRequestParams.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "HttpRequestCallback"
.end annotation


# virtual methods
.method public abstract onComplete(Lcom/sec/internal/ims/util/httpclient/HttpResponseParams;)V
.end method

.method public abstract onFail(Ljava/io/IOException;)V
.end method
