.class Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$IdleState;
.super Ljava/lang/Object;
.source "TelephonyAdapterAdditionalDevice.java"

# interfaces
.implements Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice$State;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IdleState"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "TelephonyAdapter:idle state"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 0

    .line 314
    return-void
.end method

.method public getDeviceId(I)Ljava/lang/String;
    .locals 2
    .param p1, "slotId"    # I

    .line 340
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingOtp()Ljava/lang/String;
    .locals 2

    .line 253
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    const/4 v0, 0x0

    return-object v0
.end method

.method public getExistingPortOtp()Ljava/lang/String;
    .locals 2

    .line 259
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIdentityByPhoneId(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 322
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 2

    .line 211
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 2

    .line 205
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMcc()Ljava/lang/String;
    .locals 2

    .line 193
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMnc()Ljava/lang/String;
    .locals 2

    .line 199
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdn()Ljava/lang/String;
    .locals 2

    .line 217
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdn(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 334
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    const/4 v0, 0x0

    return-object v0
.end method

.method public getMsisdnNumber()Ljava/lang/String;
    .locals 1

    .line 277
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNetType()Ljava/lang/String;
    .locals 2

    .line 235
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOtp()Ljava/lang/String;
    .locals 2

    .line 265
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPortOtp()Ljava/lang/String;
    .locals 2

    .line 271
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPrimaryIdentity()Ljava/lang/String;
    .locals 2

    .line 187
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSimCountryCode()Ljava/lang/String;
    .locals 2

    .line 223
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSipUri()Ljava/lang/String;
    .locals 2

    .line 229
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsDestPort()Ljava/lang/String;
    .locals 2

    .line 241
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSmsOrigPort()Ljava/lang/String;
    .locals 2

    .line 247
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string v1, "not support in additinal device"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSubscriberId(I)Ljava/lang/String;
    .locals 2
    .param p1, "subscriptionId"    # I

    .line 328
    sget-object v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterAdditionalDevice;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "this method can\'t run in this state"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    const/4 v0, 0x0

    return-object v0
.end method

.method public isReady()Z
    .locals 1

    .line 182
    const/4 v0, 0x0

    return v0
.end method

.method public notifyAutoConfigurationListener(IZ)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "result"    # Z

    .line 301
    return-void
.end method

.method public registerAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 291
    return-void
.end method

.method public registerSmsReceiver()V
    .locals 0

    .line 282
    return-void
.end method

.method public registerUneregisterForOTP(Z)V
    .locals 0
    .param p1, "val"    # Z

    .line 318
    return-void
.end method

.method public sendMsisdnNumber(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 309
    return-void
.end method

.method public sendVerificationCode(Ljava/lang/String;)V
    .locals 0
    .param p1, "value"    # Ljava/lang/String;

    .line 305
    return-void
.end method

.method public unregisterAutoConfigurationListener(Lcom/sec/ims/IAutoConfigurationListener;)V
    .locals 0
    .param p1, "listener"    # Lcom/sec/ims/IAutoConfigurationListener;

    .line 296
    return-void
.end method

.method public unregisterSmsReceiver()V
    .locals 0

    .line 286
    return-void
.end method
