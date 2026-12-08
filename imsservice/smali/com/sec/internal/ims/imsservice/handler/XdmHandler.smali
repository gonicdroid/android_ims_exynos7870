.class public abstract Lcom/sec/internal/ims/imsservice/handler/XdmHandler;
.super Lcom/sec/internal/ims/imsservice/handler/BaseHandler;
.source "XdmHandler.java"

# interfaces
.implements Lcom/sec/internal/ims/presence/IXdmStackInterface;


# direct methods
.method protected constructor <init>(Landroid/os/Looper;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;

    .line 28
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/handler/BaseHandler;-><init>(Landroid/os/Looper;)V

    .line 29
    return-void
.end method


# virtual methods
.method public addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 37
    return-void
.end method

.method public deleteContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V
    .locals 0
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "listType"    # Lcom/sec/ims/presence/Constants$ListType;
    .param p3, "onComplete"    # Landroid/os/Message;

    .line 41
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 54
    iget v0, p1, Landroid/os/Message;->what:I

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/handler/XdmHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    return-void
.end method

.method public putPermanentPresenceState(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V
    .locals 0
    .param p2, "data"    # Lcom/sec/ims/presence/PresenceInfo;
    .param p3, "onComplete"    # Landroid/os/Message;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/presence/ServiceTuple;",
            ">;",
            "Lcom/sec/ims/presence/PresenceInfo;",
            "Landroid/os/Message;",
            ")V"
        }
    .end annotation

    .line 50
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/ServiceTuple;>;"
    return-void
.end method

.method public sanityCheckPresenceRules(Ljava/lang/String;)V
    .locals 0
    .param p1, "impu"    # Ljava/lang/String;

    .line 33
    return-void
.end method
