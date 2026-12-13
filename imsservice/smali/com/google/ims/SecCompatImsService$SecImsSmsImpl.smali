.class final Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;
.super Landroid/telephony/ims/stub/ImsSmsImplBase;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecImsSmsImpl"
.end annotation


# instance fields
.field private mAckSms:Ljava/lang/reflect/Method;

.field private mAckSmsReport:Ljava/lang/reflect/Method;

.field private final mContext:Landroid/content/Context;

.field private mGetMnoName:Ljava/lang/reflect/Method;

.field private mGetSmsFormat:Ljava/lang/reflect/Method;

.field private mGetSmsOverIp:Ljava/lang/reflect/Method;

.field private mSendSms:Ljava/lang/reflect/Method;

.field private mSetRetryCount:Ljava/lang/reflect/Method;

.field private final mSlotId:I

.field private mTarget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 375
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;-><init>()V

    .line 376
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mContext:Landroid/content/Context;

    .line 377
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    .line 378
    return-void
.end method

.method private declared-synchronized ensureTarget()Ljava/lang/Object;
    .registers 14

    monitor-enter p0

    .line 381
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;

    if-eqz v0, :cond_9

    .line 382
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_113

    monitor-exit p0

    return-object v0

    .line 384
    :cond_9
    :try_start_9
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_113

    .line 386
    :try_start_d
    const-string v2, "com.google.ims.ImsSmsImpl"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 387
    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x1

    aput-object v5, v4, v7

    const-class v5, Landroid/telephony/ims/stub/ImsSmsImplBase;

    const/4 v8, 0x2

    aput-object v5, v4, v8

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 389
    new-array v5, v3, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mContext:Landroid/content/Context;

    aput-object v9, v5, v6

    iget v9, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v5, v7

    aput-object p0, v5, v8

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 390
    const-string v5, "sendSms"

    const/4 v9, 0x6

    new-array v9, v9, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v8

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v3

    const-class v10, Ljava/lang/String;

    const/4 v11, 0x4

    aput-object v10, v9, v11

    const/4 v10, 0x5

    const-class v12, [B

    aput-object v12, v9, v10

    invoke-virtual {v2, v5, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    iput-object v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSendSms:Ljava/lang/reflect/Method;

    .line 392
    const-string v5, "setRetryCount"

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v8

    invoke-virtual {v2, v5, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    iput-object v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSetRetryCount:Ljava/lang/reflect/Method;

    .line 393
    const-string v5, "acknowledgeSms"

    new-array v9, v11, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v8

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v3

    invoke-virtual {v2, v5, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    iput-object v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mAckSms:Ljava/lang/reflect/Method;

    .line 395
    const-string v5, "acknowledgeSmsReport"

    new-array v9, v11, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v6

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v8

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v9, v3

    invoke-virtual {v2, v5, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mAckSmsReport:Ljava/lang/reflect/Method;

    .line 397
    const-string v3, "getSmsFormat"

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsFormat:Ljava/lang/reflect/Method;

    .line 398
    const-string v3, "getSmsOverIp"

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsOverIp:Ljava/lang/reflect/Method;

    .line 399
    const-string v3, "getMnoName"

    new-array v5, v6, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetMnoName:Ljava/lang/reflect/Method;

    .line 400
    iput-object v4, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;

    .line 401
    const-string v2, "SecCompatImsService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Instantiated ImsSmsImpl slot="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ec
    .catchall {:try_start_d .. :try_end_ec} :catchall_ed

    goto :goto_106

    .line 402
    :catchall_ed
    move-exception v2

    .line 403
    :try_start_ee
    const-string v3, "SecCompatImsService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to instantiate ImsSmsImpl slot="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_106
    .catchall {:try_start_ee .. :try_end_106} :catchall_10e

    .line 405
    :goto_106
    :try_start_106
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 406
    nop

    .line 407
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;
    :try_end_10c
    .catchall {:try_start_106 .. :try_end_10c} :catchall_113

    monitor-exit p0

    return-object v0

    .line 405
    :catchall_10e
    move-exception v2

    :try_start_10f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v2
    :try_end_113
    .catchall {:try_start_10f .. :try_end_113} :catchall_113

    .line 380
    :catchall_113
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private resolveSimSmscHex()Ljava/lang/String;
    .registers 10

    .line 418
    const-string v0, "SecCompatImsService"

    const/4 v1, 0x0

    :try_start_3
    iget v2, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v2

    .line 419
    const/4 v3, 0x0

    if-eqz v2, :cond_1e

    array-length v4, v2

    if-lez v4, :cond_1e

    aget v4, v2, v3

    .line 420
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-eqz v4, :cond_1e

    aget v2, v2, v3

    .line 421
    invoke-static {v2}, Landroid/telephony/SmsManager;->getSmsManagerForSubscriptionId(I)Landroid/telephony/SmsManager;

    move-result-object v2

    goto :goto_22

    .line 422
    :cond_1e
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v2

    .line 423
    :goto_22
    if-nez v2, :cond_25

    return-object v1

    .line 424
    :cond_25
    const-class v4, Landroid/telephony/SmsManager;

    const-string v5, "getSmscAddress"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 425
    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 426
    instance-of v4, v2, Ljava/lang/String;

    if-nez v4, :cond_3a

    return-object v1

    .line 427
    :cond_3a
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 428
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_47

    return-object v1

    .line 429
    :cond_47
    const/16 v4, 0x2c

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 430
    if-lez v4, :cond_53

    .line 431
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 433
    :cond_53
    const-string v4, "\""

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 434
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_66

    return-object v1

    .line 435
    :cond_66
    invoke-static {v2}, Landroid/telephony/PhoneNumberUtils;->networkPortionToCalledPartyBCDWithLength(Ljava/lang/String;)[B

    move-result-object v2

    .line 436
    if-eqz v2, :cond_bb

    array-length v4, v2

    const/4 v5, 0x1

    if-gt v4, v5, :cond_71

    goto :goto_bb

    .line 437
    :cond_71
    new-instance v4, Ljava/lang/StringBuilder;

    array-length v5, v2

    mul-int/lit8 v5, v5, 0x2

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 438
    array-length v5, v2

    :goto_7a
    if-ge v3, v5, :cond_97

    aget-byte v6, v2, v3

    .line 439
    shr-int/lit8 v7, v6, 0x4

    and-int/lit8 v7, v7, 0xf

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Character;->forDigit(II)C

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 440
    and-int/lit8 v6, v6, 0xf

    invoke-static {v6, v8}, Ljava/lang/Character;->forDigit(II)C

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 438
    add-int/lit8 v3, v3, 0x1

    goto :goto_7a

    .line 442
    :cond_97
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Resolved SIM SMSC slot="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " hexLen="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_ba
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_ba} :catch_d4
    .catchall {:try_start_3 .. :try_end_ba} :catchall_bc

    return-object v0

    .line 436
    :cond_bb
    :goto_bb
    return-object v1

    .line 446
    :catchall_bc
    move-exception v2

    .line 447
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resolveSimSmscHex failed slot="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 448
    return-object v1

    .line 444
    :catch_d4
    move-exception v0

    .line 445
    return-object v1
.end method


# virtual methods
.method public acknowledgeSms(III)V
    .registers 11

    .line 501
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 502
    if-nez v0, :cond_7

    return-void

    .line 503
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 505
    if-eqz p2, :cond_e

    goto :goto_f

    :cond_e
    move p2, p1

    .line 506
    :goto_f
    :try_start_f
    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mAckSms:Ljava/lang/reflect/Method;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v5

    const/4 p1, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, p1

    const/4 p1, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, p1

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_f .. :try_end_35} :catchall_36

    goto :goto_4f

    .line 507
    :catchall_36
    move-exception p1

    .line 508
    :try_start_37
    const-string p2, "SecCompatImsService"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "acknowledgeSms failed slot="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4f
    .catchall {:try_start_37 .. :try_end_4f} :catchall_54

    .line 510
    :goto_4f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 511
    nop

    .line 512
    return-void

    .line 510
    :catchall_54
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public acknowledgeSmsReport(III)V
    .registers 11

    .line 516
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 517
    if-nez v0, :cond_7

    return-void

    .line 518
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 520
    :try_start_b
    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mAckSmsReport:Ljava/lang/reflect/Method;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v4, v5

    const/4 p1, 0x2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, p1

    const/4 p1, 0x3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, p1

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_32

    goto :goto_4b

    .line 521
    :catchall_32
    move-exception p1

    .line 522
    :try_start_33
    const-string p2, "SecCompatImsService"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "acknowledgeSmsReport failed slot="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4b
    .catchall {:try_start_33 .. :try_end_4b} :catchall_50

    .line 524
    :goto_4b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 525
    nop

    .line 526
    return-void

    .line 524
    :catchall_50
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getSmsFormat()Ljava/lang/String;
    .registers 8

    .line 530
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 531
    if-nez v0, :cond_b

    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 532
    :cond_b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 534
    :try_start_f
    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsFormat:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget v6, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 535
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_28

    check-cast v0, Ljava/lang/String;

    goto :goto_2c

    :cond_28
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 540
    :goto_2c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 535
    return-object v0

    .line 536
    :catchall_30
    move-exception v0

    .line 537
    :try_start_31
    const-string v3, "SecCompatImsService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSmsFormat failed slot="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 538
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0
    :try_end_4d
    .catchall {:try_start_31 .. :try_end_4d} :catchall_51

    .line 540
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 538
    return-object v0

    .line 540
    :catchall_51
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method

.method isSmsOverIpEnabled()Z
    .registers 9

    .line 545
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 546
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 547
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 549
    :try_start_c
    iget-object v4, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsOverIp:Ljava/lang/reflect/Method;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    iget v7, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {v4, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 550
    instance-of v4, v0, Ljava/lang/Boolean;

    if-eqz v4, :cond_2a

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    if-eqz v0, :cond_2a

    move v1, v5

    .line 555
    :cond_2a
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 550
    return v1

    .line 551
    :catchall_2e
    move-exception v0

    .line 552
    :try_start_2f
    const-string v4, "SecCompatImsService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getSmsOverIp failed slot="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_47
    .catchall {:try_start_2f .. :try_end_47} :catchall_4c

    .line 553
    nop

    .line 555
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 553
    return v1

    .line 555
    :catchall_4c
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method

.method public onReady()V
    .registers 3

    .line 412
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SecImsSmsImpl ready slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    return-void
.end method

.method public sendSms(IILjava/lang/String;Ljava/lang/String;Z[B)V
    .registers 23

    .line 455
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, p3

    invoke-direct/range {p0 .. p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v4

    .line 456
    const/4 v5, 0x4

    const/4 v6, 0x1

    if-nez v4, :cond_14

    .line 457
    invoke-virtual {v1, v2, v3, v5, v6}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->onSendSmsResult(IIII)V

    .line 459
    return-void

    .line 461
    :cond_14
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 463
    const/4 v9, 0x2

    const-string v10, "SecCompatImsService"

    const/4 v11, 0x3

    const/4 v12, 0x0

    if-eqz p5, :cond_3e

    .line 464
    :try_start_1f
    iget-object v13, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSetRetryCount:Ljava/lang/reflect/Method;

    new-array v14, v11, [Ljava/lang/Object;

    iget v15, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v14, v12

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v14, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v14, v9

    invoke-virtual {v13, v4, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    .line 487
    :catchall_3b
    move-exception v0

    goto/16 :goto_c6

    .line 466
    :cond_3e
    :goto_3e
    nop

    .line 467
    if-eqz p4, :cond_4b

    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_48

    goto :goto_4b

    :cond_48
    move-object/from16 v13, p4

    goto :goto_80

    .line 468
    :cond_4b
    :goto_4b
    const-string v13, "3gpp2"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_56

    .line 469
    const-string v13, ""

    goto :goto_80

    .line 471
    :cond_56
    invoke-direct/range {p0 .. p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->resolveSimSmscHex()Ljava/lang/String;

    move-result-object v13

    .line 472
    if-eqz v13, :cond_62

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_80

    .line 473
    :cond_62
    iget-object v13, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetMnoName:Ljava/lang/reflect/Method;

    new-array v14, v12, [Ljava/lang/Object;

    invoke-virtual {v13, v4, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 474
    if-eqz v13, :cond_a5

    const-string v14, "RJIL"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_7e

    const-string v14, "CTC"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_a5

    .line 475
    :cond_7e
    const-string v13, "00"

    .line 486
    :cond_80
    :goto_80
    iget-object v14, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSendSms:Ljava/lang/reflect/Method;

    const/4 v15, 0x6

    new-array v15, v15, [Ljava/lang/Object;

    iget v5, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v15, v12

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v15, v6

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v15, v9

    aput-object v0, v15, v11

    const/4 v5, 0x4

    aput-object v13, v15, v5

    const/4 v0, 0x5

    aput-object p6, v15, v0

    invoke-virtual {v14, v4, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e2

    .line 477
    :cond_a5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No SIM SMSC for mno="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "; falling back to CS/SGs"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4, v6}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->onSendSmsResult(IIII)V
    :try_end_c2
    .catchall {:try_start_1f .. :try_end_c2} :catchall_3b

    .line 495
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 481
    return-void

    .line 488
    :goto_c6
    :try_start_c6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sendSms failed slot="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_dc
    .catchall {:try_start_c6 .. :try_end_dc} :catchall_e7

    .line 490
    const/4 v4, 0x4

    :try_start_dd
    invoke-virtual {v1, v2, v3, v4, v6}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->onSendSmsResult(IIII)V
    :try_end_e0
    .catch Ljava/lang/RuntimeException; {:try_start_dd .. :try_end_e0} :catch_e1
    .catchall {:try_start_dd .. :try_end_e0} :catchall_e7

    .line 493
    goto :goto_e2

    .line 492
    :catch_e1
    move-exception v0

    .line 495
    :goto_e2
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 496
    nop

    .line 497
    return-void

    .line 495
    :catchall_e7
    move-exception v0

    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method
