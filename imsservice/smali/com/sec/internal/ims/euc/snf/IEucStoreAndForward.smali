.class public interface abstract Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward;
.super Ljava/lang/Object;
.source "IEucStoreAndForward.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;,
        Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;
    }
.end annotation


# virtual methods
.method public abstract forward(Ljava/lang/String;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method

.method public abstract sendResponse(Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;
.end method

.method public abstract sendResponse(Lcom/sec/internal/ims/euc/data/IEucData;Lcom/sec/internal/ims/euc/data/EucResponseData$Response;Ljava/lang/String;Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseCallback;)Lcom/sec/internal/ims/euc/snf/IEucStoreAndForward$IResponseHandle;
.end method

.method public abstract store(Ljava/lang/String;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
.end method
