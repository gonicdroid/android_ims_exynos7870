.class public interface abstract Lcom/sec/internal/ims/session/IMessagingSessionListener;
.super Ljava/lang/Object;
.source "IMessagingSessionListener.java"


# virtual methods
.method public abstract onIncomingSessionInvited(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;)V
.end method

.method public abstract onMessageReceived(Lcom/sec/internal/ims/im/ImSession;[BLjava/lang/String;)V
.end method

.method public abstract onMessagesFlushed(Lcom/sec/internal/ims/im/ImSession;)V
.end method

.method public abstract onStateChanged(Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
.end method
