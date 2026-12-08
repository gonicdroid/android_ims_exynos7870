.class Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;
.super Ljava/lang/Object;
.source "UtServiceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V
    .locals 0
    .param p1, "this$1"    # Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    .line 4006
    iput-object p1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(ILandroid/net/Network;)V
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "network"    # Landroid/net/Network;

    .line 4009
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConnected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4010
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    if-ne p1, v0, :cond_1

    if-eqz p2, :cond_1

    .line 4011
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {p2}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2902(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Ljavax/net/SocketFactory;)Ljavax/net/SocketFactory;

    .line 4012
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Landroid/net/Network;)Landroid/net/Network;

    .line 4014
    const/4 v0, 0x0

    .line 4015
    .local v0, "apnName":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v1, v1, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v1

    .line 4016
    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 4017
    .local v1, "connectivityManager":Landroid/net/ConnectivityManager;
    invoke-virtual {v1, p2}, Landroid/net/ConnectivityManager;->getNetworkInfo(Landroid/net/Network;)Landroid/net/NetworkInfo;

    move-result-object v2

    .line 4018
    .local v2, "networkInfo":Landroid/net/NetworkInfo;
    if-eqz v2, :cond_0

    .line 4019
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->getExtraInfo()Ljava/lang/String;

    move-result-object v0

    .line 4021
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    iget-object v4, v3, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->this$0:Lcom/sec/internal/ims/ss/UtServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/ss/UtServiceModule;->access$1200(Lcom/sec/internal/ims/ss/UtServiceModule;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v5}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v5

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v5

    invoke-static {v4, v0, v5}, Lcom/sec/internal/ims/ss/ApnSettings;->load(Landroid/content/Context;Ljava/lang/String;I)Lcom/sec/internal/ims/ss/ApnSettings;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7102(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Lcom/sec/internal/ims/ss/ApnSettings;)Lcom/sec/internal/ims/ss/ApnSettings;

    .line 4023
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v3}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7200(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)V

    .line 4024
    iget-object v3, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 4025
    .end local v0    # "apnName":Ljava/lang/String;
    .end local v1    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v2    # "networkInfo":Landroid/net/NetworkInfo;
    goto :goto_0

    .line 4026
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    const-string v1, "networkType mismatched or null network!"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4028
    :goto_0
    return-void
.end method

.method public onDisconnected(IZ)V
    .locals 3
    .param p1, "networkType"    # I
    .param p2, "isPdnUp"    # Z

    .line 4032
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDisconnected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4033
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2902(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Ljavax/net/SocketFactory;)Ljavax/net/SocketFactory;

    .line 4034
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$7002(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Landroid/net/Network;)Landroid/net/Network;

    .line 4035
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-virtual {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->disconnectPdn()V

    .line 4036
    return-void
.end method

.method public onLocalIpChanged(IZ)V
    .locals 0
    .param p1, "networkType"    # I
    .param p2, "isStackedIpChanged"    # Z

    .line 4052
    return-void
.end method

.method public onPcscfAddressChanged(ILjava/util/List;)V
    .locals 0
    .param p1, "networkType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 4048
    .local p2, "pcscf":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method

.method public onResumed(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 4056
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 4057
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResumed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4058
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 4059
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5300(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4060
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5302(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 4061
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->sendMessage(Landroid/os/Message;)V

    .line 4064
    :cond_0
    return-void
.end method

.method public onResumedBySnapshot(I)V
    .locals 0
    .param p1, "networkType"    # I

    .line 4074
    return-void
.end method

.method public onSuspended(I)V
    .locals 3
    .param p1, "networkType"    # I

    .line 4040
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$2000(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 4041
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    invoke-static {v0}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$500(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSuspended "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UtServiceModule"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 4042
    iget-object v0, p0, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine$4;->this$1:Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;->access$5202(Lcom/sec/internal/ims/ss/UtServiceModule$UtStateMachine;Z)Z

    .line 4044
    :cond_0
    return-void
.end method

.method public onSuspendedBySnapshot(I)V
    .locals 0
    .param p1, "networkType"    # I

    .line 4069
    return-void
.end method
