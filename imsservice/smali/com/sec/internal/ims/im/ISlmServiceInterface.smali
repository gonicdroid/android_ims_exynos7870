.class public interface abstract Lcom/sec/internal/ims/im/ISlmServiceInterface;
.super Ljava/lang/Object;
.source "ISlmServiceInterface.java"


# virtual methods
.method public abstract acceptFtSlmMessage(Lcom/sec/internal/ims/im/event/AcceptFtSessionParams;)V
.end method

.method public abstract acceptSlmLMMSession(Lcom/sec/internal/ims/im/event/AcceptSlmLMMSessionParams;)V
.end method

.method public abstract cancelFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
.end method

.method public abstract registerForSlmImdnNotification(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSlmIncomingFileTransfer(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSlmIncomingMessage(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSlmLMMIncomingSession(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForSlmTransferProgress(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract rejectFtSlmMessage(Lcom/sec/internal/ims/im/event/RejectFtSessionParams;)V
.end method

.method public abstract rejectSlmLMMSession(Lcom/sec/internal/ims/im/event/RejectSlmLMMSessionParams;)V
.end method

.method public abstract sendFtSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmFileTransferParams;)V
.end method

.method public abstract sendSlmDeliveredNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
.end method

.method public abstract sendSlmDisplayedNotification(Lcom/sec/internal/ims/im/event/SendImdnParams;)V
.end method

.method public abstract sendSlmMessage(Lcom/sec/internal/ims/im/event/SendSlmMessageParams;)V
.end method

.method public abstract unregisterAllSLMFileTransferProgress()V
.end method

.method public abstract unregisterForSlmImdnNotification(Landroid/os/Handler;)V
.end method

.method public abstract unregisterForSlmIncomingFileTransfer(Landroid/os/Handler;)V
.end method

.method public abstract unregisterForSlmIncomingMessage(Landroid/os/Handler;)V
.end method

.method public abstract unregisterForSlmLMMIncomingSession(Landroid/os/Handler;)V
.end method

.method public abstract unregisterForSlmTransferProgress(Landroid/os/Handler;)V
.end method
