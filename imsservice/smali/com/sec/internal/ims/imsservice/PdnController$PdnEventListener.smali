.class public interface abstract Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;
.super Ljava/lang/Object;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PdnController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "PdnEventListener"
.end annotation


# virtual methods
.method public abstract onConnected(ILandroid/net/Network;)V
.end method

.method public abstract onDisconnected(IZ)V
.end method

.method public abstract onLocalIpChanged(IZ)V
.end method

.method public abstract onPcscfAddressChanged(ILjava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract onResumed(I)V
.end method

.method public abstract onResumedBySnapshot(I)V
.end method

.method public abstract onSuspended(I)V
.end method

.method public abstract onSuspendedBySnapshot(I)V
.end method
