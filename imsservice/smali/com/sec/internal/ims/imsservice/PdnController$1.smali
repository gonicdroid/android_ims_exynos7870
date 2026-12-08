.class Lcom/sec/internal/ims/imsservice/PdnController$1;
.super Lcom/sec/epdg/EpdgManager$EpdgListener;
.source "PdnController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/PdnController;->makeEpdgHandoverListener()Lcom/sec/epdg/EpdgManager$EpdgListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PdnController;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/PdnController;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 158
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-direct {p0}, Lcom/sec/epdg/EpdgManager$EpdgListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onEpdgAvailable(III)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "isAvailable"    # I
    .param p3, "wifiState"    # I

    .line 161
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 162
    .local v2, "mIsAvailable":Z
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onEpdgAvailable :  isAvailable : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " wifiState : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 164
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getNetworkState(I)Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/PdnController$NetworkState;->setEpdgAvailable(Z)V

    .line 165
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    if-nez v2, :cond_1

    move v0, v1

    :cond_1
    invoke-virtual {v3, p1, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 168
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v0

    .line 169
    .local v0, "geolocationCon":Lcom/sec/internal/ims/imsservice/GeolocationController;
    if-eqz v0, :cond_2

    .line 170
    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/imsservice/GeolocationController;->notifyEpdgAvailable(II)V

    .line 174
    :cond_2
    return-void
.end method

.method public onEpdgDeregister(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 193
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onEpdgDeregister"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 195
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$100(Lcom/sec/internal/ims/imsservice/PdnController;IZZ)V

    .line 197
    return-void
.end method

.method public onEpdgHandoverResult(IIILjava/lang/String;)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "isL2WHandover"    # I
    .param p3, "result"    # I
    .param p4, "apnType"    # Ljava/lang/String;

    .line 178
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p3, v1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 179
    .local v2, "mResult":Z
    :goto_0
    if-ne p2, v1, :cond_1

    const-string v1, "LTE_TO_WLAN"

    goto :goto_1

    :cond_1
    const-string v1, "WLAN_TO_LTE"

    .line 180
    .local v1, "mDirection":Ljava/lang/String;
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onEpdgHandoverResult :  Direction : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " result : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, p1, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 183
    if-eqz v2, :cond_2

    .line 184
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3, p1, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 185
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/16 v3, 0x68

    invoke-virtual {v0, v3, p1, p2, p4}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessage(Landroid/os/Message;)Z

    .line 189
    :cond_2
    return-void
.end method

.method public onEpdgIpsecConnection(ILjava/lang/String;II)V
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "apnType"    # Ljava/lang/String;
    .param p3, "ikeError"    # I
    .param p4, "throttleCount"    # I

    .line 201
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEpdgIpsecConnection :  ikeError : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " apnType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 203
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 204
    .local v2, "mResult":Z
    :goto_0
    if-eqz v2, :cond_1

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 205
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3, p1, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->setPendedEPDGWeakSignal(IZ)V

    .line 206
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/16 v3, 0x68

    invoke-virtual {v1, v3, p1, v0, p2}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessage(Landroid/os/Message;)Z

    goto :goto_1

    .line 207
    :cond_1
    const/16 v0, 0x18

    if-ne p3, v0, :cond_2

    .line 208
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/16 v1, 0x6d

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/PdnController;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->sendMessage(Landroid/os/Message;)Z

    .line 211
    :cond_2
    :goto_1
    return-void
.end method

.method public onEpdgIpsecDisconnection(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "apnType"    # Ljava/lang/String;

    .line 215
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEpdgIpsecDisconnection :  apnType : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 216
    const-string v0, "ims"

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$200(Lcom/sec/internal/ims/imsservice/PdnController;I)V

    .line 219
    :cond_0
    return-void
.end method

.method public onEpdgRegister(IZ)V
    .locals 2
    .param p1, "phoneId"    # I
    .param p2, "cdmaAvailability"    # Z

    .line 223
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onEpdgRegister"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$1;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$100(Lcom/sec/internal/ims/imsservice/PdnController;IZZ)V

    .line 226
    return-void
.end method

.method public onEpdgShowPopup(II)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "popupType"    # I

    .line 231
    return-void
.end method
