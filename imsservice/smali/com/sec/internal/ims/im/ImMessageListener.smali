.class public interface abstract Lcom/sec/internal/ims/im/ImMessageListener;
.super Ljava/lang/Object;
.source "ImMessageListener.java"


# virtual methods
.method public abstract onMessageReceived(Lcom/sec/internal/ims/im/ImMessage;)V
.end method

.method public abstract onMessageSendResponse(Lcom/sec/internal/ims/im/ImMessage;)V
.end method

.method public abstract onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/ImMessage;)V
.end method

.method public abstract onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
.end method

.method public abstract onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
.end method
