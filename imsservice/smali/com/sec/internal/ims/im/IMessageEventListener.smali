.class public interface abstract Lcom/sec/internal/ims/im/IMessageEventListener;
.super Ljava/lang/Object;
.source "IMessageEventListener.java"


# virtual methods
.method public abstract onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
.end method

.method public abstract onMessageReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onMessageSendResponse(Lcom/sec/internal/ims/im/MessageBase;)V
.end method

.method public abstract onMessageSendResponseFailed(Ljava/lang/String;ILcom/sec/ims/util/ImsUri;ILjava/lang/String;)V
.end method

.method public abstract onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/MessageBase;)V
.end method

.method public abstract onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
.end method

.method public abstract onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
.end method
