.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;
.super Ljava/lang/Object;
.source "TelephonyAdapterAdditionalDevice.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)V
    .locals 1

    .line 346
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 347
    sget-object p1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v0, "TelephonyAdapter:ready state"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 0

    .line 488
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 2
    .param p1, "slotId"    # I

    .line 514
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 515
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 2

    .line 427
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 2

    .line 433
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 434
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 496
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 2

    .line 387
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 2

    .line 381
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 1

    .line 371
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$000(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 1

    .line 376
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 508
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 451
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 2

    .line 409
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 2

    .line 439
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 2

    .line 445
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 3

    .line 357
    const-string v0, ""

    .line 359
    .local v0, "identity":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 360
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MSISDN_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->getMsisdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 361
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->getSipUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_1

    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SIPURI_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->getSipUri()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 364
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v2, "identity error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :goto_0
    const-string v1, "[\\W]"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 2

    .line 398
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->access$300(Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 2

    .line 415
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 2

    .line 421
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 502
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    const/4 v0, 0x0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 352
    const/4 v0, 0x1

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 475
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 465
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 0

    .line 456
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 492
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 483
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 479
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 470
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 0

    .line 460
    return-void
.end method
