.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;
.super Ljava/lang/Object;
.source "TelephonyAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ReadyState"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)V
    .locals 0

    .line 368
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 369
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 0

    .line 550
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 2
    .param p1, "slotId"    # I

    .line 576
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 2

    .line 489
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 2

    .line 495
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 558
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 3

    .line 433
    const-string v0, ""

    .line 434
    .local v0, "imei":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 435
    sget-object v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "imei error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 437
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    .line 439
    :goto_0
    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 3

    .line 421
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v0

    .line 423
    .local v0, "imsi":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 424
    sget-object v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "imsi error"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    const-string v1, ""

    return-object v1

    .line 428
    :cond_0
    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 5

    .line 395
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 397
    .local v0, "simOperator":Ljava/lang/String;
    const/4 v1, 0x0

    const/4 v2, 0x3

    :try_start_0
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 398
    :catch_0
    move-exception v1

    .line 399
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v2, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sim operator:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 5

    .line 406
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v0

    .line 408
    .local v0, "simOperator":Ljava/lang/String;
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x5

    if-le v1, v3, :cond_0

    .line 409
    const/4 v1, 0x6

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 411
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 413
    :catch_0
    move-exception v1

    .line 414
    .local v1, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v2, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sim operator:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 3

    .line 444
    const-string v0, ""

    .line 445
    .local v0, "msisdn":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 446
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 447
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getLine1Number()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 448
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$100(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getLine1Number()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 450
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "MSISDN don\'t exist"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getSimCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/config/ImsUtil;->validatePhoneNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 570
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 513
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 2

    .line 468
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkType()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    .line 469
    const-string v0, "LTE"

    return-object v0

    .line 471
    :cond_0
    const-string v0, "3G"

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 2

    .line 501
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 2

    .line 507
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 4

    .line 378
    const-string v0, ""

    .line 380
    .local v0, "identity":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getImsi()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMSI_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 382
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getMsisdn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 383
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MSISDN_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 384
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getImei()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMEI_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->getImei()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 387
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v3, "identity error"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :goto_0
    const-string v1, "[\\W]"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 2

    .line 458
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$ReadyState;->this$0:Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->access$200(Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;)Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 1

    .line 463
    const-string v0, ""

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 2

    .line 477
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 2

    .line 483
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 564
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    const/4 v0, 0x0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 373
    const/4 v0, 0x1

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 537
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 527
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 0

    .line 518
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 554
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 545
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 541
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 532
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 0

    .line 522
    return-void
.end method
