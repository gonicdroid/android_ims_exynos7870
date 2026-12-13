.class final Lcom/google/ims/SecCompatImsService$SecMmTelFeature;
.super Landroid/telephony/ims/feature/MmTelFeature;
.source "SecCompatImsService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/ims/SecCompatImsService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SecMmTelFeature"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;,
        Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

.field private final mIncomingAction:Ljava/lang/String;

.field private final mIncomingReceiver:Landroid/content/BroadcastReceiver;

.field private mReceiverRegistered:Z

.field private final mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;

.field private volatile mRemoved:Z

.field private volatile mSessionId:I

.field private volatile mSessionOpened:Z

.field private final mSlotId:I

.field private mSmsImpl:Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

.field private final mSmsLock:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;ILcom/google/ims/SecCompatImsService$SecImsRegistration;)V
    .registers 5

    .line 665
    invoke-direct {p0}, Landroid/telephony/ims/feature/MmTelFeature;-><init>()V

    .line 565
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSmsLock:Ljava/lang/Object;

    .line 567
    const/4 v0, 0x1

    iput v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    .line 568
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mRemoved:Z

    .line 569
    iput-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionOpened:Z

    .line 570
    iput-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReceiverRegistered:Z

    .line 572
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$1;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingReceiver:Landroid/content/BroadcastReceiver;

    .line 590
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$2;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V

    iput-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 666
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    .line 667
    iput p2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    .line 668
    iput-object p3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    .line 669
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "com.google.ims.IMS_INCOMING_CALL_"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingAction:Ljava/lang/String;

    .line 670
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->setFeatureState(I)V

    .line 671
    iget-object p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget p2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-static {p1, p2}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 672
    return-void
.end method

