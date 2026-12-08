.class public interface abstract Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;
.super Ljava/lang/Object;
.source "IAPICallFlowListener.java"


# virtual methods
.method public abstract onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
.end method

.method public abstract onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
.end method

.method public abstract onFailedCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
.end method

.method public abstract onFailedEvent(ILjava/lang/Object;)V
.end method

.method public abstract onFixedFlow(I)V
.end method

.method public abstract onFixedFlowWithMessage(Landroid/os/Message;)V
.end method

.method public abstract onGoToEvent(ILjava/lang/Object;)V
.end method

.method public abstract onMoveOnToNext(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/Object;)V
.end method

.method public abstract onOverRequest(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;I)V
.end method

.method public abstract onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;)V
.end method

.method public abstract onSuccessfulCall(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;Ljava/lang/String;)V
.end method

.method public abstract onSuccessfulEvent(Lcom/sec/internal/ims/cmstore/interfaces/IHttpAPICommonInterface;ILjava/lang/Object;)V
.end method
