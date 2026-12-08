.class Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;
.super Landroid/telephony/PhoneStateListener;
.source "VolteServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PhoneStateListenerInternal"
.end annotation


# instance fields
.field mPhoneId:I

.field mState:I

.field mSubId:I

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;II)V
    .locals 0
    .param p2, "phoneId"    # I
    .param p3, "subId"    # I

    .line 296
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 297
    iput p3, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mSubId:I

    .line 298
    iput p2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    .line 299
    const/4 p1, 0x0

    iput p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mState:I

    .line 300
    return-void
.end method


# virtual methods
.method public getInternalPhoneId()I
    .locals 1

    .line 303
    iget v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    return v0
.end method

.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 3
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .line 351
    iget v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mState:I

    if-eq v0, p1, :cond_0

    .line 352
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallStateChanged: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    iput p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mState:I

    .line 354
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    const/4 v1, 0x5

    iget v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 356
    :cond_0
    return-void
.end method

.method public onPreciseDataConnectionStateChanged(Landroid/telephony/PreciseDataConnectionState;)V
    .locals 6
    .param p1, "state"    # Landroid/telephony/PreciseDataConnectionState;

    .line 366
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPreciseDataConnectionStateChanged: state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    if-eqz p1, :cond_0

    .line 368
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getDataConnectionState()I

    move-result v0

    .line 369
    .local v0, "dataState":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 370
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getDataConnectionFailCause()I

    move-result v1

    .line 371
    .local v1, "failCause":I
    invoke-virtual {p1}, Landroid/telephony/PreciseDataConnectionState;->getDataConnectionApnTypeBitMask()I

    move-result v2

    const/16 v3, 0x200

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_0

    if-eqz v1, :cond_0

    .line 373
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ePDN setup failed"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    const/16 v3, 0x13

    iget v4, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 378
    .end local v0    # "dataState":I
    .end local v1    # "failCause":I
    :cond_0
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 8
    .param p1, "state"    # Landroid/telephony/ServiceState;

    .line 323
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceStateChanged("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    new-instance v0, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;-><init>(Landroid/telephony/ServiceState;)V

    .line 325
    .local v0, "serviceState":Lcom/sec/internal/ims/util/os/ServiceStateWrapper;
    iget v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 326
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v2, :cond_0

    .line 327
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v6, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 328
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v2

    if-nez v2, :cond_2

    .line 329
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v2

    if-ne v2, v5, :cond_2

    .line 330
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceNetworkType()I

    move-result v2

    const/16 v6, 0x10

    if-ne v2, v6, :cond_2

    .line 331
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v2

    if-nez v2, :cond_2

    .line 332
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget v6, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v2, v3, v6, v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 334
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KDDI:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isTw()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 335
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v2, v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget v6, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 336
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getVoiceRegState()I

    move-result v2

    if-ne v2, v5, :cond_2

    .line 337
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v2

    if-ne v2, v5, :cond_2

    .line 338
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v2

    if-nez v2, :cond_2

    .line 339
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget v6, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v2, v3, v6, v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 342
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$400(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[Z

    move-result-object v2

    iget v3, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    .line 343
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataRegState()I

    move-result v6

    if-nez v6, :cond_3

    .line 344
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->getDataNetworkType()I

    move-result v6

    const/16 v7, 0xd

    if-ne v6, v7, :cond_3

    .line 345
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/ServiceStateWrapper;->isPsOnlyReg()Z

    move-result v6

    if-eqz v6, :cond_3

    move v4, v5

    goto :goto_1

    :cond_3
    nop

    :goto_1
    aput-boolean v4, v2, v3

    .line 346
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mIsLteEpsOnlyAttached("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "):"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$400(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[Z

    move-result-object v4

    iget v5, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    aget-boolean v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 4
    .param p1, "signalStrength"    # Landroid/telephony/SignalStrength;

    .line 308
    if-eqz p1, :cond_0

    .line 309
    new-instance v0, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;-><init>(Landroid/telephony/SignalStrength;)V

    .line 310
    .local v0, "ss":Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$000(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getLteRsrp()I

    move-result v3

    aput v3, v1, v2

    .line 311
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getLteRsrq()I

    move-result v3

    aput v3, v1, v2

    .line 312
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$200(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v1

    iget v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;->getLevel()I

    move-result v3

    aput v3, v1, v2

    .line 313
    .end local v0    # "ss":Lcom/sec/internal/ims/util/os/SignalStrengthWrapper;
    goto :goto_0

    .line 314
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getLteSignalStrength is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$000(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    const/4 v2, -0x1

    aput v2, v0, v1

    .line 316
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    aput v2, v0, v1

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$200(Lcom/sec/internal/ims/volte2/VolteServiceModule;)[I

    move-result-object v0

    iget v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    aput v2, v0, v1

    .line 319
    :goto_0
    return-void
.end method

.method public onSrvccStateChanged(I)V
    .locals 5
    .param p1, "srvccState"    # I

    .line 360
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSrvccStateChanged: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$PhoneStateListenerInternal;->mPhoneId:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x1b

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v1, v4, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 362
    return-void
.end method
