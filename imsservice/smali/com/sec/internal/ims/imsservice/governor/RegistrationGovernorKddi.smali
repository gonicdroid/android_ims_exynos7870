.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorKddi.java"


# static fields
.field private static final CP_T3402_EVENT_TIMER:I = 0x2d0

.field private static final DEFAULT_RETRY_AFTER:I = 0xa

.field private static final DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

.field private static final DEFAULT_TIMS_TIMER:I = 0x258

.field private static final KDDI_REG_FAIL_RETRY:I = 0x5

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnKddi"

.field private static final eventVoltesettingsOff:I = 0x83


# instance fields
.field protected mSubscribeFailureCounter:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 61
    const-wide/16 v0, 0x1f4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    return-void
.end method

.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 1
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 72
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    .line 73
    return-void
.end method

.method private static getITelephonyExt(Landroid/content/Context;)Ljava/lang/Object;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .line 487
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 488
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getITelephony"

    .line 489
    .local v1, "methodName":Ljava/lang/String;
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 490
    .local v3, "method":Ljava/lang/reflect/Method;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 491
    const-string/jumbo v4, "phone"

    .line 492
    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    .line 491
    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 501
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "methodName":Ljava/lang/String;
    .end local v3    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v0

    .line 502
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 499
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v0

    .line 500
    .local v0, "e":Ljava/lang/IllegalAccessException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 497
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_2
    move-exception v0

    .line 498
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 495
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3
    move-exception v0

    .line 496
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 493
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :catch_4
    move-exception v0

    .line 494
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private onRefreshRegError(Lcom/sec/ims/util/SipError;I)V
    .locals 8
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I

    .line 237
    const/4 v0, 0x0

    .line 238
    .local v0, "bErrorRespReceived":Z
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->REQUEST_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 239
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_INTERNAL_ERROR:Lcom/sec/ims/util/SipError;

    .line 240
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 241
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SERVICE_UNAVAILABLE:Lcom/sec/ims/util/SipError;

    .line 242
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    .line 243
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_FOUND:Lcom/sec/ims/util/SipError;

    .line 244
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->USE_PROXY:Lcom/sec/ims/util/SipError;

    .line 245
    invoke-virtual {v1, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    :goto_1
    move v0, v1

    .line 247
    if-eqz v0, :cond_2

    .line 248
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 251
    :cond_2
    const-string v1, "RegiGvnKddi"

    if-nez v0, :cond_5

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    const/4 v5, 0x5

    if-lt v4, v5, :cond_3

    goto :goto_2

    .line 315
    :cond_3
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    sub-int/2addr v2, v3

    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 316
    if-nez p2, :cond_4

    sget-object v2, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v2, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 317
    const/16 p2, 0xa

    .line 319
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 320
    const-string v2, "onRegistrationError: Refresh Reg Retry same Refresh "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v3, 0x19

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 322
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    .line 321
    invoke-interface {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    int-to-long v3, p2

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    sget-object v5, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    .line 323
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 321
    invoke-interface {v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 325
    return-void

    .line 258
    :cond_5
    :goto_2
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    iget v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mNumOfPcscfIp:I

    const-wide/16 v6, 0x0

    if-ge v4, v5, :cond_7

    .line 259
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 260
    iput-wide v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 261
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 262
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v4, 0x29

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 263
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v4

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2, v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 264
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_3

    .line 266
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 268
    :goto_3
    const-string v2, "onRegistrationError: Send Initial REGISTER on NextPCSCF for error of Refresh REG"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v3, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 272
    return-void

    .line 274
    :cond_7
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 275
    iput v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 276
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v3, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 283
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 284
    iput-wide v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError: Emergency Registration failed error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "tried on all PCSCF so trying again on First PCSCF"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 289
    return-void

    .line 295
    :cond_8
    const-string v2, "onRegistrationError: Registration Retries failed so start the T3402 Timer"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 299
    const-string v2, "onRegistrationError: block Registration Retries for the T3402 Timer on Epdg"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    nop

    .line 303
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/32 v4, 0xafc80

    add-long/2addr v1, v4

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 304
    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->startRetryTimer(J)V

    .line 306
    :cond_9
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 307
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->resetPcscfList()V

    .line 308
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 309
    return-void
.end method

.method public static sendRawRequestToTelephony(Landroid/content/Context;[B)Z
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "cmd"    # [B

    .line 511
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->getITelephonyExt(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    .line 512
    .local v0, "ITelephonyExtInstance":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 515
    .local v1, "retVal":Z
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string/jumbo v3, "sendRequestRawToRIL"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, [B

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Landroid/os/Message;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 517
    .local v2, "method":Ljava/lang/reflect/Method;
    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v7

    const/4 v4, 0x0

    aput-object v4, v3, v8

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 518
    const/4 v1, 0x1

    .line 527
    .end local v2    # "method":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 525
    :catch_0
    move-exception v2

    .line 526
    .local v2, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v2}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_1

    .line 523
    .end local v2    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v2

    .line 524
    .local v2, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    goto :goto_0

    .line 521
    :catch_2
    move-exception v2

    .line 522
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_0

    .line 519
    :catch_3
    move-exception v2

    .line 520
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    goto :goto_0

    .line 529
    :goto_1
    return v1
.end method


# virtual methods
.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 610
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v0

    .line 612
    .local v0, "isRoaming":Z
    if-nez p1, :cond_0

    .line 613
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    return-object v1

    .line 616
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v2, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v1, v2, :cond_2

    .line 618
    if-eqz v0, :cond_1

    .line 619
    const-string v1, "VoPS Off"

    const-string v2, "mmtel-video"

    invoke-virtual {p0, p1, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    .line 620
    const-string v2, "mmtel"

    invoke-virtual {p0, p1, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    goto :goto_0

    .line 622
    :cond_1
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    return-object v1

    .line 626
    :cond_2
    :goto_0
    return-object p1
.end method

.method public buildVolteOnOffOemHookCmd(Z)[B
    .locals 8
    .param p1, "isVolteOn"    # Z

    .line 533
    const/4 v0, 0x6

    new-array v1, v0, [B

    .line 534
    .local v1, "cmd":[B
    const/16 v2, 0x9

    .line 535
    .local v2, "OEM_FUNCTION_ID_GPRS":B
    const/4 v3, 0x5

    .line 536
    .local v3, "OEM_GPRS_CHANGE_PROFILE_REQ":B
    const/4 v4, 0x7

    .line 537
    .local v4, "payload_volteonoff":B
    int-to-byte v5, p1

    .line 539
    .local v5, "OEM_IS_VOLTE_ON":B
    const/4 v6, 0x0

    aput-byte v2, v1, v6

    .line 540
    const/4 v7, 0x1

    aput-byte v3, v1, v7

    .line 541
    const/4 v7, 0x2

    aput-byte v6, v1, v7

    .line 542
    const/4 v6, 0x3

    aput-byte v0, v1, v6

    .line 543
    const/4 v0, 0x4

    aput-byte v4, v1, v0

    .line 544
    const/4 v0, 0x5

    aput-byte v5, v1, v0

    .line 546
    return-object v1
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 11
    .param p2, "network"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 551
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 552
    .local v0, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 553
    .local v1, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 554
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 553
    const-string v4, "ims"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    .line 555
    .local v2, "isImsEnabled":Z
    :goto_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 556
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    .line 555
    const-string/jumbo v7, "volte"

    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v4, :cond_1

    move v5, v4

    goto :goto_1

    :cond_1
    move v5, v3

    .line 558
    .local v5, "isVolteEnabled":Z
    :goto_1
    const-string v6, "RegiGvnKddi"

    if-nez v2, :cond_2

    .line 559
    const-string v3, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 561
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 564
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->getVoiceTechType()I

    move-result v7

    if-eqz v7, :cond_3

    .line 565
    const-string v3, "filterService: volte disabled"

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 567
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 570
    :cond_3
    if-eqz v5, :cond_6

    .line 571
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    :goto_2
    if-ge v3, v7, :cond_6

    aget-object v8, v6, v3

    .line 572
    .local v8, "service":Ljava/lang/String;
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v10

    invoke-static {v9, v8, v10}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v4, :cond_4

    .line 573
    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 575
    :cond_4
    const-string v9, "mmtel"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 576
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v10, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 571
    .end local v8    # "service":Ljava/lang/String;
    :cond_5
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 582
    :cond_6
    const/16 v3, 0xd

    if-ne p2, v3, :cond_7

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 583
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v3

    const/16 v4, 0xb

    if-ne v3, v4, :cond_7

    .line 584
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 585
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 586
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 587
    return-object v0

    .line 591
    :cond_7
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->isVideoCallEnabled()Z

    move-result v3

    const-string v4, "mmtel-video"

    if-nez v3, :cond_8

    .line 592
    const-string v3, "VideoCall disable"

    invoke-virtual {p0, v1, v4, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 596
    :cond_8
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/OmcCode;->isOutsideOmcCode(I)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 597
    const-string v3, "Temp SIM swapped."

    invoke-virtual {p0, v1, v4, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 601
    :cond_9
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 602
    invoke-interface {v1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 605
    :cond_a
    return-object v1
.end method

.method protected getVoiceTechType()I
    .locals 5

    .line 432
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 433
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 432
    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v0

    .line 434
    .local v0, "voiceType":I
    const-string v1, "RegiGvnKddi"

    if-eqz v0, :cond_0

    .line 435
    const-string v3, "getVoiceTechType : voicecall_type is not 0, correct it"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 437
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 436
    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 439
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getVoiceTechType: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 440
    if-nez v0, :cond_1

    const-string v3, "VOLTE"

    goto :goto_0

    :cond_1
    const-string v3, "CS"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 439
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    return v0
.end method

.method public isReadyToRegister(I)Z
    .locals 5
    .param p1, "rat"    # I

    .line 631
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 632
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 633
    return v1

    .line 636
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnKddi"

    if-ne v0, v2, :cond_1

    .line 637
    const-string v0, "isReadyToRegister: Task State is REGISTERING"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    return v3

    .line 639
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_2

    .line 640
    const-string v0, "isReadyToRegister: Task State is UpdateRegistering"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    return v3

    .line 644
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdn()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 645
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 647
    const-string v0, "isReadyToRegister: call state is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    return v3

    .line 651
    :cond_3
    const/16 v0, 0x12

    if-eq p1, v0, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->isNetworkRoaming()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 652
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->allowRoaming()Z

    move-result v2

    if-nez v2, :cond_4

    .line 653
    const-string v0, "isReadyToRegister: roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 655
    return v3

    .line 659
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSamsungMdmnEnabled()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 660
    return v1

    .line 663
    :cond_5
    if-eq p1, v0, :cond_6

    .line 664
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->getVoiceTechType()I

    move-result v0

    if-eqz v0, :cond_6

    .line 665
    const-string v0, "isReadyToRegister: volte disabled"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->resetNotifiedImsNotAvailable()V

    .line 669
    :cond_6
    return v1
.end method

.method public notifyVoLteOnOffToRil(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyVoLteOnOffToRil: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnKddi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->buildVolteOnOffOemHookCmd(Z)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->sendRawRequestToTelephony(Landroid/content/Context;[B)Z

    .line 479
    return-void
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 2
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCallStatus: event="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnKddi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ESTABLISHED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 371
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mHasVoLteCall:Z

    goto :goto_0

    .line 372
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_1

    .line 373
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mHasVoLteCall:Z

    goto :goto_0

    .line 374
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_ALT_SERVICE_INITIAL_REGI:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_2

    .line 375
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 377
    :cond_2
    :goto_0
    return-void
.end method

.method public onDeregistrationDone(Z)V
    .locals 4
    .param p1, "requested"    # Z

    .line 329
    if-eqz p1, :cond_0

    .line 330
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    if-nez v0, :cond_0

    .line 331
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->getVoiceTechType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 332
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 333
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x83

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 338
    :cond_0
    return-void
.end method

.method public onRegistrationDone()V
    .locals 1

    .line 232
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationDone()V

    .line 233
    const-string v0, "Registered"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->stopTimsTimer(Ljava/lang/String;)V

    .line 234
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 11
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mCurPcscfIpIdx "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mIsPermanentStopped "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mIsPermanentStopped:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "RegiGvnKddi"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onRegistrationError : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", fail count : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 85
    if-gez p2, :cond_0

    .line 86
    const/4 p2, 0x0

    .line 89
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    .line 90
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 91
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    .line 92
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 93
    const/16 p2, 0xa

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 95
    int-to-long v0, p2

    mul-long/2addr v0, v3

    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->startRetryTimer(J)V

    .line 228
    return-void

    .line 97
    :cond_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    const/4 v6, 0x1

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 98
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 107
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    const-string v0, "onRegistrationError: Silently Purge the IMS Registration and dont send REGISTER"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 112
    iput-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mIsPermanentStopped:Z

    .line 113
    return-void

    .line 118
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_UNREGISTERED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_0

    .line 123
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 125
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v2, "Notify terminated unregistered"

    invoke-interface {v0, v1, v6, v6, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 126
    return-void

    .line 128
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    if-eqz v0, :cond_5

    .line 129
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->onRefreshRegError(Lcom/sec/ims/util/SipError;I)V

    .line 130
    return-void

    .line 136
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 137
    const-string v0, "onRegistrationError: stack crashed or 403/404 received for Refresh Reg"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    sub-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 140
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    sub-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 142
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 143
    return-void

    .line 148
    :cond_6
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    const/4 v7, 0x5

    const-string v8, "onRegistrationError: Registration failed error "

    if-ge v0, v7, :cond_8

    .line 149
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " Incremented mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    sub-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 156
    if-nez p2, :cond_7

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 158
    const/16 p2, 0xa

    .line 160
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 161
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    int-to-long v5, p2

    mul-long/2addr v5, v3

    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    add-long/2addr v0, v5

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 162
    int-to-long v0, p2

    mul-long/2addr v0, v3

    sget-object v2, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->DEFAULT_RETRY_AFTER_BUFFER_MS:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->startRetryTimer(J)V

    .line 163
    return-void

    .line 169
    :cond_8
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mNumOfPcscfIp:I

    const-wide/16 v9, 0x0

    if-ge v0, v3, :cond_a

    .line 170
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 171
    iput-wide v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 172
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 173
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v3, v4}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_1

    .line 176
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    .line 179
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Incremented mCurPcscfIpIdx "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mTask.getState()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 182
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 179
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v6, v6, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 184
    return-void

    .line 187
    :cond_a
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 188
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 189
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v6, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 196
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 197
    iput-wide v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: Emergency Registration failed error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "tried on all PCSCF so trying again on First PCSCF"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 203
    return-void

    .line 209
    :cond_b
    const-string v0, "onRegistrationError: Registration Retries failed so start the T3402 Timer"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 213
    const-string v0, "onRegistrationError: block Registration Retries for the T3402 Timer on Epdg"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    nop

    .line 217
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0xafc80

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 218
    invoke-virtual {p0, v2, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->startRetryTimer(J)V

    .line 220
    :cond_c
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 221
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->resetPcscfList()V

    .line 222
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 223
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 5
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSipError: service="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnKddi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 384
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 388
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    const-string v1, "mmtel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 389
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 390
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 389
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->getSessionCount(I)I

    move-result v1

    const/4 v3, 0x2

    if-lt v1, v3, :cond_1

    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    .line 391
    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 392
    :cond_1
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->removeCurrentPcscfAndInitialRegister(Z)V

    goto :goto_1

    .line 394
    :cond_2
    const-string/jumbo v1, "smsip"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 395
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x193

    if-eq v1, v3, :cond_4

    .line 396
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x194

    if-eq v1, v3, :cond_4

    .line 397
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x1a7

    if-eq v1, v3, :cond_4

    .line 398
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x198

    if-eq v1, v3, :cond_4

    .line 399
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x1f4

    if-eq v1, v3, :cond_4

    .line 400
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x1f7

    if-eq v1, v3, :cond_4

    .line 401
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x1f8

    if-eq v1, v3, :cond_4

    .line 402
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    const/16 v3, 0x2c4

    if-ne v1, v3, :cond_3

    goto :goto_0

    .line 407
    :cond_3
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v1

    return-object v1

    .line 403
    :cond_4
    :goto_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 404
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x2b

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 405
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v4, "SMS Error. Inital Register."

    invoke-interface {v1, v3, v2, v2, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 410
    :cond_5
    :goto_1
    return-object p2
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 4
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onSubscribeError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "mSubscribeFailureCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnKddi"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    if-nez p1, :cond_2

    .line 345
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    .line 346
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    const/4 v3, 0x5

    if-ge v0, v3, :cond_1

    .line 347
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x193

    if-eq v0, v1, :cond_0

    .line 348
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x194

    if-eq v0, v1, :cond_0

    .line 349
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x198

    if-eq v0, v1, :cond_0

    .line 350
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x1f4

    if-eq v0, v1, :cond_0

    .line 351
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x1f7

    if-eq v0, v1, :cond_0

    .line 352
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x1f8

    if-eq v0, v1, :cond_0

    .line 353
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    const/16 v1, 0x2c4

    if-ne v0, v1, :cond_2

    .line 354
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 355
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "Subscribe Error. Initial Register."

    invoke-interface {v0, v1, v2, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_0

    .line 358
    :cond_1
    const-string/jumbo v0, "onSubscribeError: Complain to Governor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 360
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    .line 361
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    invoke-virtual {v1, p2, v0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V

    .line 364
    :cond_2
    :goto_0
    return-void
.end method

.method public onVolteSettingChanged()V
    .locals 3

    .line 446
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->getVoiceTechType()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 447
    .local v0, "isVolteOn":Z
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onVolteSettingChanged: isVolteOn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RegiGvnKddi"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    if-eqz v0, :cond_2

    .line 449
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x83

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 450
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->removeMessages(I)V

    .line 453
    :cond_1
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->notifyVoLteOnOffToRil(Z)V

    goto :goto_1

    .line 456
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 457
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_3

    .line 458
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->notifyVoLteOnOffToRil(Z)V

    .line 461
    :cond_3
    :goto_1
    return-void
.end method

.method public resetRetry()V
    .locals 2

    .line 415
    const-string v0, "RegiGvnKddi"

    const-string/jumbo v1, "resetRetry()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mFailureCounter:I

    .line 418
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mSubscribeFailureCounter:I

    .line 419
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurPcscfIpIdx:I

    .line 420
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mCurImpu:I

    .line 421
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mRegiAt:J

    .line 422
    return-void
.end method

.method public startTimsTimer(Ljava/lang/String;)V
    .locals 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 465
    const/4 v0, 0x0

    .line 466
    .local v0, "mTimsTimer":I
    const v0, 0x927c0

    .line 467
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V

    .line 468
    return-void
.end method

.method public stopTimsTimer(Ljava/lang/String;)V
    .locals 0
    .param p1, "reason"    # Ljava/lang/String;

    .line 472
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKddi;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 473
    return-void
.end method
