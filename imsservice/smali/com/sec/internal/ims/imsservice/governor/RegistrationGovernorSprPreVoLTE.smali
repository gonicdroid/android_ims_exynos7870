.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorSprPreVoLTE.java"


# static fields
.field private static final ACTION_LOCATION_TIMEOUT:Ljava/lang/String; = "com.sec.sprint.wfc.LOCATION_TIMEOUT"

.field private static final DELAY_FOR_CDMA_HANDOVER:I = 0x3

.field protected static final INTENT_ACTION_SETUPWIZARD_COMPLETE:Ljava/lang/String; = "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

.field private static final INTENT_RCS_REGISTRATION:Ljava/lang/String; = "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

.field private static final INTENT_VOWIFI_HARDRESET:Ljava/lang/String; = "com.sec.sprint.wfc.HRADRESET_SUCCESS"

.field private static final LOCATION_CACHE_EXPIRY_TIMEOUT:I = 0x1b7740

.field private static final LOCATION_REQUEST_TIMEOUT:I = 0xafc8

.field private static final LOG_TAG:Ljava/lang/String; = "RegiGvnSprPreVoLTE"


# instance fields
.field private mCountryCode:Ljava/lang/String;

.field private mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

.field protected mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

.field private mIsPsOnly:Z

.field private mIsRoaming:Z

.field private mLocationCacheTimeout:Landroid/os/Message;

.field private mLocationTimeout:Landroid/os/Message;

