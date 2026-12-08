.class Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;
.super Ljava/lang/Object;
.source "RegistrationManagerBase.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    .line 322
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCellLocationChanged(Landroid/telephony/CellLocation;I)V
    .locals 3
    .param p1, "location"    # Landroid/telephony/CellLocation;
    .param p2, "phoneId"    # I

    .line 341
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x18

    const/4 v2, -0x1

    invoke-virtual {v0, v1, p2, v2, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 342
    return-void
.end method

.method public onDataConnectionStateChanged(IZI)V
    .locals 3
    .param p1, "networkType"    # I
    .param p2, "isWifiConnected"    # Z
    .param p3, "phoneId"    # I

    .line 326
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataConnectionStateChanged(): networkType ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    invoke-static {p1}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], isWifiConnected ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    const-string v1, "RegiMgrBase"

    invoke-static {v1, p3, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 331
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 332
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "networkType"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 333
    const-string v1, "isWifiConnected"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 334
    const-string/jumbo v1, "phoneId"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 336
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 337
    return-void
.end method

.method public onDefaultNetworkStateChanged(I)V
    .locals 5
    .param p1, "phoneId"    # I

    .line 384
    const-string v0, "RegiMgrBase"

    const-string v1, "onDefaultNetworkStateChanged: EVENT_TRY_REGISTER delayed"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 385
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getPendingRegistration(I)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v0

    .line 386
    .local v0, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-eqz v0, :cond_1

    .line 387
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 388
    .local v2, "pendingTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 389
    goto :goto_0

    .line 391
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {v1, v2, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->access$000(Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;Lcom/sec/internal/ims/imsservice/RegisterTask;I)Z

    .line 395
    .end local v2    # "pendingTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/4 v2, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    const-wide/16 v3, 0x7d0

    invoke-virtual {v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 396
    return-void
.end method

.method public onEpdgConnected(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 346
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x1a

    const/4 v2, -0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 347
    return-void
.end method

.method public onEpdgDeregisterRequested(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 367
    const-string v0, "RegiMgrBase"

    const-string v1, "onEpdgDeregister: epdg deregister requested"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 368
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x7c

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendDeregister(II)V

    .line 369
    return-void
.end method

.method public onEpdgDisconnected(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 351
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x1b

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 352
    return-void
.end method

.method public onEpdgIpsecDisconnected(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 362
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x36

    const/4 v2, -0x1

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 363
    return-void
.end method

.method public onEpdgRegisterRequested(IZ)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "cdmaAvailability"    # Z

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onEpdgRegister: cdmaAvailability : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiMgrBase"

    invoke-static {v1, p1, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 375
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->isCdmaAvailableForVoice()Z

    move-result v0

    if-eq v0, p2, :cond_0

    .line 376
    invoke-static {p1}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->setCdmaAvailableForVoice(Z)V

    .line 377
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    const/16 v1, 0x7b

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p1, v2, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 380
    :cond_0
    return-void
.end method

.method public onIKEAuthFAilure(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 356
    const-string v0, "RegiMgrBase"

    const-string v1, "onIKEAuthFAilure:"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 357
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$1;->this$0:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x34

    invoke-virtual {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->sendMessage(Landroid/os/Message;)Z

    .line 358
    return-void
.end method
