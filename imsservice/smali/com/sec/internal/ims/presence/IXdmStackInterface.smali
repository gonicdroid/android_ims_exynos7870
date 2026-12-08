.class public interface abstract Lcom/sec/internal/ims/presence/IXdmStackInterface;
.super Ljava/lang/Object;
.source "IXdmStackInterface.java"


# virtual methods
.method public abstract addContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V
.end method

.method public abstract deleteContact(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/Constants$ListType;Landroid/os/Message;)V
.end method

.method public abstract putPermanentPresenceState(Ljava/util/List;Lcom/sec/ims/presence/PresenceInfo;Landroid/os/Message;)V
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
.end method

.method public abstract sanityCheckPresenceRules(Ljava/lang/String;)V
.end method
