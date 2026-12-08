.class public interface abstract Lcom/sec/internal/ims/presence/IPresenceStackInterface;
.super Ljava/lang/Object;
.source "IPresenceStackInterface.java"


# virtual methods
.method public abstract publish(Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;I)V
.end method

.method public abstract registerForPresenceInfo(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForPublishFailure(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract registerForWatcherInfo(Landroid/os/Handler;ILjava/lang/Object;)V
.end method

.method public abstract subscribe(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;)V
.end method

.method public abstract subscribe(Lcom/sec/ims/util/ImsUri;ZLandroid/os/Message;Ljava/lang/String;I)V
.end method

.method public abstract subscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
.end method

.method public abstract subscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;)V
.end method

.method public abstract subscribeList(Ljava/util/List;Lcom/sec/ims/presence/Constants$SubscribeEventType;ZLandroid/os/Message;Ljava/lang/String;ZII)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/presence/Constants$SubscribeEventType;",
            "Z",
            "Landroid/os/Message;",
            "Ljava/lang/String;",
            "ZII)V"
        }
    .end annotation
.end method

.method public abstract unpublish(I)V
.end method

.method public abstract unsubscribe(Lcom/sec/ims/util/ImsUri;I)V
.end method

.method public abstract unsubscribeList(Lcom/sec/ims/presence/Constants$ListType;Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
.end method

.method public abstract unsubscribeList(Lcom/sec/ims/presence/Constants$SubscribeEventType;)V
.end method

.method public abstract updateServiceVersion(ILjava/util/HashMap;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
