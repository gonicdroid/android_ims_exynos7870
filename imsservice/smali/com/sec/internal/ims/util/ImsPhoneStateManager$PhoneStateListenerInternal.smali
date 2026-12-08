.class Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;
.super Landroid/telephony/PhoneStateListener;
.source "ImsPhoneStateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/ImsPhoneStateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhoneStateListenerInternal"
.end annotation


# instance fields
.field mSimSlot:I

.field mSubId:I

.field final synthetic this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/util/ImsPhoneStateManager;II)V
    .locals 0
    .param p2, "subId"    # I
    .param p3, "phoneId"    # I

    .line 161
    iput-object p1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    .line 162
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 163
    iput p3, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    .line 164
    iput p2, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSubId:I

    .line 165
    return-void
.end method

.method private isImsSlot()Z
    .locals 1

    .line 182
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public getSimSlot()I
    .locals 1

    .line 168
    iget v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    return v0
.end method

.method public getSubId()I
    .locals 1

    .line 172
    iget v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSubId:I

    return v0
.end method

.method public onCallForwardingIndicatorChanged(Z)V
    .locals 2
    .param p1, "cfi"    # Z

    .line 187
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 188
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onCallForwardingIndicatorChanged(Z)V

    .line 192
    return-void

    .line 189
    :cond_1
    :goto_0
    return-void
.end method

.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 2
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .line 196
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 197
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {v0, p1, p2}, Landroid/telephony/PhoneStateListener;->onCallStateChanged(ILjava/lang/String;)V

    .line 201
    return-void

    .line 198
    :cond_1
    :goto_0
    return-void
.end method

.method public onCellInfoChanged(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 205
    .local p1, "cellInfo":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 206
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onCellInfoChanged(Ljava/util/List;)V

    .line 210
    return-void

    .line 207
    :cond_1
    :goto_0
    return-void
.end method

.method public onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 2
    .param p1, "location"    # Landroid/telephony/CellLocation;

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 215
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 218
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onCellLocationChanged(Landroid/telephony/CellLocation;)V

    .line 219
    return-void

    .line 216
    :cond_1
    :goto_0
    return-void
.end method

.method public onDataActivity(I)V
    .locals 2
    .param p1, "direction"    # I

    .line 223
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 224
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onDataActivity(I)V

    .line 228
    return-void

    .line 225
    :cond_1
    :goto_0
    return-void
.end method

.method public onDataConnectionStateChanged(I)V
    .locals 4
    .param p1, "state"    # I

    .line 243
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v2, "onDataConnectionStateChanged(s) E"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 245
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 248
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v3, "onDataConnectionStateChanged(s) X"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 249
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onDataConnectionStateChanged(I)V

    .line 250
    return-void

    .line 246
    :cond_1
    :goto_0
    return-void
.end method

.method public onDataConnectionStateChanged(II)V
    .locals 4
    .param p1, "state"    # I
    .param p2, "networkType"    # I

    .line 232
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v2, "onDataConnectionStateChanged(s, n) E"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 233
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 234
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v3, "onDataConnectionStateChanged(s, n) X"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 238
    invoke-virtual {v0, p1, p2}, Landroid/telephony/PhoneStateListener;->onDataConnectionStateChanged(II)V

    .line 239
    return-void

    .line 235
    :cond_1
    :goto_0
    return-void
.end method

.method public onMessageWaitingIndicatorChanged(Z)V
    .locals 2
    .param p1, "mwi"    # Z

    .line 254
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 255
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 258
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onMessageWaitingIndicatorChanged(Z)V

    .line 259
    return-void

    .line 256
    :cond_1
    :goto_0
    return-void
.end method

.method public onPreciseDataConnectionStateChanged(Landroid/telephony/PreciseDataConnectionState;)V
    .locals 2
    .param p1, "state"    # Landroid/telephony/PreciseDataConnectionState;

    .line 292
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 293
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 296
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onPreciseDataConnectionStateChanged(Landroid/telephony/PreciseDataConnectionState;)V

    .line 297
    return-void

    .line 294
    :cond_1
    :goto_0
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 4
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .line 263
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v2, "onServiceStateChanged E"

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 264
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 265
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$100()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    const-string v3, "onServiceStateChanged X"

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 269
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onServiceStateChanged(Landroid/telephony/ServiceState;)V

    .line 270
    return-void

    .line 266
    :cond_1
    :goto_0
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 2
    .param p1, "signalStrength"    # Landroid/telephony/SignalStrength;

    .line 274
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 275
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V

    .line 279
    return-void

    .line 276
    :cond_1
    :goto_0
    return-void
.end method

.method public onSrvccStateChanged(I)V
    .locals 2
    .param p1, "srvccState"    # I

    .line 283
    iget-object v0, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->access$000(Lcom/sec/internal/ims/util/ImsPhoneStateManager;)Ljava/util/Map;

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->mSimSlot:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/PhoneStateListener;

    .line 284
    .local v0, "listener":Landroid/telephony/PhoneStateListener;
    invoke-direct {p0}, Lcom/sec/internal/ims/util/ImsPhoneStateManager$PhoneStateListenerInternal;->isImsSlot()Z

    move-result v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 287
    :cond_0
    invoke-virtual {v0, p1}, Landroid/telephony/PhoneStateListener;->onSrvccStateChanged(I)V

    .line 288
    return-void

    .line 285
    :cond_1
    :goto_0
    return-void
.end method
