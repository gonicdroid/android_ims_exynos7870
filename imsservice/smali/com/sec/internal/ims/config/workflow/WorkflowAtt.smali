.class public Lcom/sec/internal/ims/config/workflow/WorkflowAtt;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.source "WorkflowAtt.java"


# static fields
.field private static final INTENT_TOKEN_EXPIRED_AFTER_MAX_RETRY:Ljava/lang/String; = "com.sec.internal.ims.config.workflow.token_expired_after_max_retry"

.field public static final LOG_TAG:Ljava/lang/String;

.field private static final RESET_TOKEN_TIMEOUT:J = 0x5265c00L

.field private static final RETRY_INTERVAL:[I


# instance fields
.field private expirationTime:J

.field private isACSsuccessful:Z

.field private isAirplaneModeObserverRegistered:Z

.field private isFailedToConnect:Z

.field private isFirstImsRegistrationDone:Z

.field private isImsRegiListenerRegistered:Z

.field private isMasterSwitchToggled:Z

.field private isRcsUserSettingObserverRegistered:Z

.field private isRetry:Z

.field private final mAirplaneModeObserver:Landroid/database/ContentObserver;

.field private final mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

.field private mMsisdn:Ljava/lang/String;

.field private final mRcsUserSettingObserver:Landroid/database/ContentObserver;

.field private mResetTokenIntent:Landroid/app/PendingIntent;

.field private mTrialCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    .line 74
    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->RETRY_INTERVAL:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x4b0
        0xe10
        0x1c20
        0x3840
        0x7080
    .end array-data
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 15
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 152
    move-object v11, p0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move/from16 v14, p5

    new-instance v5, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceAtt;

    invoke-direct {v5, v12, v13, v14}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapterPrimaryDeviceAtt;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    new-instance v6, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v6}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    new-instance v7, Lcom/sec/internal/ims/config/adapters/HttpAdapter;

    invoke-direct {v7}, Lcom/sec/internal/ims/config/adapters/HttpAdapter;-><init>()V

    new-instance v8, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;

    invoke-direct {v8}, Lcom/sec/internal/ims/config/adapters/XmlParserAdapter;-><init>()V

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-direct {v9, v12, v13}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v10, p5

    invoke-direct/range {v0 .. v10}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;Lcom/sec/internal/ims/config/interfaces/IHttpAdapter;Lcom/sec/internal/ims/config/interfaces/IXmlParserAdapter;Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;I)V

    .line 76
    const-wide/16 v0, 0x0

    iput-wide v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->expirationTime:J

    .line 79
    const/4 v0, 0x0

    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isMasterSwitchToggled:Z

    .line 87
    const/4 v1, 0x0

    iput-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    .line 111
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$1;

    invoke-direct {v1, p0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$1;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Landroid/os/Handler;)V

    iput-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsUserSettingObserver:Landroid/database/ContentObserver;

    .line 121
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$2;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$2;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    iput-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    .line 588
    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$11;

    invoke-direct {v1, p0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$11;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Landroid/os/Handler;)V

    iput-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    .line 156
    iput v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    .line 157
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isAirplaneModeObserverRegistered:Z

    .line 158
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRcsUserSettingObserverRegistered:Z

    .line 159
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isACSsuccessful:Z

    .line 160
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    .line 161
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    .line 162
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->registerAirplaneModeObserver()V

    .line 163
    invoke-direct {p0, v14}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->registerRcsUserSettingObserver(I)V

    .line 164
    iget-object v1, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->setDBTableMax(I)V

    .line 165
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isImsRegiListenerRegistered:Z

    .line 166
    iput-boolean v0, v11, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    .line 167
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->registerImsRegistrationListener()V

    .line 168
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->registerResetTokenIntentReceiver()V

    .line 169
    return-void
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;
    .param p1, "x1"    # Z

    .line 71
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isMasterSwitchToggled:Z

    return p1
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    return v0
.end method