.field private mRegFailCounter:I


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 3
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 90
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegFailCounter:I

    .line 77
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    .line 78
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    .line 82
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    .line 83
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    .line 127
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    .line 92
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isPsOnlyReg(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->isVoiceRoaming(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    .line 94
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 95
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.sprint.wfc.HRADRESET_SUCCESS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 96
    const-string v1, "com.sec.android.app.secsetupwizard.SETUPWIZARD_COMPLETE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 97
    const-string v1, "com.samsung.android.messaging.action.REQUEST_RCS_REGISTRATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 99
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getGeolocationController()Lcom/sec/internal/ims/imsservice/GeolocationController;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    .line 100
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->initSprUserSetting()V

    .line 101
    return-void
.end method

.method private initSprUserSetting()V
    .locals 5

    .line 115
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 116
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 115
    const-string v3, "omadm/./3GPP_IMS/VOLTE_USER_SETTING"

    invoke-static {v0, v3, v2}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 117
    .local v0, "volteUserSetting":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->getVoiceTechType()I

    move-result v2

    .line 118
    .local v2, "voiceTechType":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initSprUserSetting: volteUserSetting = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", voiceTechType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnSprPreVoLTE"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    if-ne v0, v1, :cond_0

    .line 121
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    goto :goto_0

    .line 122
    :cond_0
    if-eq v0, v2, :cond_1

    .line 123
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v0, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 125
    :cond_1
    :goto_0
    return-void
.end method

.method private startLocationCacheExpiryTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 740
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startLocationCacheExpiryTimer: millis = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 743
    const-string/jumbo v0, "startLocationCacheExpiryTimer: already running"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    return-void

    .line 746
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x323

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    .line 748
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 750
    return-void
.end method

.method private startLocationTimeoutTimer(J)V
    .locals 3
    .param p1, "millis"    # J

    .line 660
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startLocationTimeoutTimer: millis = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 662
    const-string/jumbo v0, "startLocationTimeoutTimer: timer already running"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    return-void

    .line 666
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x320

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    .line 668
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 670
    return-void
.end method

.method private stopLocationCacheExpiryTimer()V
    .locals 2

    .line 753
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string/jumbo v1, "stopLocationCacheExpiryTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    if-eqz v1, :cond_0

    .line 756
    const-string/jumbo v1, "stopLocationCacheExpiryTimer: cleaning up"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 757
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 758
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationCacheTimeout:Landroid/os/Message;

    .line 760
    :cond_0
    return-void
.end method

.method private stopLocationTimeoutTimer()V
    .locals 2

    .line 673
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    if-eqz v0, :cond_0

    .line 674
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string/jumbo v1, "stopLocationTimeoutTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPreAlarmMgr:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 676
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mLocationTimeout:Landroid/os/Message;

    .line 678
    :cond_0
    return-void
.end method

.method private stopTimers()V
    .locals 0

    .line 763
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationTimeoutTimer()V

    .line 764
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationCacheExpiryTimer()V

    .line 765
    return-void
.end method


# virtual methods
.method protected applyVoPsPolicy(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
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

    .line 590
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 591
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0

    .line 600
    :cond_0
    const-string v0, "mmtel"

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 601
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v1, Lcom/sec/internal/ims/util/VoPsIndication;->NOT_SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-ne v0, v1, :cond_1

    .line 602
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "VoPS:OFF => IGNORED!!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    :cond_1
    return-object p1
.end method

.method public checkProfileUpdateFromDM(Z)V
    .locals 14
    .param p1, "force"    # Z
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "MissingPermission"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    const-string v1, "RegiGvnSprPreVoLTE"

    if-eqz v0, :cond_0

    .line 322
    const-string v0, "Skip RCS profile"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    return-void

    .line 328
    :cond_0
    const-string v0, "omadm/./3GPP_IMS/P-CSCF_Address"

    const-string v2, "omadm/./3GPP_IMS/Public_user_identity_List/Public_user_identity_List_1/Public_user_identity"

    const-string v3, "omadm/./3GPP_IMS/Private_user_identity"

    const-string v4, "omadm/./3GPP_IMS/Home_network_domain_name"

    filled-new-array {v4, v3, v2, v0}, [Ljava/lang/String;

    move-result-object v7

    .line 335
    .local v7, "sprDmConfig":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    const-string/jumbo v6, "phone"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Landroid/telephony/TelephonyManager;

    .line 337
    .local v11, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v11}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v12

    .line 338
    .local v12, "line":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Line: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 341
    const-string v6, "content://com.samsung.rcs.dmconfigurationprovider/"

    invoke-static {v6}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 340
    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 342
    .local v5, "cur":Landroid/database/Cursor;
    if-eqz v5, :cond_6

    .line 343
    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 344
    const/4 v6, 0x0

    .line 345
    .local v6, "key":Ljava/lang/String;
    const/4 v8, 0x0

    .line 346
    .local v8, "value":Ljava/lang/String;
    const/4 v9, 0x0

    .line 348
    .local v9, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    const/4 v10, 0x0

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object v6, v10

    .line 349
    const/4 v10, 0x1

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object v8, v10

    .line 350
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ": "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 353
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v10, v8}, Lcom/sec/ims/settings/ImsProfile;->setDomain(Ljava/lang/String;)V

    .line 354
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "domain: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getDomain()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 355
    :cond_2
    invoke-virtual {v3, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v13, "<mdn>"

    if-eqz v10, :cond_3

    if-eqz v12, :cond_3

    .line 358
    :try_start_1
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v8, v13, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Lcom/sec/ims/settings/ImsProfile;->setImpi(Ljava/lang/String;)V

    .line 359
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "impi: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getImpi()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 360
    :cond_3
    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    if-eqz v12, :cond_4

    .line 362
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v8, v13, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Lcom/sec/ims/settings/ImsProfile;->setImpuList(Ljava/lang/String;)V

    .line 363
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "impu: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getImpuList()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 364
    :cond_4
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 365
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v10

    .line 366
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    invoke-virtual {v10, v9}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 368
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v10

    const/4 v13, 0x5

    invoke-virtual {v10, v13}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 369
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "pcscf: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/settings/ImsProfile;->getPcscfList()Ljava/util/List;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    :cond_5
    :goto_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v10, :cond_1

    goto :goto_2

    .line 340
    .end local v6    # "key":Ljava/lang/String;
    .end local v8    # "value":Ljava/lang/String;
    .end local v9    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    .end local v5    # "cur":Landroid/database/Cursor;
    .end local v7    # "sprDmConfig":[Ljava/lang/String;
    .end local v11    # "tm":Landroid/telephony/TelephonyManager;
    .end local v12    # "line":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;
    .end local p1    # "force":Z
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 374
    .restart local v5    # "cur":Landroid/database/Cursor;
    .restart local v7    # "sprDmConfig":[Ljava/lang/String;
    .restart local v11    # "tm":Landroid/telephony/TelephonyManager;
    .restart local v12    # "line":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;
    .restart local p1    # "force":Z
    :catchall_1
    move-exception v1

    :try_start_3
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1

    :cond_6
    :goto_2
    if-eqz v5, :cond_7

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 375
    .end local v5    # "cur":Landroid/database/Cursor;
    :cond_7
    return-void
.end method

.method public checkValidPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)Ljava/util/List;
    .locals 7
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

    .line 267
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 268
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 269
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v2, 0x0

    .line 271
    .local v2, "hasipv4address":Z
    if-eqz p2, :cond_b

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 275
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PcscfIp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RegiGvnSprPreVoLTE"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 279
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 280
    .local v5, "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 281
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 286
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 287
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 288
    const/4 v2, 0x1

    .line 289
    goto :goto_2

    .line 291
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 293
    :cond_5
    :goto_2
    if-eqz v2, :cond_9

    .line 294
    const-string v3, "ipv4"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 296
    const-string v3, "Don\'t use ipv6 addr for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 300
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 301
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 302
    .restart local v5    # "pcscf":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 303
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    .end local v5    # "pcscf":Ljava/lang/String;
    :cond_7
    goto :goto_3

    :cond_8
    goto :goto_4

    .line 308
    :cond_9
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 309
    const-string v3, "Ipv4 pcscf addr isn\'t exist for RCS"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 314
    :cond_a
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ValidPcscfIp: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    return-object v0

    .line 272
    :cond_b
    :goto_5
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 6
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

    .line 164
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->filterService(Ljava/util/Set;I)Ljava/util/Set;

    move-result-object v0

    .line 189
    .local v0, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "sms_over_ip_network_indication"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Lcom/sec/ims/settings/NvConfiguration;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 191
    .local v1, "feature":Ljava/lang/String;
    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 192
    const-string/jumbo v2, "smsip"

    const-string v3, "DM disabled"

    invoke-virtual {p0, v0, v2, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 195
    :cond_0
    const/16 v2, 0x12

    const-string v3, "RegiGvnSprPreVoLTE"

    const-string v4, "mmtel"

    if-eq p2, v2, :cond_5

    .line 196
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getCallState()I

    move-result v2

    if-eqz v2, :cond_1

    .line 197
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_2

    .line 199
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 200
    const-string v2, "Wi-Fi calling disabled"

    invoke-virtual {p0, v0, v4, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    .line 204
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->getVoiceTechType()I

    move-result v2

    if-eqz v2, :cond_2

    .line 205
    const-string v2, "LTE Calling disabled"

    invoke-virtual {p0, v0, v4, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 207
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 211
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v2

    if-nez v2, :cond_4

    .line 212
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    if-eqz v2, :cond_3

    .line 213
    const-string v2, "Remove [ALL] by roaming mode active"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->PS_ONLY_OR_CS_ROAMING:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 215
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    return-object v2

    .line 216
    :cond_3
    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    if-eqz v2, :cond_4

    .line 217
    const-string v2, "Remove [mmtel] by ps-voice-only mode active"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const-string/jumbo v2, "ps-voice-only mode active"

    invoke-virtual {p0, v0, v4, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 220
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_EPS_ONLY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 224
    :cond_4
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isMobileDataOn(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 225
    const-string v2, "Mobile off!"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 227
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    return-object v2

    .line 231
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v2

    const/16 v5, 0xb

    if-ne v2, v5, :cond_7

    .line 232
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v2, v5}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v2

    if-nez v2, :cond_6

    .line 233
    const-string v2, "Remove [ALL] by Wi-Fi Calling Settings"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 235
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    return-object v2

    .line 247
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 248
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 247
    invoke-static {v2, v4, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_7

    .line 248
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 250
    const-string v2, "filterService: add [mmtel] by Wi-Fi Calling ON"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 256
    :cond_7
    return-object v0
.end method

.method public isDeregisterOnLocationUpdate()Z
    .locals 5

    .line 688
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "isDeregisterOnLocationUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x12

    if-eq v1, v3, :cond_0

    .line 691
    const-string v1, "isDeregisterOnLocationUpdate: non-wifi rat, return"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    return v2

    .line 695
    :cond_0
    const-string v1, ""

    .line 696
    .local v1, "countryCode":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    if-eqz v3, :cond_1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 697
    const-string v3, "isDeregisterOnLocationUpdate: country code loaded, stop timers"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopTimers()V

    .line 699
    const-wide/32 v3, 0x1b7740

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationCacheExpiryTimer(J)V

    .line 700
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v3

    iget-object v1, v3, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    .line 703
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isDeregisterOnLocationUpdate: mCountryCode = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", countryCode = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 707
    return v3

    .line 708
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 709
    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mCountryCode:Ljava/lang/String;

    .line 710
    return v3

    .line 712
    :cond_3
    return v2
.end method

.method public isLocationInfoLoaded(I)Z
    .locals 5
    .param p1, "rat"    # I

    .line 610
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isLocationInfoLoaded: rat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 617
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 618
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isCountryCodeLoaded(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 619
    const-string v0, "isLocationInfoLoaded: country code loaded"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationTimeoutTimer()V

    .line 621
    return v2

    .line 622
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isLocationServiceEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 623
    const-string v0, "isLocationInfoLoaded: request location info"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 625
    const-wide/32 v0, 0xafc8

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationTimeoutTimer(J)V

    goto :goto_0

    .line 627
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->notifyLocationTimeout()V

    .line 630
    :cond_3
    :goto_0
    return v3

    .line 614
    :cond_4
    :goto_1
    return v2
.end method

.method public isReadyToRegister(I)Z
    .locals 7
    .param p1, "rat"    # I

    .line 463
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 464
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 465
    return v1

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v3, 0x0

    const-string v4, "RegiGvnSprPreVoLTE"

    if-eq v0, v2, :cond_8

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 473
    :cond_1
    const/16 v0, 0x12

    if-eq p1, v0, :cond_2

    .line 474
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->allowRoaming()Z

    move-result v0

    if-nez v0, :cond_2

    .line 475
    const-string v0, "isReadyToRegister: IMS roaming is not allowed."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 477
    return v3

    .line 481
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPdnType()I

    move-result v0

    const/16 v2, 0xf

    if-eq v0, v2, :cond_5

    .line 482
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_5

    .line 484
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 485
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 487
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 488
    const-string v1, "isReadyToRegister: TelephonyCallStatus is not idle (CS call)"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    return v3

    .line 491
    .end local v0    # "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    :cond_3
    goto :goto_0

    .line 492
    :cond_4
    const-string v0, "isReadyToRegister: TelephonyCallStatus is not idle"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    return v3

    .line 502
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 503
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 504
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const-string/jumbo v5, "version"

    invoke-static {v5, v2}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, -0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 503
    invoke-static {v0, v2, v6}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 505
    .local v0, "configversion":I
    if-gtz v0, :cond_6

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 506
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    .line 505
    invoke-static {v2, v5, v6}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v2

    if-ne v2, v5, :cond_6

    .line 507
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "isReadyToRegister: User don\'t try RCS service yet"

    invoke-static {v4, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 508
    return v3

    .line 511
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 512
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 511
    const-string v6, "defaultmsgappinuse"

    invoke-static {v2, v6, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_7

    .line 513
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "isReadyToRegister: Default MSG app isn\'t used for RCS"

    invoke-static {v4, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 514
    return v3

    .line 517
    .end local v0    # "configversion":I
    :cond_7
    return v1

    .line 469
    :cond_8
    :goto_1
    const-string v0, "isReadyToRegister: REGISTERING or during update registration."

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    return v3
.end method

.method public notifyLocationTimeout()V
    .locals 3

    .line 635
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "notifyLocationTimeout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getIsReadyLocationService()Z

    move-result v1

    if-nez v1, :cond_0

    .line 638
    const-string v1, "notifyLocationTimeout: location service not ready,do not notify"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 640
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationTimeoutTimer()V

    .line 641
    const-wide/32 v0, 0xafc8

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationTimeoutTimer(J)V

    .line 642
    return-void

    .line 645
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 646
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/16 v2, 0x12

    if-ne v1, v2, :cond_1

    .line 647
    const-string v1, "notifyLocationTimeout: location timed out in registered state, de-register"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopTimers()V

    .line 650
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 651
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x322

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendEmptyMessage(I)Z

    .line 654
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 655
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.sprint.wfc.LOCATION_TIMEOUT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 656
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 657
    return-void
.end method

.method public onConfigUpdated()V
    .locals 7

    .line 793
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 794
    .local v0, "phoneId":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    .line 795
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 794
    const-string v3, "omadm/./3GPP_IMS/VWF_ENABLED"

    invoke-static {v2, v3, v1, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->readBool(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;I)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 796
    .local v1, "isVowifiEnabled":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    .line 797
    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 796
    const-string v5, "omadm/./3GPP_IMS/VOLTE_USER_SETTING"

    invoke-static {v2, v5, v4, v0}, Lcom/sec/internal/ims/config/DmConfigHelper;->readInt(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 798
    .local v2, "volteUserSetting":I
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->getVoiceTechType(I)I

    move-result v4

    .line 799
    .local v4, "voice_type":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onConfigUpdated: isVowififEnabled = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", volteUserSetting = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", voice_type = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "RegiGvnSprPreVoLTE"

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    if-nez v1, :cond_1

    const/4 v5, 0x1

    if-eq v4, v5, :cond_1

    .line 803
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    invoke-static {v3, v5, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    goto :goto_1

    .line 804
    :cond_1
    if-eq v2, v3, :cond_2

    if-eq v2, v4, :cond_2

    .line 805
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v0}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 807
    :cond_2
    :goto_1
    return-void
.end method

.method public onDeregistrationDone(Z)V
    .locals 0
    .param p1, "requested"    # Z

    .line 542
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onDeregistrationDone(Z)V

    .line 544
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationCacheExpiryTimer()V

    .line 545
    return-void
.end method

.method public onLocationCacheExpiry()V
    .locals 7

    .line 717
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "onLocationCacheExpiry"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->stopLocationCacheExpiryTimer()V

    .line 720
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 721
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    const/16 v2, 0x12

    if-ne v1, v2, :cond_3

    .line 722
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getNetworkType()I

    move-result v1

    const/16 v2, 0xd

    const-wide/32 v3, 0x1b7740

    const-string v5, "onLocationCacheExpiry: start loc cache timer"

    if-ne v1, v2, :cond_0

    .line 723
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationCacheExpiryTimer(J)V

    goto :goto_0

    .line 725
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->isLocationServiceEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 726
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 727
    const-string v1, "onLocationCacheExpiry: start loc timeout timer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    const-wide/32 v0, 0xafc8

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationTimeoutTimer(J)V

    goto :goto_0

    .line 730
    :cond_1
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationCacheExpiryTimer(J)V

    goto :goto_0

    .line 734
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->notifyLocationTimeout()V

    .line 737
    :cond_3
    :goto_0
    return-void
.end method

.method public onPdnRequestFailed(Ljava/lang/String;)V
    .locals 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 105
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onPdnRequestFailed(Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 107
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 108
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    .line 109
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string/jumbo v1, "send ImsNotAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 112
    :cond_0
    return-void
.end method

.method public onRegistrationDone()V
    .locals 2

    .line 522
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationDone()V

    .line 532
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getSupportedGeolocationPhase()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 533
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_0

    .line 534
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/GeolocationController;->getGeolocation()Lcom/sec/internal/ims/gls/LocationInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/gls/LocationInfo;->mCountry:Ljava/lang/String;

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mCountryCode:Ljava/lang/String;

    .line 535
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "onRegistrationDone: start location cache expiry timer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    const-wide/32 v0, 0x1b7740

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startLocationCacheExpiryTimer(J)V

    .line 538
    :cond_0
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 6
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onRegistrationError: state "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " error "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " retryAfter "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationError:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fail count : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegFailCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 426
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 427
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mFailureCounter:I

    .line 428
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mCurPcscfIpIdx:I

    .line 430
    if-nez p2, :cond_0

    .line 431
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getTimerF()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRetryAfter:I

    goto :goto_0

    .line 433
    :cond_0
    iput p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRetryAfter:I

    .line 436
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRetryAfter:I

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegiAt:J

    .line 437
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRetryAfter:I

    int-to-long v0, v0

    mul-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->startRetryTimer(J)V

    goto :goto_1

    .line 438
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SERVER_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 444
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 445
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->ERROR_5XX:Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SipErrorBase$SipErrorType;->equals(Lcom/sec/ims/util/SipError;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 451
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegFailCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegFailCounter:I

    .line 453
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegFailCounter:I

    const/4 v1, 0x2

    if-gt v0, v1, :cond_4

    .line 454
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 457
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V

    .line 459
    :cond_4
    :goto_1
    return-void
.end method

.method public onServiceStateDataChanged(ZZ)V
    .locals 2
    .param p1, "isPsOnly"    # Z
    .param p2, "isRoaming"    # Z

    .line 776
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onServiceStateDataChanged: Rat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", newIsPsOnly = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newIsRoaming = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", oldIsPsOnly = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", oldIsRoaming = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    if-ne v0, p1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    if-eq v0, p2, :cond_1

    .line 780
    :cond_0
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsPsOnly:Z

    .line 781
    iput-boolean p2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsRoaming:Z

    .line 783
    :cond_1
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 9
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 379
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

    const-string v1, "RegiGvnSprPreVoLTE"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v0

    .line 387
    .local v0, "code":I
    const/16 v1, 0x1f8

    if-ne v0, v1, :cond_0

    .line 388
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendReRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 389
    return-object p2

    .line 392
    :cond_0
    const-string v1, "mmtel"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x2b

    if-eqz v1, :cond_4

    .line 395
    const/16 v1, 0x1e6

    if-eq v0, v1, :cond_3

    const/16 v1, 0x1e7

    if-eq v0, v1, :cond_3

    const/16 v1, 0x198

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 399
    :cond_1
    const/16 v1, 0x190

    if-lt v0, v1, :cond_2

    const/16 v1, 0x2bb

    if-gt v0, v1, :cond_2

    .line 400
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 401
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v7, 0xbb8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " error"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 405
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 406
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 407
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v7, 0xbb8

    const-string v8, "invite timeout"

    invoke-interface/range {v3 .. v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    goto :goto_1

    .line 396
    :cond_3
    :goto_0
    return-object p2

    .line 410
    :cond_4
    const-string v1, "im"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ft"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 411
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v1, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 412
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 413
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v3, 0x1

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIsValid:Z

    const-string v5, "SIP ERROR[IM] : FORBIDDEN. DeRegister.."

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 416
    :cond_6
    :goto_1
    return-object p2
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 10
    .param p1, "callState"    # I

    .line 549
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 550
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModuleManager()Lcom/sec/internal/ims/imsservice/ServiceModuleManager;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ServiceModuleManager;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 551
    .local v0, "vsm":Lcom/sec/internal/ims/volte2/VolteServiceModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getImsRegistration()Lcom/sec/ims/ImsRegistration;

    move-result-object v1

    .line 552
    .local v1, "reg":Lcom/sec/ims/ImsRegistration;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onTelephonyCallStatusChanged: callState = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RegiGvnSprPreVoLTE"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTelephonyCallStatusChanged(I)V

    .line 557
    const/16 v2, 0x12

    if-nez p1, :cond_0

    .line 567
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    if-eq v4, v2, :cond_0

    if-eqz v1, :cond_0

    .line 568
    const-string v4, "mmtel"

    invoke-virtual {v1, v4}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 569
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x0

    invoke-interface {v4, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->addPendingUpdateRegistration(Lcom/sec/internal/ims/imsservice/RegisterTask;I)V

    .line 576
    :cond_0
    if-eqz v0, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->hasCsCall(I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 577
    if-eqz v1, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 578
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getRegistrationRat()I

    move-result v4

    if-eq v4, v2, :cond_2

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 579
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v2, v4, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 580
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v2, v4, :cond_2

    .line 581
    :cond_1
    const-string v2, "CS call. Trigger deregister for RCS"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v3, 0x7

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 583
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "CS call. Trigger deregister for RCS"

    invoke-interface/range {v4 .. v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZILjava/lang/String;)V

    .line 586
    :cond_2
    return-void
.end method

.method public requestLocation(I)V
    .locals 2
    .param p1, "phoneId"    # I

    .line 682
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string/jumbo v1, "requestLocation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 683
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mGeolocationCon:Lcom/sec/internal/ims/imsservice/GeolocationController;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/imsservice/GeolocationController;->startGeolocationUpdate(IZ)Z

    .line 684
    return-void
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 154
    const-string v0, "RegiGvnSprPreVoLTE"

    const-string v1, "Un-register intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorSprPreVoLTE;->mIntentReceiverSPR:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    goto :goto_0

    .line 157
    :catch_0
    move-exception v1

    .line 158
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method
