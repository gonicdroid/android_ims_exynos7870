.class public interface abstract Lcom/sec/internal/ims/euc/snf/IEucStoreAndForwardResponseData;
.super Ljava/lang/Object;
.source "IEucStoreAndForwardResponseData.java"


# virtual methods
.method public abstract getCallback()Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;
.end method

.method public abstract getEUCData()Lcom/sec/internal/ims/euc/data/IEucData;
.end method

.method public abstract getPIN()Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end method

.method public abstract getResponse()Lcom/sec/internal/ims/euc/data/EucResponseData$Response;
.end method

.method public abstract getResponseToWorkflowHandle()Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;
.end method