.method static synthetic access$102(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;
    .param p1, "x1"    # Z

    .line 71
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mMsisdn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;
    .param p1, "x1"    # Ljava/lang/String;

    .line 71
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mMsisdn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->unregisterImsRegistrationListener()V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;
    .param p1, "x1"    # Z

    .line 71
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isACSsuccessful:Z

    return p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->loadPreConfig()V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowAtt;

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->stopResetTokenTimer()V

    return-void
.end method

.method private getConfigId(Ljava/lang/String;)I
    .locals 3
    .param p1, "resourceName"    # Ljava/lang/String;

    .line 798
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string/jumbo v1, "raw"

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 799
    :catch_0
    move-exception v0

    .line 800
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 801
    const/4 v1, -0x1

    return v1
.end method

.method private getMsisdn()Ljava/lang/String;
    .locals 3

    .line 561
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mMsisdn:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 562
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mMsisdn:Ljava/lang/String;

    .local v0, "registeredMsisdn":Ljava/lang/String;
    goto :goto_0

    .line 564
    .end local v0    # "registeredMsisdn":Ljava/lang/String;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 565
    .restart local v0    # "registeredMsisdn":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getMsisdn: use telephony msisdn"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    :goto_0
    return-object v0
.end method

.method private getTrialInterval()I
    .locals 3

    .line 705
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mTrialCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    iget v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->RETRY_INTERVAL:[I

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 707
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    .line 708
    aget v0, v1, v0

    return v0

    .line 710
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Trial Count is bigger than retry count. No more retry!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    .line 712
    const/4 v0, -0x1

    return v0
.end method

.method private isBinarySMSForcedEvent()Z
    .locals 1

    .line 603
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mStartForce:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isMasterSwitchToggled:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private loadPreConfig()V
    .locals 9

    .line 757
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadPreConfig()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->addEventLog(Ljava/lang/String;)V

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",LPC"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x13020101

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 760
    const/4 v0, 0x0

    .line 761
    .local v0, "is":Ljava/io/InputStream;
    const/4 v1, 0x0

    .line 762
    .local v1, "xml":Ljava/lang/String;
    const-string v2, "localconfig"

    .line 763
    .local v2, "fileName":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v3

    .line 766
    .local v3, "versionFromServer":I
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getConfigId(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v4

    move-object v0, v4

    .line 767
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v4

    .line 768
    .local v4, "size":I
    new-array v5, v4, [B

    .line 769
    .local v5, "buffer":[B
    invoke-virtual {v0, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    .line 770
    .local v6, "len":I
    if-gez v6, :cond_0

    .line 771
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v8, "Exception : fail to read buffer"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    :cond_0
    new-instance v7, Ljava/lang/String;

    const-string/jumbo v8, "utf-8"

    invoke-direct {v7, v5, v8}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v7

    .line 778
    .end local v4    # "size":I
    .end local v5    # "buffer":[B
    .end local v6    # "len":I
    nop

    .line 780
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 783
    :goto_0
    goto :goto_1

    .line 781
    :catch_0
    move-exception v4

    .line 782
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .end local v4    # "e":Ljava/io/IOException;
    goto :goto_0

    .line 778
    :catchall_0
    move-exception v4

    goto :goto_2

    .line 774
    :catch_1
    move-exception v4

    .line 775
    .local v4, "e1":Ljava/io/IOException;
    :try_start_2
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "failed to read "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 778
    .end local v4    # "e1":Ljava/io/IOException;
    if-eqz v0, :cond_1

    .line 780
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 786
    :cond_1
    :goto_1
    const-string v4, "att_preconfig"

    invoke-static {v1, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowLocalFile;->parseJson(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    .line 788
    .local v4, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v4, :cond_2

    .line 789
    const-string v5, "info/raw_config_xml_file"

    invoke-interface {v4, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 790
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getOpMode(Ljava/util/Map;)Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    move-result-object v5

    invoke-virtual {p0, v5, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V

    .line 791
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setVersionFromServer(I)V

    .line 792
    iget v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCodeNonRemote:I

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setLastErrorCode(I)V

    .line 794
    :cond_2
    return-void

    .line 778
    .end local v4    # "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_2
    if-eqz v0, :cond_3

    .line 780
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 783
    goto :goto_3

    .line 781
    :catch_2
    move-exception v5

    .line 782
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 783
    .end local v5    # "e":Ljava/io/IOException;
    :cond_3
    :goto_3
    throw v4
.end method

.method private registerAirplaneModeObserver()V
    .locals 4

    .line 571
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerAirplaneModeObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isAirplaneModeObserverRegistered:Z

    if-nez v0, :cond_0

    .line 573
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 574
    const-string v1, "airplane_mode_on"

    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    .line 573
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 576
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isAirplaneModeObserverRegistered:Z

    .line 578
    :cond_0
    return-void
.end method

.method private registerImsRegistrationListener()V
    .locals 3

    .line 908
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerImsRegistrationListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isImsRegiListenerRegistered:Z

    if-nez v0, :cond_0

    .line 911
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 912
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->registerListener(Lcom/sec/ims/IImsRegistrationListener;I)V

    .line 913
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isImsRegiListenerRegistered:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 917
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    goto :goto_0

    .line 914
    :catch_0
    move-exception v0

    .line 915
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "registerImsRegistrationListener failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 916
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 919
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    return-void
.end method

.method private registerRcsUserSettingObserver(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 93
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "registerRcsUserSettingObserver"

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 94
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 95
    .local v0, "uri":Landroid/net/Uri;
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRcsUserSettingObserverRegistered:Z

    if-nez v1, :cond_0

    .line 96
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsUserSettingObserver:Landroid/database/ContentObserver;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 98
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRcsUserSettingObserverRegistered:Z

    .line 101
    :cond_0
    return-void
.end method

.method private registerResetTokenIntentReceiver()V
    .locals 4

    .line 895
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$12;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$12;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.sec.internal.ims.config.workflow.token_expired_after_max_retry"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 905
    return-void
.end method

.method private startResetTokenTimer()V
    .locals 5

    .line 717
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getToken()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 718
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startResetTokenTimer: token doesn\'t exist, vail."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    return-void

    .line 721
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_1

    .line 722
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->stopResetTokenTimer()V

    .line 724
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startResetTokenTimer()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.config.workflow.token_expired_after_max_retry"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 727
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    .line 729
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    const-wide/32 v3, 0x5265c00

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 730
    return-void
.end method

.method private stopResetTokenTimer()V
    .locals 2

    .line 733
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    .line 734
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopResetTokenTimer: timer is not running."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    return-void

    .line 737
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopResetTokenTimer()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 738
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 739
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mResetTokenIntent:Landroid/app/PendingIntent;

    .line 740
    return-void
.end method

.method private unregisterAirplaneModeObserver()V
    .locals 2

    .line 581
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterAirplaneModeObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isAirplaneModeObserverRegistered:Z

    if-eqz v0, :cond_0

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mAirplaneModeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 584
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isAirplaneModeObserverRegistered:Z

    .line 586
    :cond_0
    return-void
.end method

.method private unregisterImsRegistrationListener()V
    .locals 3

    .line 922
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterImsRegistrationListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isImsRegiListenerRegistered:Z

    if-eqz v0, :cond_0

    .line 926
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 927
    .local v0, "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mImsRegistrationListener:Lcom/sec/ims/IImsRegistrationListener;

    iget v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->unregisterListener(Lcom/sec/ims/IImsRegistrationListener;I)V

    .line 928
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v2, "mImsRegistrationListener was unregistered"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 929
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isImsRegiListenerRegistered:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 933
    .end local v0    # "rm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    goto :goto_0

    .line 930
    :catch_0
    move-exception v0

    .line 931
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unregisterImsRegistrationListener failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 935
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    :goto_0
    return-void
.end method

.method private unregisterRcsUserSettingObserver()V
    .locals 2

    .line 104
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregisterRcsUserSettingObserver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRcsUserSettingObserverRegistered:Z

    if-eqz v0, :cond_0

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mRcsUserSettingObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 107
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRcsUserSettingObserverRegistered:Z

    .line 109
    :cond_0
    return-void
.end method


# virtual methods
.method public checkNetworkConnectivity()Z
    .locals 1

    .line 753
    const/4 v0, 0x0

    return v0
.end method

.method public cleanup()V
    .locals 2

    .line 744
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cleanup()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 745
    invoke-super {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->cleanup()V

    .line 746
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->unregisterAirplaneModeObserver()V

    .line 747
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->unregisterRcsUserSettingObserver()V

    .line 748
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->unregisterImsRegistrationListener()V

    .line 749
    return-void
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 236
    packed-switch p1, :pswitch_data_0

    .line 503
    const/4 v0, 0x0

    return-object v0

    .line 480
    :pswitch_0
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$10;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 440
    :pswitch_1
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$9;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 337
    :pswitch_2
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$6;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$6;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 417
    :pswitch_3
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$8;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$8;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 408
    :pswitch_4
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$7;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$7;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 256
    :pswitch_5
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$5;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$5;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 247
    :pswitch_6
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$4;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$4;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    .line 238
    :pswitch_7
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$3;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowAtt;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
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

.method public handleMessage(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 173
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_5

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x5

    if-eq v0, v3, :cond_2

    const/4 v1, 0x6

    if-eq v0, v1, :cond_1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_0

    .line 230
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 221
    :cond_0
    goto/16 :goto_0

    .line 214
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "autoconfig dualsim"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->resetStorage()V

    .line 216
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->sendEmptyMessage(I)Z

    .line 217
    goto/16 :goto_0

    .line 224
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "sms default application is changed"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->addEventLog(Ljava/lang/String;)V

    .line 225
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isMasterSwitchToggled:Z

    .line 226
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->sendEmptyMessage(I)Z

    .line 227
    goto/16 :goto_0

    .line 209
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearStorage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->clearStorage()V

    .line 211
    goto/16 :goto_0

    .line 176
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v3, "forced startAutoConfig"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->removeMessages(I)V

    .line 178
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mStartForce:Z

    .line 181
    :cond_5
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->removeMessages(I)V

    .line 182
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->sIsConfigOngoing:Z

    if-eqz v0, :cond_6

    .line 183
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "AutoConfig:Already started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    goto :goto_0

    .line 186
    :cond_6
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->sIsConfigOngoing:Z

    .line 187
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v3, "AutoConfig:START"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 189
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v0

    .line 190
    .local v0, "oldVersion":I
    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->needScheduleAutoconfig(I)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 191
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->scheduleAutoconfig(I)V

    .line 193
    :cond_7
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v3

    .line 194
    .local v3, "newVersion":I
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "oldVersion : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " newVersion : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v5, "AutoConfig:FINISH"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setCompleted(Z)V

    .line 198
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mModuleHandler:Landroid/os/Handler;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 200
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mModuleHandler:Landroid/os/Handler;

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    .line 202
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 200
    invoke-virtual {p0, v5, v0, v3, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 203
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mStartForce:Z

    .line 204
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 205
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->sIsConfigOngoing:Z

    .line 206
    nop

    .line 232
    .end local v0    # "oldVersion":I
    .end local v3    # "newVersion":I
    :goto_0
    return-void
.end method

.method protected handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 4
    .param p1, "current"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .param p2, "errorCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/InvalidHeaderException;,
            Lcom/sec/internal/ims/config/exception/UnknownStatusException;
        }
    .end annotation

    .line 510
    iput p2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCode:I

    .line 512
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleResponse: mLastErrorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCode:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->addEventLog(Ljava/lang/String;)V

    .line 516
    const/16 v0, 0x8

    const/4 v1, 0x1

    if-eqz p2, :cond_4

    const/16 v2, 0x12d

    if-eq p2, v2, :cond_3

    const/16 v2, 0x191

    if-eq p2, v2, :cond_2

    const/16 v2, 0x193

    if-eq p2, v2, :cond_2

    const/16 v2, 0x1ff

    if-eq p2, v2, :cond_0

    const/16 v2, 0x320

    if-eq p2, v2, :cond_4

    const/16 v2, 0x321

    if-eq p2, v2, :cond_4

    .line 552
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;->handleResponse(Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_0

    .line 533
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_0
    instance-of v1, p1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$FetchHttp;

    if-eqz v1, :cond_1

    .line 534
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_0

    .line 536
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_1
    const-string v1, ""

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setToken(Ljava/lang/String;)V

    .line 537
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 539
    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_0

    .line 529
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_2
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 530
    .restart local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    goto :goto_0

    .line 518
    .end local v0    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v2, "http redirects"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/SharedInfo;->getHttpResponse()Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/interfaces/IHttpAdapter$Response;->getHeader()Ljava/util/Map;

    move-result-object v0

    const-string v2, "Location"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 520
    .local v0, "newUrl":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mSharedInfo:Lcom/sec/internal/ims/config/SharedInfo;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/config/SharedInfo;->setUrl(Ljava/lang/String;)V

    .line 521
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mHttpRedirect:Z

    .line 522
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1

    .line 523
    .local v1, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    move-object v0, v1

    goto :goto_0

    .line 546
    .end local v0    # "newUrl":Ljava/lang/String;
    .end local v1    # "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Failed to reach ACS"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    .line 548
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v0

    .line 549
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    nop

    .line 555
    :goto_0
    return-object v0
.end method

.method protected handleSwVersionChange(Ljava/lang/String;)V
    .locals 3
    .param p1, "lastSwVersion"    # Ljava/lang/String;

    .line 807
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleSwVersionChange: getLastSwVersion()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", currentSwVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 810
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FOTA upgrade happened: clear previous RCS DB"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->clearStorage()V

    .line 813
    :cond_0
    return-void
.end method

.method protected initUrl()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/config/exception/NoInitialDataException;
        }
    .end annotation

    .line 817
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMcc()Ljava/lang/String;

    move-result-object v0

    .line 818
    .local v0, "mcc":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->getMnc()Ljava/lang/String;

    move-result-object v1

    .line 820
    .local v1, "mnc":Ljava/lang/String;
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 823
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    .line 824
    const-string/jumbo v4, "rcs_custom_config_server_url"

    const-string v5, ""

    invoke-static {v2, v3, v4, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 825
    .local v2, "url":Ljava/lang/String;
    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isConfigProxy(I)Z

    move-result v3

    const-string v4, "<MNC>"

    const-string v5, "<MCC>"

    if-eqz v3, :cond_0

    .line 826
    const-string v3, "http://localhost:1080/cookie/mnc<MNC>/mcc<MCC>/"

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 828
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 829
    const-string v3, "http://config.rcs.mnc<MNC>.mcc<MCC>.pub.3gppnetwork.org"

    invoke-virtual {v3, v5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 831
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "url:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    return-object v2

    .line 821
    .end local v2    # "url":Ljava/lang/String;
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/config/exception/NoInitialDataException;

    const-string v3, "MCC or MNC is not prepared"

    invoke-direct {v2, v3}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public setIsFirstImsRegistrationDone(Z)V
    .locals 0
    .param p1, "isDone"    # Z

    .line 148
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    .line 149
    return-void
.end method

.method protected setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V
    .locals 7
    .param p1, "mode"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 838
    .local p2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new operation mode :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 839
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt$13;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    .line 886
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 887
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setVersionBackup(I)V

    .line 889
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setVersion(I)V

    goto/16 :goto_2

    .line 880
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->clearStorage()V

    .line 881
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setVersion(I)V

    .line 882
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setValidity(I)V

    .line 883
    goto/16 :goto_2

    .line 841
    :cond_3
    if-eqz p2, :cond_7

    .line 842
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 843
    nop

    .line 844
    const-string/jumbo v0, "root/application/1/presence/PublishTimer"

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 843
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 845
    .local v0, "publishTimer":Ljava/lang/String;
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion()I

    move-result v2

    .line 846
    .local v2, "oldVerion":I
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/2addr v1, v3

    .line 847
    .local v1, "hasFullConfig":Z
    if-eqz v1, :cond_4

    .line 848
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Received XML has full config"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 849
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->clearStorage()V

    .line 850
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v3, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    goto :goto_0

    .line 851
    :cond_4
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getVersion(Ljava/util/Map;)I

    move-result v3

    if-ne v3, v2, :cond_6

    .line 852
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Received XML does NOT have full config with the same version"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getValidity(Ljava/util/Map;)I

    move-result v3

    .line 856
    .local v3, "newValidity":I
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Update validity"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setValidity(I)V

    .line 860
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    .line 861
    .local v4, "newToken":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 862
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getToken()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 863
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Token is changed so update it"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setToken(Ljava/lang/String;)V

    .line 867
    .end local v3    # "newValidity":I
    .end local v4    # "newToken":Ljava/lang/String;
    :cond_5
    goto :goto_0

    .line 868
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Received non-full XML and version is different: Ignore"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    .end local v0    # "publishTimer":Ljava/lang/String;
    .end local v1    # "hasFullConfig":Z
    .end local v2    # "oldVerion":I
    :goto_0
    goto :goto_1

    .line 871
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "null data. remain previous mode & data"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    :goto_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getValidity()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fe999999999999aL    # 0.8

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setNextAutoconfigTimeFromValidity(I)V

    .line 875
    nop

    .line 892
    :goto_2
    return-void
.end method

.method work()V
    .locals 10

    .line 608
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isBinarySMSForcedEvent()Z

    move-result v0

    const/16 v1, 0x12

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 611
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setNextAutoconfigTimeFromValidity(I)V

    .line 612
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->cancelValidityTimer()V

    goto :goto_0

    .line 615
    :cond_0
    iget-wide v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->expirationTime:J

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v0, v3

    .line 616
    .local v0, "throttleTime":I
    if-lez v0, :cond_1

    .line 617
    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v2, "30 sec has not passed after previous Autoconfig"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    return-void

    .line 620
    :cond_1
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    if-eqz v3, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isNetworkAvailable()Z

    move-result v3

    if-nez v3, :cond_2

    .line 621
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v3, "No network connection, try when connected"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mModuleHandler:Landroid/os/Handler;

    iget v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    .line 623
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 622
    invoke-virtual {p0, v1, v3}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 624
    return-void

    .line 627
    .end local v0    # "throttleTime":I
    :cond_2
    :goto_0
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isMasterSwitchToggled:Z

    .line 629
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->stopResetTokenTimer()V

    .line 631
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    if-eqz v0, :cond_3

    .line 632
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    goto :goto_1

    .line 634
    :cond_3
    iput v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    .line 637
    :goto_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    .line 639
    .local v3, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    iget-boolean v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFirstImsRegistrationDone:Z

    const/16 v5, 0x8

    if-nez v4, :cond_4

    .line 640
    sget-object v4, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v6, "The first IMS registration didn\'t happen yet: skip autoconfig"

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "IMS is not yet registered, skip autoconfig"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->addEventLog(Ljava/lang/String;)V

    .line 642
    const v4, 0x13020100

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",NOFR"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 643
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    .line 644
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isACSsuccessful:Z

    goto :goto_2

    .line 647
    :cond_4
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    const-wide/16 v8, 0x7530

    add-long/2addr v6, v8

    iput-wide v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->expirationTime:J

    .line 649
    :goto_2
    const/16 v4, 0x14

    .line 651
    .local v4, "count":I
    :goto_3
    if-eqz v3, :cond_6

    if-lez v4, :cond_6

    .line 653
    :try_start_0
    invoke-interface {v3}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v6
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/sec/internal/ims/config/exception/UnknownStatusException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v6

    .line 668
    :goto_4
    goto/16 :goto_6

    .line 663
    :catch_0
    move-exception v6

    .line 664
    .local v6, "e":Ljava/lang/Exception;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "unknown exception occur:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_5

    const-string v9, ""

    goto :goto_5

    .line 665
    :cond_5
    invoke-virtual {v6}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    :goto_5
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 664
    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    invoke-virtual {v6}, Ljava/lang/Exception;->printStackTrace()V

    .line 667
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    goto :goto_6

    .line 659
    .end local v6    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v6

    .line 660
    .local v6, "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "UnknownStatusException occur:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/UnknownStatusException;->printStackTrace()V

    .line 662
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    .end local v6    # "e":Lcom/sec/internal/ims/config/exception/UnknownStatusException;
    goto :goto_4

    .line 654
    :catch_2
    move-exception v6

    .line 655
    .local v6, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    sget-object v7, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "NoInitialDataException occur:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 656
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    .line 657
    invoke-virtual {v6}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .line 658
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v3

    .end local v6    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto :goto_4

    .line 669
    :goto_6
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_3

    .line 672
    :cond_6
    iget-boolean v5, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isACSsuccessful:Z

    if-eqz v5, :cond_7

    .line 673
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Autoconfig is done"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isACSsuccessful:Z

    goto/16 :goto_8

    .line 676
    :cond_7
    sget-object v5, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Autoconfig failed: isFailedToConnect="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v8, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->addEventLog(Ljava/lang/String;)V

    .line 678
    const v5, 0x13020102

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",FAIL,CON:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 680
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->getTrialInterval()I

    move-result v5

    .line 681
    .local v5, "interval":I
    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCode:I

    const/16 v7, 0x191

    if-eq v6, v7, :cond_a

    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mLastErrorCode:I

    const/16 v7, 0x193

    if-ne v6, v7, :cond_8

    goto :goto_7

    .line 686
    :cond_8
    if-gez v5, :cond_9

    .line 689
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->cancelValidityTimer()V

    .line 692
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->startResetTokenTimer()V

    .line 693
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mModuleHandler:Landroid/os/Handler;

    iget v6, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mPhoneId:I

    .line 694
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 693
    invoke-virtual {p0, v1, v6}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_8

    .line 697
    :cond_9
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->setValidityTimer(I)V

    .line 698
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->mTrialCount:I

    goto :goto_8

    .line 684
    :cond_a
    :goto_7
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isRetry:Z

    .line 685
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->cancelValidityTimer()V

    .line 701
    .end local v5    # "interval":I
    :goto_8
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowAtt;->isFailedToConnect:Z

    .line 702
    return-void
.end method
