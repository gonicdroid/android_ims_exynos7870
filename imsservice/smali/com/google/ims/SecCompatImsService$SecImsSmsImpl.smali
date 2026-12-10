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

.field private mGetSmsFormat:Ljava/lang/reflect/Method;

.field private mGetSmsOverIp:Ljava/lang/reflect/Method;

.field private mSendSms:Ljava/lang/reflect/Method;

.field private mSetRetryCount:Ljava/lang/reflect/Method;

.field private final mSlotId:I

.field private mTarget:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 373
    invoke-direct {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;-><init>()V

    .line 374
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mContext:Landroid/content/Context;

    .line 375
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    .line 376
    return-void
.end method

.method private declared-synchronized ensureTarget()Ljava/lang/Object;
    .registers 14

    monitor-enter p0

    .line 379
    :try_start_1
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;

    if-eqz v0, :cond_9

    .line 380
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_109

    monitor-exit p0

    return-object v0

    .line 382
    :cond_9
    :try_start_9
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_109

    .line 384
    :try_start_d
    const-string v2, "com.google.ims.ImsSmsImpl"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 385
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

    .line 387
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

    .line 388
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

    .line 390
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

    .line 391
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

    .line 393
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

    .line 395
    const-string v3, "getSmsFormat"

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    iput-object v3, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsFormat:Ljava/lang/reflect/Method;

    .line 396
    const-string v3, "getSmsOverIp"

    new-array v5, v7, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mGetSmsOverIp:Ljava/lang/reflect/Method;

    .line 397
    iput-object v4, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;

    .line 398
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
    :try_end_e2
    .catchall {:try_start_d .. :try_end_e2} :catchall_e3

    goto :goto_fc

    .line 399
    :catchall_e3
    move-exception v2

    .line 400
    :try_start_e4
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
    :try_end_fc
    .catchall {:try_start_e4 .. :try_end_fc} :catchall_104

    .line 402
    :goto_fc
    :try_start_fc
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 403
    nop

    .line 404
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mTarget:Ljava/lang/Object;
    :try_end_102
    .catchall {:try_start_fc .. :try_end_102} :catchall_109

    monitor-exit p0

    return-object v0

    .line 402
    :catchall_104
    move-exception v2

    :try_start_105
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v2
    :try_end_109
    .catchall {:try_start_105 .. :try_end_109} :catchall_109

    .line 378
    :catchall_109
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public acknowledgeSms(III)V
    .registers 11

    .line 442
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 443
    if-nez v0, :cond_7

    return-void

    .line 444
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 446
    :try_start_b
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
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_32

    goto :goto_4b

    .line 447
    :catchall_32
    move-exception p1

    .line 448
    :try_start_33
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
    :try_end_4b
    .catchall {:try_start_33 .. :try_end_4b} :catchall_50

    .line 450
    :goto_4b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 451
    nop

    .line 452
    return-void

    .line 450
    :catchall_50
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public acknowledgeSmsReport(III)V
    .registers 11

    .line 456
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 457
    if-nez v0, :cond_7

    return-void

    .line 458
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 460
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

    .line 461
    :catchall_32
    move-exception p1

    .line 462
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

    .line 464
    :goto_4b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 465
    nop

    .line 466
    return-void

    .line 464
    :catchall_50
    move-exception p1

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public getSmsFormat()Ljava/lang/String;
    .registers 8

    .line 470
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 471
    if-nez v0, :cond_b

    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 472
    :cond_b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 474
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

    .line 475
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_28

    check-cast v0, Ljava/lang/String;

    goto :goto_2c

    :cond_28
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_30

    .line 480
    :goto_2c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 475
    return-object v0

    .line 476
    :catchall_30
    move-exception v0

    .line 477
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

    .line 478
    invoke-super {p0}, Landroid/telephony/ims/stub/ImsSmsImplBase;->getSmsFormat()Ljava/lang/String;

    move-result-object v0
    :try_end_4d
    .catchall {:try_start_31 .. :try_end_4d} :catchall_51

    .line 480
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 478
    return-object v0

    .line 480
    :catchall_51
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method

.method isSmsOverIpEnabled()Z
    .registers 9

    .line 485
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 486
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 487
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 489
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

    .line 490
    instance-of v4, v0, Ljava/lang/Boolean;

    if-eqz v4, :cond_2a

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_2e

    if-eqz v0, :cond_2a

    move v1, v5

    .line 495
    :cond_2a
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 490
    return v1

    .line 491
    :catchall_2e
    move-exception v0

    .line 492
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

    .line 493
    nop

    .line 495
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 493
    return v1

    .line 495
    :catchall_4c
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method

.method public onReady()V
    .registers 3

    .line 409
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    .line 410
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

    .line 411
    return-void
.end method

.method public sendSms(IILjava/lang/String;Ljava/lang/String;Z[B)V
    .registers 16

    .line 416
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->ensureTarget()Ljava/lang/Object;

    move-result-object v0

    .line 417
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-nez v0, :cond_c

    .line 418
    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->onSendSmsResult(IIII)V

    .line 420
    return-void

    .line 422
    :cond_c
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 424
    const/4 v5, 0x0

    const/4 v6, 0x3

    if-eqz p5, :cond_2f

    .line 425
    :try_start_14
    iget-object p5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSetRetryCount:Ljava/lang/reflect/Method;

    new-array v7, v6, [Ljava/lang/Object;

    iget v8, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    invoke-virtual {p5, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    :cond_2f
    iget-object p5, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSendSms:Ljava/lang/reflect/Method;

    const/4 v7, 0x6

    new-array v7, v7, [Ljava/lang/Object;

    iget v8, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v1

    aput-object p3, v7, v6

    const/4 p3, 0x4

    aput-object p4, v7, p3

    const/4 p3, 0x5

    aput-object p6, v7, p3

    invoke-virtual {p5, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_53
    .catchall {:try_start_14 .. :try_end_53} :catchall_57

    .line 436
    :goto_53
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 437
    goto :goto_76

    .line 428
    :catchall_57
    move-exception p3

    .line 429
    :try_start_58
    const-string p4, "SecCompatImsService"

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "sendSms failed slot="

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p6, p0, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->mSlotId:I

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p4, p5, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_70
    .catchall {:try_start_58 .. :try_end_70} :catchall_77

    .line 431
    :try_start_70
    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->onSendSmsResult(IIII)V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_73} :catch_74
    .catchall {:try_start_70 .. :try_end_73} :catchall_77

    .line 434
    goto :goto_53

    .line 433
    :catch_74
    move-exception p1

    goto :goto_53

    .line 438
    :goto_76
    return-void

    .line 436
    :catchall_77
    move-exception p1

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method