.method static synthetic access$1100(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 560
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 560
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Ljava/lang/String;
    .registers 1

    .line 560
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingAction:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I
    .registers 1

    .line 560
    iget p0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    return p0
.end method

.method static synthetic access$400(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
    .registers 1

    .line 560
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)I
    .registers 1

    .line 560
    iget p0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    return p0
.end method

.method static synthetic access$600(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)Lcom/google/ims/SecCompatImsService$SecImsRegistration;
    .registers 1

    .line 560
    iget-object p0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReg:Lcom/google/ims/SecCompatImsService$SecImsRegistration;

    return-object p0
.end method

.method static synthetic access$700(I)I
    .registers 1

    .line 560
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toImsRegTech(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$800([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    .registers 1

    .line 560
    invoke-static {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->convertCapabilities([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private static convertCapabilities([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    .registers 8

    .line 695
    new-instance v0, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    invoke-direct {v0}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;-><init>()V

    .line 696
    if-nez p0, :cond_8

    .line 697
    return-object v0

    .line 699
    :cond_8
    const/16 v1, 0x8

    new-array v2, v1, [Z

    .line 700
    const/4 v3, 0x0

    move v4, v3

    :goto_e
    array-length v5, v2

    const/4 v6, 0x1

    if-ge v4, v5, :cond_20

    array-length v5, p0

    if-ge v4, v5, :cond_20

    .line 701
    aget v5, p0, v4

    if-ne v5, v4, :cond_1a

    goto :goto_1b

    :cond_1a
    move v6, v3

    :goto_1b
    aput-boolean v6, v2, v4

    .line 700
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 703
    :cond_20
    aget-boolean p0, v2, v3

    const/4 v3, 0x2

    if-nez p0, :cond_29

    aget-boolean p0, v2, v3

    if-eqz p0, :cond_2c

    .line 704
    :cond_29
    invoke-virtual {v0, v6}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 706
    :cond_2c
    aget-boolean p0, v2, v6

    if-nez p0, :cond_35

    const/4 p0, 0x3

    aget-boolean p0, v2, p0

    if-eqz p0, :cond_38

    .line 707
    :cond_35
    invoke-virtual {v0, v3}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 709
    :cond_38
    const/4 p0, 0x4

    aget-boolean v3, v2, p0

    if-nez v3, :cond_42

    const/4 v3, 0x5

    aget-boolean v3, v2, v3

    if-eqz v3, :cond_45

    .line 710
    :cond_42
    invoke-virtual {v0, p0}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 712
    :cond_45
    const/4 p0, 0x6

    aget-boolean p0, v2, p0

    if-nez p0, :cond_4f

    const/4 p0, 0x7

    aget-boolean p0, v2, p0

    if-eqz p0, :cond_52

    .line 713
    :cond_4f
    invoke-virtual {v0, v1}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 715
    :cond_52
    return-object v0
.end method

.method private static convertCapability(II)I
    .registers 6

    .line 719
    const/16 v0, 0x8

    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez p1, :cond_16

    .line 720
    if-eq p0, v3, :cond_14

    if-eq p0, v2, :cond_13

    if-eq p0, v1, :cond_12

    if-eq p0, v0, :cond_10

    .line 728
    goto :goto_28

    :cond_10
    const/4 p0, 0x6

    return p0

    .line 726
    :cond_12
    return v1

    .line 724
    :cond_13
    return v3

    .line 722
    :cond_14
    const/4 p0, 0x0

    return p0

    .line 730
    :cond_16
    if-ne p1, v3, :cond_28

    .line 731
    if-eq p0, v3, :cond_27

    if-eq p0, v2, :cond_25

    if-eq p0, v1, :cond_23

    if-eq p0, v0, :cond_21

    goto :goto_28

    .line 739
    :cond_21
    const/4 p0, 0x7

    return p0

    .line 737
    :cond_23
    const/4 p0, 0x5

    return p0

    .line 735
    :cond_25
    const/4 p0, 0x3

    return p0

    .line 733
    :cond_27
    return v2

    .line 742
    :cond_28
    :goto_28
    const/4 p0, -0x1

    return p0
.end method

.method private createIncomingCallPendingIntent()Landroid/app/PendingIntent;
    .registers 5

    .line 746
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingAction:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 747
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 748
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private getSmsImplInstance()Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;
    .registers 5

    .line 819
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSmsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 820
    :try_start_3
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSmsImpl:Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    if-nez v1, :cond_12

    .line 821
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-direct {v1, v2, v3}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSmsImpl:Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    .line 823
    :cond_12
    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSmsImpl:Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    monitor-exit v0

    return-object v1

    .line 824
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method static synthetic lambda$onFeatureRemoved$1(ILcom/android/ims/internal/IImsService;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 813
    invoke-interface {p1, p0}, Lcom/android/ims/internal/IImsService;->close(I)V

    return-void
.end method

.method private static runWithClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 998
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1000
    :try_start_4
    invoke-interface {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionAction;->run()V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_c

    .line 1002
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1003
    nop

    .line 1004
    return-void

    .line 1002
    :catchall_c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method private setSingleCapability(Lcom/android/ims/internal/IImsConfig;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 898
    move-object v8, p0

    move/from16 v9, p3

    invoke-virtual/range {p2 .. p2}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v0

    invoke-virtual/range {p2 .. p2}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v1

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->convertCapability(II)I

    move-result v10

    .line 899
    invoke-virtual/range {p2 .. p2}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v0

    invoke-static {v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toNetworkType(I)I

    move-result v11

    .line 900
    const/4 v0, -0x1

    if-eq v10, v0, :cond_92

    if-nez v11, :cond_1e

    goto/16 :goto_92

    .line 904
    :cond_1e
    new-instance v12, Ljava/util/concurrent/CountDownLatch;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 905
    new-instance v14, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;

    move-object v0, v14

    move-object v1, p0

    move v2, v10

    move v3, v11

    move-object v4, v12

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$4;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;IILjava/util/concurrent/CountDownLatch;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;)V

    move-object/from16 v0, p1

    invoke-interface {v0, v10, v11, v9, v14}, Lcom/android/ims/internal/IImsConfig;->setFeatureValue(IIILcom/android/ims/ImsConfigListener;)V

    .line 916
    const-wide/16 v0, 0x7d0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v12, v0, v1, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 917
    invoke-virtual/range {p2 .. p2}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getCapability()I

    move-result v0

    if-ne v0, v13, :cond_91

    .line 918
    invoke-virtual/range {p2 .. p2}, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;->getRadioTech()I

    move-result v0

    if-nez v0, :cond_91

    .line 919
    iget v0, v8, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    if-nez v0, :cond_53

    const-string v0, "voicecall_type"

    goto :goto_55

    :cond_53
    const-string v0, "voicecall_type2"

    .line 920
    :goto_55
    if-ne v9, v13, :cond_58

    const/4 v13, 0x0

    .line 921
    :cond_58
    iget-object v1, v8, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0, v13}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 922
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeEnabledCapabilities VoLTE slot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v8, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " val="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    :cond_91
    return-void

    .line 902
    :cond_92
    :goto_92
    return-void
.end method

.method private static toImsRegTech(I)I
    .registers 3

    .line 675
    if-eqz p0, :cond_12

    const/16 v0, 0xe

    if-ne p0, v0, :cond_7

    goto :goto_12

    .line 678
    :cond_7
    const/4 v0, 0x1

    if-eq p0, v0, :cond_11

    const/16 v1, 0x12

    if-ne p0, v1, :cond_f

    goto :goto_11

    .line 681
    :cond_f
    const/4 p0, -0x1

    return p0

    .line 679
    :cond_11
    :goto_11
    return v0

    .line 676
    :cond_12
    :goto_12
    const/4 p0, 0x0

    return p0
.end method

.method private static toNetworkType(I)I
    .registers 2

    .line 685
    if-nez p0, :cond_5

    .line 686
    const/16 p0, 0xd

    return p0

    .line 688
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 689
    const/16 p0, 0x12

    return p0

    .line 691
    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method private tryOpenSession(Landroid/app/PendingIntent;)Z
    .registers 10

    .line 753
    const-string v0, "SecCompatImsService"

    # invokes: Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->access$900()Lcom/android/ims/internal/IImsService;

    move-result-object v1

    .line 754
    const/4 v2, 0x0

    if-eqz v1, :cond_6f

    iget-boolean v3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mRemoved:Z

    if-eqz v3, :cond_e

    goto :goto_6f

    .line 757
    :cond_e
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 759
    :try_start_12
    iget v5, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    iget-object v6, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    const/4 v7, 0x1

    invoke-interface {v1, v5, v7, p1, v6}, Lcom/android/ims/internal/IImsService;->open(IILandroid/app/PendingIntent;Lcom/android/ims/internal/IImsRegistrationListener;)I

    move-result p1

    .line 760
    if-lez p1, :cond_1f

    .line 761
    iput p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    .line 763
    :cond_1f
    iget p1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    iget-object v5, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mFanoutListener:Lcom/android/ims/internal/IImsRegistrationListener;

    invoke-interface {v1, p1, v7, v5}, Lcom/android/ims/internal/IImsService;->addRegistrationListener(IILcom/android/ims/internal/IImsRegistrationListener;)V

    .line 764
    iput-boolean v7, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionOpened:Z

    .line 765
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Opened ims6 session slot="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " sid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_48} :catch_4f
    .catchall {:try_start_12 .. :try_end_48} :catchall_4d

    .line 766
    nop

    .line 771
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 766
    return v7

    .line 771
    :catchall_4d
    move-exception p1

    goto :goto_6b

    .line 767
    :catch_4f
    move-exception p1

    .line 768
    :try_start_50
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "open/addRegistrationListener failed slot="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_66
    .catchall {:try_start_50 .. :try_end_66} :catchall_4d

    .line 769
    nop

    .line 771
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 769
    return v2

    .line 771
    :goto_6b
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1

    .line 755
    :cond_6f
    :goto_6f
    return v2
.end method

.method private static withClearedIdentity(Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 989
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 991
    :try_start_4
    invoke-interface {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$SessionCall;->run()Ljava/lang/Object;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_c

    .line 993
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 991
    return-object p0

    .line 993
    :catchall_c
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method

.method private static wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;
    .registers 2

    .line 1007
    if-nez p0, :cond_4

    .line 1008
    const/4 p0, 0x0

    return-object p0

    .line 1010
    :cond_4
    new-instance v0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;

    invoke-direct {v0, p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$8;-><init>(Lcom/android/ims/internal/IImsCallSession;)V

    return-object v0
.end method


# virtual methods
.method public changeEnabledCapabilities(Landroid/telephony/ims/feature/CapabilityChangeRequest;Landroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;)V
    .registers 9

    .line 873
    if-nez p1, :cond_3

    return-void

    .line 874
    :cond_3
    # invokes: Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->access$900()Lcom/android/ims/internal/IImsService;

    move-result-object v0

    .line 875
    if-nez v0, :cond_a

    return-void

    .line 876
    :cond_a
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 878
    :try_start_e
    iget v3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-interface {v0, v3}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object v0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_14} :catch_4e
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_14} :catch_4e
    .catchall {:try_start_e .. :try_end_14} :catchall_4c

    .line 879
    if-nez v0, :cond_1a

    .line 891
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 879
    return-void

    .line 881
    :cond_1a
    :try_start_1a
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->getCapabilitiesToDisable()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_22
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 882
    const/4 v5, 0x0

    invoke-direct {p0, v0, v4, v5, p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->setSingleCapability(Lcom/android/ims/internal/IImsConfig;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;)V

    .line 883
    goto :goto_22

    .line 885
    :cond_33
    invoke-virtual {p1}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->getCapabilitiesToEnable()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_56

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;

    .line 886
    const/4 v4, 0x1

    invoke-direct {p0, v0, v3, v4, p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->setSingleCapability(Lcom/android/ims/internal/IImsConfig;Landroid/telephony/ims/feature/CapabilityChangeRequest$CapabilityPair;ILandroid/telephony/ims/feature/ImsFeature$CapabilityCallbackProxy;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_4b} :catch_4e
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_4b} :catch_4e
    .catchall {:try_start_1a .. :try_end_4b} :catchall_4c

    .line 887
    goto :goto_3b

    .line 891
    :catchall_4c
    move-exception p1

    goto :goto_5b

    .line 888
    :catch_4e
    move-exception p1

    .line 889
    :try_start_4f
    const-string p2, "SecCompatImsService"

    const-string v0, "changeEnabledCapabilities failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_4c

    .line 891
    :cond_56
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 892
    nop

    .line 893
    return-void

    .line 891
    :goto_5b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1
.end method

.method public createCallProfile(II)Landroid/telephony/ims/ImsCallProfile;
    .registers 4

    .line 929
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$PWYu7whClJ1ArGoKu8dJ9cSKzUk;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;II)V

    const-string p1, "createCallProfile"

    const/4 p2, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, p2, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/ims/ImsCallProfile;

    return-object p1
.end method

.method public createCallSessionInterface(Landroid/telephony/ims/ImsCallProfile;)Lcom/android/ims/internal/IImsCallSession;
    .registers 4

    .line 935
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;

    invoke-direct {v0, p0, p1}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$TbTc15emZXBLGl870SkNLsigLuQ;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Landroid/telephony/ims/ImsCallProfile;)V

    const-string p1, "createCallSession"

    const/4 v1, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {p1, v1, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/ims/internal/IImsCallSession;

    invoke-static {p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->wrapCallSession(Lcom/android/ims/internal/IImsCallSession;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public getEcbm()Landroid/telephony/ims/stub/ImsEcbmImplBase;
    .registers 4

    .line 953
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$g6y_Xw4-bQ6eOZN1hiWbd3-3F1w;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$g6y_Xw4-bQ6eOZN1hiWbd3-3F1w;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V

    const-string v1, "getEcbmInterface"

    const/4 v2, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {v1, v2, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsEcbm;

    .line 955
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$6;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$6;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Lcom/android/ims/internal/IImsEcbm;)V

    return-object v1
.end method

.method public getMultiEndpoint()Landroid/telephony/ims/stub/ImsMultiEndpointImplBase;
    .registers 4

    .line 965
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$UwMh8zhu632IZtHHaD1RPI8Gd2M;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$UwMh8zhu632IZtHHaD1RPI8Gd2M;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V

    const-string v1, "getMultiEndpointInterface"

    const/4 v2, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {v1, v2, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsMultiEndpoint;

    .line 967
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$7;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$7;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Lcom/android/ims/internal/IImsMultiEndpoint;)V

    return-object v1
.end method

.method public getSmsImplementation()Landroid/telephony/ims/stub/ImsSmsImplBase;
    .registers 2

    .line 829
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->getSmsImplInstance()Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    move-result-object v0

    return-object v0
.end method

.method public getUt()Landroid/telephony/ims/stub/ImsUtImplBase;
    .registers 4

    .line 941
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$WVcr6_-jLjJEaTpnDSTIfbl6lAU;

    invoke-direct {v0, p0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$WVcr6_-jLjJEaTpnDSTIfbl6lAU;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;)V

    const-string v1, "getUtInterface"

    const/4 v2, 0x0

    # invokes: Lcom/google/ims/SecCompatImsService;->callIms(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;
    invoke-static {v1, v2, v0}, Lcom/google/ims/SecCompatImsService;->access$100(Ljava/lang/String;Ljava/lang/Object;Lcom/google/ims/SecCompatImsService$RemoteCall;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/internal/IImsUt;

    .line 943
    new-instance v1, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$5;

    invoke-direct {v1, p0, v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$5;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Lcom/android/ims/internal/IImsUt;)V

    return-object v1
.end method

.method public synthetic lambda$createCallProfile$2$SecCompatImsService$SecMmTelFeature(IILcom/android/ims/internal/IImsService;)Landroid/telephony/ims/ImsCallProfile;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 930
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->createCallProfile(III)Landroid/telephony/ims/ImsCallProfile;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$createCallSessionInterface$3$SecCompatImsService$SecMmTelFeature(Landroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsCallSession;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 936
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    const/4 v1, 0x0

    invoke-interface {p2, v0, p1, v1}, Lcom/android/ims/internal/IImsService;->createCallSession(ILandroid/telephony/ims/ImsCallProfile;Lcom/android/ims/internal/IImsCallSessionListener;)Lcom/android/ims/internal/IImsCallSession;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getEcbm$5$SecCompatImsService$SecMmTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsEcbm;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 954
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getEcbmInterface(I)Lcom/android/ims/internal/IImsEcbm;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getMultiEndpoint$6$SecCompatImsService$SecMmTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsMultiEndpoint;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 966
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getMultiEndpointInterface(I)Lcom/android/ims/internal/IImsMultiEndpoint;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$getUt$4$SecCompatImsService$SecMmTelFeature(Lcom/android/ims/internal/IImsService;)Lcom/android/ims/internal/IImsUt;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 942
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-interface {p1, v0}, Lcom/android/ims/internal/IImsService;->getUtInterface(I)Lcom/android/ims/internal/IImsUt;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$onFeatureReady$0$SecCompatImsService$SecMmTelFeature(Landroid/app/PendingIntent;)V
    .registers 5

    .line 786
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xf

    if-ge v0, v1, :cond_1e

    iget-boolean v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mRemoved:Z

    if-nez v1, :cond_1e

    iget-boolean v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionOpened:Z

    if-nez v1, :cond_1e

    .line 788
    const-wide/16 v1, 0x1f4

    :try_start_f
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_12} :catch_1d

    .line 791
    nop

    .line 792
    invoke-direct {p0, p1}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->tryOpenSession(Landroid/app/PendingIntent;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 793
    goto :goto_1e

    .line 786
    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 789
    :catch_1d
    move-exception p1

    .line 796
    :cond_1e
    :goto_1e
    return-void
.end method

.method public synthetic lambda$setUiTtyMode$7$SecCompatImsService$SecMmTelFeature(ILandroid/os/Message;Lcom/android/ims/internal/IImsService;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 977
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    invoke-interface {p3, v0, p1, p2}, Lcom/android/ims/internal/IImsService;->setUiTTYMode(IILandroid/os/Message;)V

    return-void
.end method

.method public onFeatureReady()V
    .registers 5

    .line 777
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFeatureReady slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-static {v0, v1}, Lcom/google/ims/SecCompatImsService;->ensureImsApnAsync(Landroid/content/Context;I)V

    .line 779
    iget-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReceiverRegistered:Z

    if-nez v0, :cond_34

    .line 780
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    iget-object v3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingAction:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 781
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReceiverRegistered:Z

    .line 783
    :cond_34
    invoke-direct {p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->createIncomingCallPendingIntent()Landroid/app/PendingIntent;

    move-result-object v0

    .line 784
    invoke-direct {p0, v0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->tryOpenSession(Landroid/app/PendingIntent;)Z

    move-result v1

    if-nez v1, :cond_5e

    .line 785
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;

    invoke-direct {v2, p0, v0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$LQZwpKhTyjq2zrzqt3yjpUJrjt8;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;Landroid/app/PendingIntent;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ImsOpen-"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 796
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 798
    :cond_5e
    return-void
.end method

.method public onFeatureRemoved()V
    .registers 4

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onFeatureRemoved slot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecCompatImsService"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mRemoved:Z

    .line 804
    iget-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReceiverRegistered:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    .line 806
    :try_start_20
    iget-object v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mIncomingReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_20 .. :try_end_27} :catch_28

    .line 808
    goto :goto_29

    .line 807
    :catch_28
    move-exception v0

    .line 809
    :goto_29
    iput-boolean v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mReceiverRegistered:Z

    .line 811
    :cond_2b
    iget-boolean v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionOpened:Z

    if-eqz v0, :cond_3d

    .line 812
    iget v0, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionId:I

    .line 813
    new-instance v2, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$KHE5q3khQbAJRfqsTy74PFv33Aw;

    invoke-direct {v2, v0}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$KHE5q3khQbAJRfqsTy74PFv33Aw;-><init>(I)V

    const-string v0, "onFeatureRemoved"

    # invokes: Lcom/google/ims/SecCompatImsService;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    invoke-static {v0, v2}, Lcom/google/ims/SecCompatImsService;->access$1000(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 814
    iput-boolean v1, p0, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSessionOpened:Z

    .line 816
    :cond_3d
    return-void
.end method

.method public queryCapabilityConfiguration(II)Z
    .registers 19

    .line 834
    const/16 v0, 0x8

    move/from16 v1, p1

    if-ne v1, v0, :cond_f

    .line 835
    invoke-direct/range {p0 .. p0}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->getSmsImplInstance()Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/ims/SecCompatImsService$SecImsSmsImpl;->isSmsOverIpEnabled()Z

    move-result v0

    return v0

    .line 837
    :cond_f
    invoke-static/range {p1 .. p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->convertCapability(II)I

    move-result v0

    .line 838
    invoke-static/range {p2 .. p2}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->toNetworkType(I)I

    move-result v7

    .line 839
    const/4 v1, -0x1

    const/4 v8, 0x0

    if-eq v0, v1, :cond_76

    if-nez v7, :cond_1e

    goto :goto_76

    .line 842
    :cond_1e
    # invokes: Lcom/google/ims/SecCompatImsService;->getIms()Lcom/android/ims/internal/IImsService;
    invoke-static {}, Lcom/google/ims/SecCompatImsService;->access$900()Lcom/android/ims/internal/IImsService;

    move-result-object v2

    .line 843
    if-nez v2, :cond_25

    return v8

    .line 844
    :cond_25
    new-instance v9, Ljava/util/concurrent/CountDownLatch;

    const/4 v10, 0x1

    invoke-direct {v9, v10}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 845
    new-array v11, v10, [I

    aput v1, v11, v8

    .line 846
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v12

    .line 848
    move-object/from16 v3, p0

    :try_start_35
    iget v1, v3, Lcom/google/ims/SecCompatImsService$SecMmTelFeature;->mSlotId:I

    invoke-interface {v2, v1}, Lcom/android/ims/internal/IImsService;->getConfigInterface(I)Lcom/android/ims/internal/IImsConfig;

    move-result-object v14
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_3b} :catch_65
    .catchall {:try_start_35 .. :try_end_3b} :catchall_63

    .line 849
    if-nez v14, :cond_41

    .line 861
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 849
    return v8

    .line 850
    :cond_41
    :try_start_41
    new-instance v15, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;

    move-object v1, v15

    move-object/from16 v2, p0

    move v3, v0

    move v4, v7

    move-object v5, v9

    move-object v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/google/ims/SecCompatImsService$SecMmTelFeature$3;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;IILjava/util/concurrent/CountDownLatch;[I)V

    invoke-interface {v14, v0, v7, v15}, Lcom/android/ims/internal/IImsConfig;->getFeatureValue(IILcom/android/ims/ImsConfigListener;)V
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_50} :catch_65
    .catchall {:try_start_41 .. :try_end_50} :catchall_63

    .line 861
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 862
    nop

    .line 864
    const-wide/16 v0, 0x7d0

    :try_start_56
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v9, v0, v1, v2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_5b
    .catch Ljava/lang/InterruptedException; {:try_start_56 .. :try_end_5b} :catch_5c

    .line 866
    goto :goto_5d

    .line 865
    :catch_5c
    move-exception v0

    .line 867
    :goto_5d
    aget v0, v11, v8

    if-ne v0, v10, :cond_62

    move v8, v10

    :cond_62
    return v8

    .line 861
    :catchall_63
    move-exception v0

    goto :goto_72

    .line 857
    :catch_65
    move-exception v0

    .line 858
    :try_start_66
    const-string v1, "SecCompatImsService"

    const-string v2, "queryCapabilityConfiguration failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6d
    .catchall {:try_start_66 .. :try_end_6d} :catchall_63

    .line 859
    nop

    .line 861
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 859
    return v8

    .line 861
    :goto_72
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0

    .line 840
    :cond_76
    :goto_76
    return v8
.end method

.method public setUiTtyMode(ILandroid/os/Message;)V
    .registers 4

    .line 977
    new-instance v0, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$RcpJ5ciURzecuj3A-CV0OKJ54rE;

    invoke-direct {v0, p0, p1, p2}, Lcom/google/ims/-$$Lambda$SecCompatImsService$SecMmTelFeature$RcpJ5ciURzecuj3A-CV0OKJ54rE;-><init>(Lcom/google/ims/SecCompatImsService$SecMmTelFeature;ILandroid/os/Message;)V

    const-string p1, "setUiTtyMode"

    # invokes: Lcom/google/ims/SecCompatImsService;->runIms(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V
    invoke-static {p1, v0}, Lcom/google/ims/SecCompatImsService;->access$1000(Ljava/lang/String;Lcom/google/ims/SecCompatImsService$RemoteAction;)V

    .line 978
    return-void
.end method
