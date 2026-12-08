.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorMdec.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnMdec"


# instance fields
.field private mPermanentErrorCount:I

.field private mUpsmEnabled:Z

.field private final mUpsmEventReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 2
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 46
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 41
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    .line 42
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    .line 256
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEventReceiver:Landroid/content/BroadcastReceiver;

    .line 47
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->setUpsmEventReceiver()V

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/emergencymode/SemEmergencyManager;

    move-result-object v0

    .line 49
    .local v0, "emergencyManager":Lcom/samsung/android/emergencymode/SemEmergencyManager;
    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    .line 50
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;

    .line 39
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->onUltraPowerSavingModeChanged()V

    return-void
.end method

.method private onMdecRegistrationError()V
    .locals 4

    .line 304
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    .line 305
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    .line 306
    .local v0, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->startSAService(Z)V

    .line 307
    return-void
.end method

.method private onUltraPowerSavingModeChanged()V
    .locals 8

    .line 276
    const-string v0, "RegiGvnMdec"

    const-string/jumbo v1, "onUltraPowerSavingModeChanged."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/emergencymode/SemEmergencyManager;

    move-result-object v1

    .line 279
    .local v1, "emergencyManager":Lcom/samsung/android/emergencymode/SemEmergencyManager;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Emergency is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPSM is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/samsung/android/emergencymode/SemEmergencyManager;->isEmergencyMode(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 283
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->checkUltraPowerSavingMode(Lcom/samsung/android/emergencymode/SemEmergencyManager;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 284
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    if-eqz v2, :cond_0

    .line 285
    const-string v2, "EM is already enabled, so skip."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 287
    :cond_0
    const-string v2, "EM is enabled"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    .line 289
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x2

    new-array v4, v4, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v5, v4, v3

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v3, v4, v0

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 290
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "UPSM ON. CMC deregister"

    invoke-interface/range {v2 .. v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    goto :goto_0

    .line 293
    :cond_1
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    if-eqz v2, :cond_3

    .line 294
    const-string v2, "EM is disabled"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    .line 296
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->isThrottled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 297
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->releaseThrottle(I)V

    .line 299
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(I)V

    .line 301
    :cond_3
    :goto_0
    return-void
.end method

.method private setUpsmEventReceiver()V
    .locals 3

    .line 246
    const-string v0, "RegiGvnMdec"

    const-string/jumbo v1, "setUpsmEventReceiver. "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 249
    .local v0, "upsmIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.intent.action.EMERGENCY_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 250
    sget-object v1, Lcom/sec/ims/extensions/SemEmergencyConstantsExt;->EMERGENCY_CHECK_ABNORMAL_STATE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 251
    const-string v1, "com.samsung.intent.action.EMERGENCY_START_SERVICE_BY_ORDER"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 253
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEventReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 254
    return-void
.end method


# virtual methods
.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 129
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 132
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-eqz p2, :cond_6

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    if-nez v1, :cond_0

    goto :goto_2

    .line 136
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 138
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 139
    .local v3, "pcscf":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 140
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    .end local v3    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 145
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v3, "RegiGvnMdec"

    if-eqz v2, :cond_5

    .line 146
    const-string v2, "ipv4"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 149
    .local v4, "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 150
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 154
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ValidPcscfIp: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    return-object v0

    .line 133
    :cond_6
    :goto_2
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 7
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

    .line 100
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 101
    .local v0, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 102
    .local v1, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v2

    .line 103
    .local v2, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isMdecEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 104
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    .line 106
    .local v6, "service":Ljava/lang/String;
    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 104
    .end local v6    # "service":Ljava/lang/String;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 109
    :cond_0
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 110
    invoke-interface {v1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 112
    :cond_1
    return-object v1
.end method

.method public isReadyToRegister(I)Z
    .locals 9
    .param p1, "rat"    # I

    .line 160
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    .line 161
    .local v0, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getCurrentLineSlotIndex()I

    move-result v1

    .line 162
    .local v1, "lineSlotIdx":I
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->getProfileUpdatedResult()Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;->FAILED:Lcom/sec/internal/ims/mdec/MdecAccountManager$ProfileUpdateResult;

    const-string v4, "RegiGvnMdec"

    const/4 v5, 0x0

    if-ne v2, v3, :cond_0

    .line 164
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string v3, "isReadyToRegister: profile update failed"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 165
    return v5

    .line 167
    :cond_0
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEnabled:Z

    if-eqz v2, :cond_1

    .line 168
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string v3, "isReadyToRegister: UPMS ON"

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 169
    return v5

    .line 171
    :cond_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isSecondaryDevice()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 172
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-eq v2, v3, :cond_8

    .line 173
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isReadyToRegister: mdec non dds - line slot:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 175
    return v5

    .line 178
    :cond_2
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->isWifiOnly()Z

    move-result v2

    const/16 v3, 0x12

    if-eqz v2, :cond_3

    if-eq p1, v3, :cond_3

    .line 179
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isReadyToRegister: mdec WiFi preferred rat:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",lineslot:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 182
    return v5

    .line 184
    :cond_3
    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->hasSecondaryDevice()Z

    move-result v2

    if-nez v2, :cond_4

    .line 185
    return v5

    .line 187
    :cond_4
    if-ne p1, v3, :cond_7

    .line 188
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    if-eq v2, v1, :cond_5

    .line 189
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isReadyToRegister: wifi : non line slot: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 191
    return v5

    .line 193
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v2

    .line 194
    .local v2, "tm":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    invoke-interface {v2, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimState(I)I

    move-result v3

    .line 195
    .local v3, "simState":I
    const/4 v6, 0x1

    if-ne v3, v6, :cond_6

    .line 196
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isReadyToRegister: wifi : SIM ABSENT at slot: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 198
    return v5

    .line 200
    .end local v2    # "tm":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .end local v3    # "simState":I
    :cond_6
    goto :goto_0

    .line 201
    :cond_7
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    if-ne v2, v1, :cond_9

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 202
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    if-eq v2, v3, :cond_8

    goto :goto_1

    .line 209
    :cond_8
    :goto_0
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->isReadyToRegister(I)Z

    move-result v2

    return v2

    .line 203
    :cond_9
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isReadyToRegister: mdec non dds or line slot"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 205
    return v5
.end method

.method public onDeregistrationDone(Z)V
    .locals 1
    .param p1, "requested"    # Z

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getMdecType()I

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 120
    :cond_0
    return-void
.end method

.method public onRegEventContactUriNotification(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 214
    .local p1, "uris":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 215
    .local v0, "hostlist":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v1

    .line 216
    .local v1, "pcscfIp":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "RegiGvnMdec"

    if-eqz v2, :cond_0

    .line 217
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string v4, "current pcscfIp is empty"

    invoke-static {v3, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 218
    return-void

    .line 221
    :cond_0
    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    move v2, v5

    .line 222
    .local v2, "localIpType":I
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "localIpType : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 224
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 225
    .local v7, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v8

    .line 226
    .local v8, "isIPv6":Z
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ip address : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", isIPv6 : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v9, v10}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 227
    if-ne v2, v4, :cond_2

    if-nez v8, :cond_3

    :cond_2
    if-ne v2, v5, :cond_4

    if-nez v8, :cond_4

    .line 229
    :cond_3
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getHost()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    .end local v7    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "isIPv6":Z
    :cond_4
    goto :goto_1

    .line 233
    :cond_5
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onRegEventContactUriNotification "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 235
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getMdecAccountManager()Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v3

    .line 236
    .local v3, "mdecMgr":Lcom/sec/internal/ims/mdec/MdecAccountManager;
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->setRegiEventNotifyHostInfo(Ljava/util/List;)V

    .line 238
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    .line 239
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 240
    .local v4, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v4, :cond_6

    .line 241
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->startP2pDiscovery(Ljava/util/List;)V

    .line 243
    :cond_6
    return-void
.end method

.method public onRegistrationDone()V
    .locals 1

    .line 124
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    .line 125
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 4
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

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

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mCurPcscfIpIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mNumOfPcscfIp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mNumOfPcscfIp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mFailureCounter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mFailureCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mIsPermanentStopped "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnMdec"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onRegistrationError : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", fail count : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mFailureCounter:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 61
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    const-string v0, "onRegistrationError: Permanently prohibited."

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    .line 65
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->getGcfPref()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 67
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->resetPcscfList()V

    .line 69
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->onMdecRegistrationError()V

    .line 70
    return-void

    .line 72
    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mPermanentErrorCount:I

    .line 74
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V

    .line 75
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 4
    .param p1, "releaseCase"    # I

    .line 80
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RegiGvnMdec["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "releaseThrottle: flight mode on"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x17

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 83
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "flight mode enabled"

    invoke-interface {v1, v2, v0, v0, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 84
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    goto :goto_1

    .line 85
    :cond_0
    const/4 v1, 0x7

    if-eq p1, v1, :cond_2

    const/16 v1, 0x8

    if-ne p1, v1, :cond_1

    goto :goto_0

    .line 88
    :cond_1
    const/4 v1, 0x4

    if-ne p1, v1, :cond_3

    .line 89
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    .line 90
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mCurImpu:I

    goto :goto_1

    .line 87
    :cond_2
    :goto_0
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    .line 93
    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mIsPermanentStopped:Z

    if-nez v0, :cond_4

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "releaseThrottle: case by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnMdec"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :cond_4
    return-void
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 267
    const-string v0, "RegiGvnMdec"

    const-string v1, "Un-register Intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorMdec;->mUpsmEventReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    goto :goto_0

    .line 270
    :catch_0
    move-exception v1

    .line 271
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method
