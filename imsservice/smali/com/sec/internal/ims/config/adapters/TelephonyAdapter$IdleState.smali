.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$IdleState;
.super Ljava/lang/Object;
.source "TelephonyAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/TelephonyAdapter$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IdleState"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 0

    .line 336
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 2
    .param p1, "slotId"    # I

    .line 362
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 2

    .line 275
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 2

    .line 281
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 344
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 2

    .line 233
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 2

    .line 227
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 2

    .line 215
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 2

    .line 221
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 2

    .line 239
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 356
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 357
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 299
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 2

    .line 257
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 2

    .line 287
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 2

    .line 293
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 2

    .line 209
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 2

    .line 245
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 2

    .line 251
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 2

    .line 263
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 2

    .line 269
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not supported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 350
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    const/4 v0, 0x0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 204
    const/4 v0, 0x0

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 323
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 313
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 0

    .line 304
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 340
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 331
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 327
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 318
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 0

    .line 308
    return-void
.end method
