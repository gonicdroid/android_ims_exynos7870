.class Lcom/sec/internal/ims/ss/UtServiceModule$3;
.super Ljava/lang/Object;
.source "UtServiceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/ss/UtServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/ss/UtServiceModule;

    .line 1013
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCellLocationChanged(Landroid/telephony/CellLocation;I)V
    .locals 0
    .param p1, "location"    # Landroid/telephony/CellLocation;
    .param p2, "phoneId"    # I

    .line 1029
    return-void
.end method

.method public onDataConnectionStateChanged(IZI)V
    .locals 2
    .param p1, "networkType"    # I
    .param p2, "isWifiConnected"    # Z
    .param p3, "phoneId"    # I

    .line 1017
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataConnectionStateChanged(): networkType ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1018
    invoke-static {p1}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1017
    const-string v1, "UtServiceModule"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1020
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$300(Lcom/sec/internal/ims/ss/UtServiceModule;)Lcom/sec/internal/ims/imsservice/PdnController;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->getMobileDataRegState(I)I

    move-result v0

    if-nez v0, :cond_0

    .line 1021
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0, p3}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$400(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1022
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v0, p3}, Lcom/sec/internal/ims/ss/UtServiceModule;->querySimServDoc(I)I

    .line 1025
    :cond_0
    return-void
.end method

.method public onDefaultNetworkStateChanged(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1061
    return-void
.end method

.method public onEpdgConnected(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 1033
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$400(Lcom/sec/internal/ims/ss/UtServiceModule;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1034
    const-string v0, "UtServiceModule"

    const-string v1, "onEpdgConnected"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1035
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$3;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/ss/UtServiceModule;->querySimServDoc(I)I

    .line 1037
    :cond_0
    return-void
.end method

.method public onEpdgDeregisterRequested(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1049
    return-void
.end method

.method public onEpdgDisconnected(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1041
    return-void
.end method

.method public onEpdgIpsecDisconnected(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1057
    return-void
.end method

.method public onEpdgRegisterRequested(IZ)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "cdmaAvailability"    # Z

    .line 1045
    return-void
.end method

.method public onIKEAuthFAilure(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 1053
    return-void
.end method
