.class Lcom/sec/internal/ims/volte2/VolteServiceModule$1;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"

# interfaces
.implements Lcom/sec/internal/ims/imsservice/PdnController$NetworkStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 382
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$1;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCellLocationChanged(Landroid/telephony/CellLocation;I)V
    .locals 3
    .param p1, "location"    # Landroid/telephony/CellLocation;
    .param p2, "phoneId"    # I

    .line 406
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCellLocationChanged, phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    return-void
.end method

.method public onDataConnectionStateChanged(IZI)V
    .locals 6
    .param p1, "networkType"    # I
    .param p2, "isWifiConnected"    # Z
    .param p3, "phoneId"    # I

    .line 386
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDataConnectionStateChanged(): networkType ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    invoke-static {p1}, Lcom/sec/ims/extensions/TelephonyManagerExt;->getNetworkTypeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]isWifiConnected ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "], phoneId ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 386
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    invoke-static {p3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 391
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    if-nez p2, :cond_1

    .line 392
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$1;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$500(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 393
    .local v2, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v3

    if-ne v3, p3, :cond_0

    .line 395
    const/16 v3, 0x15

    :try_start_0
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/ImsCallSession;->terminate(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 398
    goto :goto_1

    .line 396
    :catch_0
    move-exception v3

    .line 397
    .local v3, "e":Landroid/os/RemoteException;
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v4

    const-string v5, "WIFI DISCONNECTED: "

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 400
    .end local v2    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    .end local v3    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_1
    goto :goto_0

    .line 402
    :cond_1
    return-void
.end method

.method public onDefaultNetworkStateChanged(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 451
    return-void
.end method

.method public onEpdgConnected(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 411
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEpdgConnected: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x3000000a

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 413
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$1;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$500(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 414
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 415
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getNetworkType()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_0

    .line 416
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setEpdgState(Z)V

    .line 418
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 419
    :cond_1
    return-void
.end method

.method public onEpdgDeregisterRequested(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 439
    return-void
.end method

.method public onEpdgDisconnected(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 423
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEpdgDisconnected: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x3000000b

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 425
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$1;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$500(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/volte2/ImsCallSession;

    .line 426
    .local v1, "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getPhoneId()I

    move-result v2

    if-ne v2, p1, :cond_0

    .line 427
    invoke-virtual {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->getCallProfile()Lcom/sec/ims/volte2/data/CallProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/volte2/data/CallProfile;->getNetworkType()I

    move-result v2

    const/16 v3, 0xf

    if-eq v2, v3, :cond_0

    .line 428
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->setEpdgState(Z)V

    .line 430
    .end local v1    # "session":Lcom/sec/internal/ims/volte2/ImsCallSession;
    :cond_0
    goto :goto_0

    .line 431
    :cond_1
    return-void
.end method

.method public onEpdgIpsecDisconnected(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 447
    return-void
.end method

.method public onEpdgRegisterRequested(IZ)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "cdmaAvailability"    # Z

    .line 435
    return-void
.end method

.method public onIKEAuthFAilure(I)V
    .locals 0
    .param p1, "phoneId"    # I

    .line 443
    return-void
.end method
