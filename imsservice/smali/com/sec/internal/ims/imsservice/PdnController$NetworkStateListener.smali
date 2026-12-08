.class public interface abstract Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;
.super Ljava/lang/Object;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/PdnController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "NetworkStateListener"
.end annotation


# virtual methods
.method public abstract onCellLocationChanged(Landroid/telephony/CellLocation;I)V
.end method

.method public abstract onDataConnectionStateChanged(IZI)V
.end method

.method public abstract onDefaultNetworkStateChanged(I)V
.end method

.method public abstract onEpdgConnected(I)V
.end method

.method public abstract onEpdgDeregisterRequested(I)V
.end method

.method public abstract onEpdgDisconnected(I)V
.end method

.method public abstract onEpdgIpsecDisconnected(I)V
.end method

.method public abstract onEpdgRegisterRequested(IZ)V
.end method

.method public abstract onIKEAuthFAilure(I)V
.end method
