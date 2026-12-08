.class public interface abstract Lcom/sec/internal/ims/im/IFtEventListener;
.super Ljava/lang/Object;
.source "IFtEventListener.java"


# virtual methods
.method public abstract onCancelRequestFailed(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onFileResizingNeeded(Lcom/sec/internal/ims/im/FtMessage;J)V
.end method

.method public abstract onFileTransferAttached(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onFileTransferCreated(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onFileTransferReceived(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onImdnNotificationReceived(Lcom/sec/internal/ims/im/FtMessage;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
.end method

.method public abstract onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
.end method

.method public abstract onTransferCanceled(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onTransferCompleted(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onTransferProgressReceived(Lcom/sec/internal/ims/im/FtMessage;)V
.end method

.method public abstract onTransferStarted(Lcom/sec/internal/ims/im/FtMessage;)V
.end method
