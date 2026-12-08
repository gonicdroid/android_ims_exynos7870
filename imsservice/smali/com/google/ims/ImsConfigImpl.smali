.class public Lcom/google/ims/ImsConfigImpl;
.super Lcom/android/ims/internal/IImsConfig$Stub;
.source "ImsConfigImpl.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ImsConfigImpl"


# instance fields
.field private mPhoneId:I


# direct methods
.method public constructor <init>(I)V
    .locals 1
    .param p1, "phoneId"    # I

    .line 22
    invoke-direct {p0}, Lcom/android/ims/internal/IImsConfig$Stub;-><init>()V

    .line 20
    const/4 v0, 0x0

    iput v0, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    .line 23
    iput p1, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    .line 24
    return-void
.end method

.method private getConfigValue(Ljava/lang/String;)I
    .locals 4
    .param p1, "item"    # Ljava/lang/String;

    .line 550
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    iget v3, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigValues([Ljava/lang/String;I)Landroid/content/ContentValues;

    move-result-object v0

    .line 552
    .local v0, "value":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 553
    .local v1, "readValue":Ljava/lang/Integer;
    if-eqz v0, :cond_0

    .line 554
    invoke-virtual {v0, p1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 556
    :cond_0
    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_0
    return v2
.end method

.method private getGlobalSettingsValueToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "item"    # Ljava/lang/String;
    .param p2, "defVal"    # Ljava/lang/String;

    .line 560
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    iget v1, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    invoke-virtual {v0, p1, v1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGlobalSettingsValueToString(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 562
    .local v0, "value":Ljava/lang/String;
    return-object v0
.end method


# virtual methods
.method public getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    .locals 3
    .param p1, "feature"    # I
    .param p2, "network"    # I
    .param p3, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getFeatureValue feature : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", network : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsConfigImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    const-string v0, ""

    .line 475
    .local v0, "imsService":Ljava/lang/String;
    if-eqz p1, :cond_4

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    goto :goto_1

    .line 478
    :cond_0
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-ne p1, v1, :cond_1

    goto :goto_0

    .line 482
    :cond_1
    const/4 v1, 0x6

    if-eq p1, v1, :cond_2

    const/4 v1, 0x7

    if-ne p1, v1, :cond_5

    .line 484
    :cond_2
    const-string/jumbo v0, "smsip"

    goto :goto_2

    .line 480
    :cond_3
    :goto_0
    const-string v0, "mmtel-video"

    goto :goto_2

    .line 477
    :cond_4
    :goto_1
    const-string v0, "mmtel"

    .line 486
    :cond_5
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    iget v2, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    invoke-virtual {v1, v0, p2, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->isServiceAvailable(Ljava/lang/String;II)Z

    move-result v1

    .line 487
    .local v1, "ret":Z
    if-eqz p3, :cond_6

    .line 488
    const/4 v2, 0x0

    invoke-interface {p3, p1, p2, v1, v2}, Lcom/android/ims/ImsConfigListener;->onGetFeatureResponse(IIII)V

    .line 490
    :cond_6
    return-void
.end method

.method public getProvisionedStringValue(I)Ljava/lang/String;
    .locals 2
    .param p1, "item"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 409
    const-string v0, "ImsConfigImpl"

    const-string v1, "getProvisionedStringValue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProvisionedValue(I)I
    .locals 3
    .param p1, "item"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getProvisionedValue : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsConfigImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    const/16 v0, 0x43

    const/4 v1, 0x0

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_0

    .line 386
    :pswitch_0
    goto/16 :goto_0

    .line 380
    :pswitch_1
    goto/16 :goto_0

    .line 374
    :pswitch_2
    goto/16 :goto_0

    .line 368
    :pswitch_3
    goto/16 :goto_0

    .line 362
    :pswitch_4
    goto/16 :goto_0

    .line 356
    :pswitch_5
    goto/16 :goto_0

    .line 350
    :pswitch_6
    goto/16 :goto_0

    .line 344
    :pswitch_7
    goto/16 :goto_0

    .line 338
    :pswitch_8
    goto/16 :goto_0

    .line 331
    :pswitch_9
    goto/16 :goto_0

    .line 324
    :pswitch_a
    goto/16 :goto_0

    .line 317
    :pswitch_b
    goto/16 :goto_0

    .line 310
    :pswitch_c
    goto/16 :goto_0

    .line 303
    :pswitch_d
    goto :goto_0

    .line 296
    :pswitch_e
    goto :goto_0

    .line 289
    :pswitch_f
    goto :goto_0

    .line 282
    :pswitch_10
    goto :goto_0

    .line 275
    :pswitch_11
    goto :goto_0

    .line 268
    :pswitch_12
    goto :goto_0

    .line 262
    :pswitch_13
    goto :goto_0

    .line 256
    :pswitch_14
    goto :goto_0

    .line 250
    :pswitch_15
    goto :goto_0

    .line 244
    :pswitch_16
    goto :goto_0

    .line 238
    :pswitch_17
    goto :goto_0

    .line 232
    :pswitch_18
    goto :goto_0

    .line 226
    :pswitch_19
    goto :goto_0

    .line 220
    :pswitch_1a
    goto :goto_0

    .line 214
    :pswitch_1b
    goto :goto_0

    .line 208
    :pswitch_1c
    goto :goto_0

    .line 202
    :pswitch_1d
    goto :goto_0

    .line 196
    :pswitch_1e
    goto :goto_0

    .line 189
    :pswitch_1f
    goto :goto_0

    .line 183
    :pswitch_20
    goto :goto_0

    .line 177
    :pswitch_21
    goto :goto_0

    .line 171
    :pswitch_22
    goto :goto_0

    .line 165
    :pswitch_23
    goto :goto_0

    .line 159
    :pswitch_24
    goto :goto_0

    .line 153
    :pswitch_25
    goto :goto_0

    .line 147
    :pswitch_26
    goto :goto_0

    .line 141
    :pswitch_27
    goto :goto_0

    .line 135
    :pswitch_28
    goto :goto_0

    .line 128
    :pswitch_29
    const-string v0, "94"

    invoke-direct {p0, v0}, Lcom/google/ims/ImsConfigImpl;->getConfigValue(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 121
    :pswitch_2a
    const-string v0, "93"

    invoke-direct {p0, v0}, Lcom/google/ims/ImsConfigImpl;->getConfigValue(Ljava/lang/String;)I

    move-result v0

    return v0

    .line 114
    :pswitch_2b
    goto :goto_0

    .line 106
    :pswitch_2c
    goto :goto_0

    .line 98
    :pswitch_2d
    goto :goto_0

    .line 90
    :pswitch_2e
    goto :goto_0

    .line 83
    :pswitch_2f
    goto :goto_0

    .line 76
    :pswitch_30
    goto :goto_0

    .line 67
    :pswitch_31
    goto :goto_0

    .line 59
    :pswitch_32
    goto :goto_0

    .line 50
    :pswitch_33
    goto :goto_0

    .line 43
    :pswitch_34
    nop

    .line 397
    :goto_0
    return v1

    .line 388
    :cond_0
    const-string v0, "emergency_domain_setting"

    const-string v2, "PS"

    invoke-direct {p0, v0, v2}, Lcom/google/ims/ImsConfigImpl;->getGlobalSettingsValueToString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 391
    .local v0, "value":Ljava/lang/String;
    const-string v2, "CS"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 392
    const/4 v1, 0x1

    return v1

    .line 394
    :cond_1
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getVideoQuality(Lcom/android/ims/ImsConfigListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 530
    const-string v0, "ImsConfigImpl"

    const-string v1, "getVideoQuality"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    return-void
.end method

.method public getVolteProvisioned()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 518
    const-string v0, "ImsConfigImpl"

    const-string v1, "getVolteProvisioned"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    const-string v0, "93"

    invoke-direct {p0, v0}, Lcom/google/ims/ImsConfigImpl;->getConfigValue(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V
    .locals 2
    .param p1, "feature"    # I
    .param p2, "network"    # I
    .param p3, "value"    # I
    .param p4, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 506
    const-string v0, "ImsConfigImpl"

    const-string/jumbo v1, "setFeatureValue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    return-void
.end method

.method public setProvisionedStringValue(ILjava/lang/String;)I
    .locals 2
    .param p1, "item"    # I
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 454
    const-string v0, "ImsConfigImpl"

    const-string/jumbo v1, "setProvisionedStringValue"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    const/4 v0, 0x0

    return v0
.end method

.method public setProvisionedValue(II)I
    .locals 2
    .param p1, "item"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setProvisionedValue("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImsConfigImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    const/16 v0, 0x42

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 429
    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 430
    sget p2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE:I

    goto :goto_0

    .line 432
    :cond_1
    sget p2, Lcom/sec/ims/extensions/Extensions$TelecomManager;->RTT_MODE_OFF:I

    .line 434
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    iget v1, p0, Lcom/google/ims/ImsConfigImpl;->mPhoneId:I

    invoke-virtual {v0, v1, p2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->setRttMode(II)V

    .line 435
    nop

    .line 440
    :goto_1
    const/4 v0, 0x0

    return v0
.end method

.method public setVideoQuality(ILcom/android/ims/ImsConfigListener;)V
    .locals 2
    .param p1, "quality"    # I
    .param p2, "listener"    # Lcom/android/ims/ImsConfigListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 544
    const-string v0, "ImsConfigImpl"

    const-string/jumbo v1, "setVideoQuality"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    return-void
.end method
