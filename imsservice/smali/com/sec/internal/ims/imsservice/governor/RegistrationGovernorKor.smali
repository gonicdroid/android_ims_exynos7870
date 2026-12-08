.class public Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
.super Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;
.source "RegistrationGovernorKor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;
    }
.end annotation


# static fields
.field private static final DEFAULT_TIMS_TIMER:I = 0x3c

.field private static final DNS_RETRY_TIME:I = 0xfa0

.field protected static final ForceReregistrationEvent:I = 0x8c

.field protected static final INTENT_NEW_OUTGOING_CALL:Ljava/lang/String; = "android.intent.action.NEW_OUTGOING_CALL"

.field protected static final INTENT_USIMDOWNLOAD_END:Ljava/lang/String; = "com.sec.android.UsimRegistrationKOR.UsimDownload.end"

.field protected static final INTENT_WAP_PUSH_DM_NOTI_RECEIVED:Ljava/lang/String; = "com.samsung.provider.Telephony.WAP_PUSH_DM_NOTI_RECEIVED"

.field protected static final LTE_DATA_NETWORK_MODE:Ljava/lang/String; = "lte_mode_on"

.field private static final MAX_REQUESTPDN_COUNT:I = 0x5

.field private static final OMADM_KT_DEFAULT_PCSCF:Ljava/lang/String; = "volte.imskt.com"

.field protected static final PDNdisconnectEvent:I = 0x194

.field private static final REQUESTPDN_INTERVAL:I = 0x3

.field protected static final RoamingPDNdisconnectEvent:I = 0x196


# instance fields
.field private LOG_TAG:Ljava/lang/String;

.field protected final mBatteryMonitor:Lcom/sec/internal/ims/imsservice/BatteryMonitor;

.field private mConsecutiveForbiddenCounter:I

.field private mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

.field private mCscSupportLTEPreferred:Z

.field private mCscSupportOmdVolteRoaming:Z

.field private mDmUpdatedFlag:Z

.field private mDnsQueryCount:I

.field protected mHasPendingInitRegistrationByDMConfigChange:Z

.field private mIntentReceiverKor:Landroid/content/BroadcastReceiver;

.field private mIpsecEnabled:Z

.field private mIsAkaChallengeTimeout:Z

.field private mIsShipBuild:Z

.field private mNeedDelayedDeregister:Z

.field protected mPDNdisconnectTimeout:Landroid/os/Message;

.field private mPcscfList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected mPollingIntent:Landroid/app/PendingIntent;

.field private mRequestPdnTimeoutCount:I

.field private mSmsOverIp:Z

.field private mVolteServiceStatus:Z


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V
    .locals 4
    .param p1, "regMan"    # Lcom/sec/internal/ims/imsservice/IRegistrationManager;
    .param p2, "telephonyManager"    # Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .param p3, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p4, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p5, "context"    # Landroid/content/Context;

    .line 147
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;-><init>(Lcom/sec/internal/ims/imsservice/IRegistrationManager;Lcom/sec/internal/ims/util/os/ITelephonyManager;Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Landroid/content/Context;)V

    .line 96
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    .line 114
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRequestPdnTimeoutCount:I

    .line 117
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    .line 118
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    .line 119
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    .line 120
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 124
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mVolteServiceStatus:Z

    .line 127
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIpsecEnabled:Z

    .line 128
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSmsOverIp:Z

    .line 129
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsShipBuild:Z

    .line 130
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportLTEPreferred:Z

    .line 131
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportOmdVolteRoaming:Z

    .line 132
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNeedDelayedDeregister:Z

    .line 133
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 134
    const-string v3, ""

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    .line 135
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 136
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    .line 149
    invoke-virtual {p3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 150
    const-string v0, "RegiGvnKor-RCS"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    goto :goto_0

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    const-string v0, "RegiGvnKor-EMC"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    goto :goto_0

    .line 154
    :cond_1
    const-string v0, "RegiGvnKor"

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    .line 157
    :goto_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    .line 158
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getVolteServiceStatus()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mVolteServiceStatus:Z

    .line 159
    iput v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    .line 161
    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIpsecEnabled:Z

    .line 162
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSmsOverIp:Z

    .line 163
    const-string/jumbo v0, "ro.product_ship"

    const-string v2, "false"

    invoke-static {v0, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "true"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsShipBuild:Z

    .line 164
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    const-string v2, "CscFeature_COMMON_SupportLTEPreferred"

    invoke-virtual {v0, v2, v1}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportLTEPreferred:Z

    .line 165
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    const-string v2, "CscFeature_Common_SupportOmdVolteRoaming"

    invoke-virtual {v0, v2, v1}, Lcom/samsung/android/feature/SemCscFeature;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportOmdVolteRoaming:Z

    .line 166
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mCscSupportOmdVolteRoaming:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportOmdVolteRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    invoke-static {}, Lcom/samsung/android/feature/SemCscFeature;->getInstance()Lcom/samsung/android/feature/SemCscFeature;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "CscFeature_IMS_ConfigVerUICCMobilitySpec"

    const-string v3, "2.0"

    invoke-virtual {v0, v1, v2, v3}, Lcom/samsung/android/feature/SemCscFeature;->getString(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    .line 170
    new-instance v0, Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/BatteryMonitor;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mBatteryMonitor:Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    .line 171
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 172
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.internal.ims.imsservice.dm_polling_timeout"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 173
    const-string v1, "com.sec.android.internal.ims.FLIGHT_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 174
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 175
    const-string v1, "com.sec.android.UsimRegistrationKOR.UsimDownload.end"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 176
    const-string v1, "com.android.server.status.regist_reject"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 177
    const-string v1, "android.intent.action.LTE_REJECT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 178
    const-string v1, "com.samsung.provider.Telephony.WAP_PUSH_DM_NOTI_RECEIVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 179
    const-string v1, "android.intent.action.NEW_OUTGOING_CALL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 180
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 182
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "intent added"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    new-instance v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$1;-><init>(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIntentReceiverKor:Landroid/content/BroadcastReceiver;

    .line 223
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIntentReceiverKor:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 224
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->updateVolteRoamingSetting()V

    .line 225
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handlePeriodicPollingTimeoutIntent()V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 95
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleFlightModeIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleAirplaneModeIntent()V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleUsimDownloadEndIntent()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 95
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleRegistRejectIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;Landroid/content/Intent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    .param p1, "x1"    # Landroid/content/Intent;

    .line 95
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleLteRejectIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleWapPushDmNotiReceivedIntent()V

    return-void
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleNewOutgoingCallIntent()V

    return-void
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;

    .line 95
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->handleBootCompletedIntent()V

    return-void
.end method

.method private checkDMConfigChange(Lcom/sec/ims/settings/ImsProfile;)V
    .locals 6
    .param p1, "dmProfile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 1694
    const/4 v0, 0x0

    .line 1697
    .local v0, "isNeedToInitRegi":Z
    if-nez p1, :cond_0

    .line 1698
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "checkDMConfigChange : dmProfile in null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    return-void

    .line 1702
    :cond_0
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getLboPcscfAddressList()Ljava/util/List;

    move-result-object v1

    .line 1704
    .local v1, "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    .line 1705
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1706
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isIpSecEnabled()Z

    move-result v2

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIpsecEnabled:Z

    if-ne v2, v3, :cond_2

    .line 1707
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isSupportSmsOverIms()Z

    move-result v2

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSmsOverIp:Z

    if-ne v2, v3, :cond_2

    .line 1708
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isVolteServiceStatus()Z

    move-result v2

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mVolteServiceStatus:Z

    if-eq v2, v3, :cond_3

    .line 1710
    :cond_2
    const/4 v0, 0x1

    .line 1713
    :cond_3
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkDMConfigChange : previous pcscf = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", new pcscf = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1715
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkDMConfigChange : previous IpSecEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIpsecEnabled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", new IpSecEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1716
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isIpSecEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1715
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1717
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkDMConfigChange : previous SmsOverIp = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSmsOverIp:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", new SmsOverIp = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1719
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isSupportSmsOverIms()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1717
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1720
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkDMConfigChange : previous ServiceStatus = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mVolteServiceStatus:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", new ServiceStatus = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1721
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isVolteServiceStatus()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1720
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1723
    if-eqz v1, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1724
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetPcscfList()V

    .line 1725
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 1726
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "checkDMConfigChange : resetPcscfList"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1728
    :cond_4
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getLboPcscfAddressList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    .line 1729
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isIpSecEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIpsecEnabled:Z

    .line 1730
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isSupportSmsOverIms()Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSmsOverIp:Z

    .line 1731
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->isVolteServiceStatus()Z

    move-result v2

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->setOldVolteServiceStatus(Z)V

    .line 1733
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v2, v3, :cond_5

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1734
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v2, v3, :cond_7

    .line 1735
    :cond_5
    if-eqz v0, :cond_7

    .line 1736
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getCallState()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_6

    .line 1737
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "checkDMConfigChange : need de-reg and init reg"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1738
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    .line 1739
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v5, 0x1d

    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1740
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v2, v5, v3, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 1742
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_0

    .line 1744
    :cond_6
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "checkDMConfigChange : de-reg and init reg after call end"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1745
    iput-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    .line 1749
    :cond_7
    :goto_0
    return-void
.end method

.method private checkStickyDmIntent()V
    .locals 3

    .line 228
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isNeedOmadmConfig()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 231
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    .line 232
    .local v0, "event":Lcom/sec/internal/ims/net/NetworkEvent;
    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 235
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "checkStickyDmIntent"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x197

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendEmptyMessage(I)Z

    .line 237
    return-void

    .line 233
    :cond_2
    :goto_0
    return-void

    .line 229
    .end local v0    # "event":Lcom/sec/internal/ims/net/NetworkEvent;
    :cond_3
    :goto_1
    return-void
.end method

.method private checkValidRejectCode(I)Z
    .locals 1
    .param p1, "rejectCode"    # I

    .line 1040
    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    .line 1051
    const/4 v0, 0x0

    return v0

    .line 1049
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private checkVoLTEStatusChanged(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;)V
    .locals 9
    .param p1, "changedReason"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    .line 1482
    const/4 v0, 0x0

    .line 1483
    .local v0, "needReregi":Z
    const/4 v1, 0x1

    .line 1485
    .local v1, "isVolteOn":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getVolteServiceStatus()Z

    move-result v2

    .line 1486
    .local v2, "isServiceStatusOn":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteSettingEnabled()Z

    move-result v3

    .line 1487
    .local v3, "isVolteSettingOn":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isLTEDataModeEnabled()Z

    move-result v4

    .line 1489
    .local v4, "isLTEDataModeOn":Z
    sget-object v5, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->VOLTE_SETTING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    if-ne p1, v5, :cond_0

    .line 1490
    if-eqz v2, :cond_1

    if-eqz v4, :cond_1

    .line 1491
    const/4 v0, 0x1

    .line 1492
    move v1, v3

    goto :goto_0

    .line 1494
    :cond_0
    sget-object v5, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->LTE_MODE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    if-ne p1, v5, :cond_1

    .line 1495
    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    .line 1496
    const/4 v0, 0x1

    .line 1497
    move v1, v4

    .line 1501
    :cond_1
    :goto_0
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "checkVoLTEStatusChanged : needReregi = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", isVolteOn = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1504
    if-eqz v0, :cond_2

    .line 1505
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "checkVoLTEStatusChanged: force update "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1506
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v7, 0x8c

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1507
    invoke-interface {v6, v7, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v6

    .line 1506
    invoke-interface {v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    .line 1509
    :cond_2
    return-void
.end method

.method private deregisterIfConnecting(I)V
    .locals 5
    .param p1, "reason"    # I

    .line 2111
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2112
    const/16 v0, 0xd

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2113
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_0

    .line 2115
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 2116
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-wide/16 v2, 0x3e8

    invoke-interface {v0, v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 2117
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto :goto_1

    .line 2119
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 2120
    .local v0, "keepPdn":Z
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v0, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 2121
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string/jumbo v4, "user triggered"

    invoke-interface {v1, v3, v2, v0, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 2123
    .end local v0    # "keepPdn":Z
    :goto_1
    return-void
.end method

.method private getActualWaitTime()I
    .locals 6

    .line 603
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getWaitTime()I

    move-result v0

    int-to-double v0, v0

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v2, v4

    mul-double/2addr v0, v2

    double-to-int v0, v0

    return v0
.end method

.method private getBotAgreement()Z
    .locals 12

    .line 1901
    const/4 v0, 0x0

    .line 1902
    .local v0, "result":I
    const-string v7, "BOOLEAN"

    .line 1903
    .local v7, "type":Ljava/lang/String;
    const-string/jumbo v8, "pref_key_bot_legal_info_agreement"

    .line 1904
    .local v8, "pref_name":Ljava/lang/String;
    const-string/jumbo v9, "value"

    .line 1905
    .local v9, "pref_value":Ljava/lang/String;
    const/4 v10, 0x0

    const/4 v11, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$Uris;->MMS_PREFERENCE_PROVIDER_KEY_URI:Landroid/net/Uri;

    const/4 v3, 0x0

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/String;

    aput-object v8, v5, v10

    aput-object v9, v5, v11

    const/4 v6, 0x0

    move-object v4, v7

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1908
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "BOOLEAN"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1909
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    move v0, v2

    .line 1910
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->setBotAgreementToFile(I)V

    .line 1911
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "BA result="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1913
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getBotAgreementFromFile()I

    move-result v2

    move v0, v2

    .line 1914
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getBotAgreement : cursor is null. read from File result ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1916
    :goto_0
    if-eqz v1, :cond_1

    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1920
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_1
    goto :goto_2

    .line 1905
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "result":I
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v7    # "type":Ljava/lang/String;
    .end local v8    # "pref_name":Ljava/lang/String;
    .end local v9    # "pref_value":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1916
    .restart local v0    # "result":I
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "type":Ljava/lang/String;
    .restart local v8    # "pref_name":Ljava/lang/String;
    .restart local v9    # "pref_value":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    :catchall_1
    move-exception v3

    if-eqz v1, :cond_2

    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v4

    :try_start_5
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "result":I
    .end local v7    # "type":Ljava/lang/String;
    .end local v8    # "pref_name":Ljava/lang/String;
    .end local v9    # "pref_value":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    :cond_2
    :goto_1
    throw v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .end local v1    # "cursor":Landroid/database/Cursor;
    .restart local v0    # "result":I
    .restart local v7    # "type":Ljava/lang/String;
    .restart local v8    # "pref_name":Ljava/lang/String;
    .restart local v9    # "pref_value":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
    :catch_0
    move-exception v1

    .line 1917
    .local v1, "e":Ljava/lang/Exception;
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getBotAgreementFromFile()I

    move-result v0

    .line 1918
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getBotAgreement : Exception. read from File result = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1919
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1921
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    if-ne v0, v11, :cond_3

    move v10, v11

    :cond_3
    return v10
.end method

.method private getBotAgreementFromFile()I
    .locals 7

    .line 1933
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getBotAgreementFromFile"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1934
    const/4 v0, 0x0

    .line 1935
    .local v0, "result":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v1

    .line 1937
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-nez v1, :cond_0

    .line 1938
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getBotAgreementFromFile: SimManager null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1939
    return v0

    .line 1943
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->isSimAvailable()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1944
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getBotAgreementFromFile: Sim is not available"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1945
    return v0

    .line 1948
    :cond_1
    const-string v2, "bot_agreement_from_app"

    .line 1949
    .local v2, "botAgreementFromApp_File":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IMSI_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1950
    .local v3, "imsi":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-static {v4, v2, v3}, Lcom/sec/internal/ims/config/ImsUtil;->getSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    move v0, v4

    .line 1951
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getBotAgreementFromFile: result = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1952
    return v0
.end method

.method private static getITelephonyExt(Landroid/content/Context;)Ljava/lang/Object;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;

    .line 1061
    :try_start_0
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1062
    .local v0, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getITelephony"

    .line 1063
    .local v1, "methodName":Ljava/lang/String;
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1064
    .local v3, "method":Ljava/lang/reflect/Method;
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1065
    const-string/jumbo v4, "phone"

    .line 1066
    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    .line 1065
    invoke-virtual {v3, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 1075
    .end local v0    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "methodName":Ljava/lang/String;
    .end local v3    # "method":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v0

    .line 1076
    .local v0, "e":Ljava/lang/reflect/InvocationTargetException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1073
    .end local v0    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v0

    .line 1074
    .local v0, "e":Ljava/lang/IllegalAccessException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1071
    .end local v0    # "e":Ljava/lang/IllegalAccessException;
    :catch_2
    move-exception v0

    .line 1072
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1069
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :catch_3
    move-exception v0

    .line 1070
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1067
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :catch_4
    move-exception v0

    .line 1068
    .local v0, "e":Ljava/lang/ClassNotFoundException;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private getVolteServiceStatus()Z
    .locals 5

    .line 1434
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1435
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    .line 1434
    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    .line 1436
    .local v0, "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->isVolteServiceStatus()Z

    move-result v1

    .line 1437
    .local v1, "isVolteServiceStatusOn":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getVolteServiceStatus : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1438
    return v1
.end method

.method private handleAirplaneModeIntent()V
    .locals 3

    .line 2014
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2015
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 2016
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setAcsCompleteStatus(Z)V

    .line 2017
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setForceAcs(Z)V

    .line 2018
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onReceive: AIRPLANE_MODE is changed. reset ACS Info"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2019
    .end local v0    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    goto :goto_0

    .line 2020
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetPcscfPreference()V

    .line 2022
    :goto_0
    return-void
.end method

.method private handleBootCompletedIntent()V
    .locals 2

    .line 2104
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2105
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceive: ACTION_BOOT_COMPLETED is received"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2106
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkStickyDmIntent()V

    .line 2108
    :cond_0
    return-void
.end method

.method private handleFlightModeIntent(Landroid/content/Intent;)V
    .locals 5
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1984
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1985
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_2

    .line 1989
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x17

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1990
    const/4 v0, -0x1

    const-string/jumbo v1, "powerofftriggered"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1991
    .local v1, "powerOff":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "powerOff :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1992
    if-eq v1, v0, :cond_1

    .line 1993
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mBatteryMonitor:Lcom/sec/internal/ims/imsservice/BatteryMonitor;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/BatteryMonitor;->getBatteryLevel()I

    move-result v0

    .line 1994
    .local v0, "batteryLevel":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "battery level: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1996
    const/4 v2, 0x2

    if-gt v0, v2, :cond_1

    .line 1997
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x21

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2001
    .end local v0    # "batteryLevel":I
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive: FLIGHT_MODE is changed - reason : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2002
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getDeregiReason()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2001
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->setNeedDelayedDeregister(Z)V

    .line 2005
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "deregister delay 300 ms for sending BYE"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2007
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v3, 0x0

    const-string v4, "flight mode enabled"

    invoke-interface {v0, v2, v3, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 2008
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 2009
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    .line 2011
    .end local v1    # "powerOff":I
    :cond_2
    return-void
.end method

.method private handleLteRejectIntent(Landroid/content/Intent;)V
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;

    .line 2055
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2056
    const/4 v0, 0x0

    .line 2057
    .local v0, "rejectCode":I
    const-string v1, "CAUSE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2058
    .local v1, "extraCause":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 2062
    :cond_0
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    .line 2065
    goto :goto_0

    .line 2063
    :catch_0
    move-exception v2

    .line 2064
    .local v2, "e":Ljava/lang/NumberFormatException;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "invalid CAUSE"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2066
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceive: INTENT_ACTION_LTE_REJECT, CAUSE: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2067
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkValidRejectCode(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2068
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2069
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, "nw_lte_reject"

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 2070
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 2071
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    goto :goto_2

    .line 2059
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "empty CAUSE"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2075
    .end local v0    # "rejectCode":I
    .end local v1    # "extraCause":Ljava/lang/String;
    :cond_2
    :goto_2
    return-void
.end method

.method private handleNewOutgoingCallIntent()V
    .locals 2

    .line 2091
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2092
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel-video"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2093
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2094
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2095
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->hasCall()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2096
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceive: INTENT_NEW_OUTGOING_CALL is received"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2097
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 2098
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    .line 2099
    const/16 v0, 0x25

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->deregisterIfConnecting(I)V

    .line 2101
    :cond_1
    return-void
.end method

.method private handlePeriodicPollingTimeoutIntent()V
    .locals 2

    .line 1977
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1978
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceive: dm polling timeout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1979
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v1, 0x1c

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendEmptyMessage(I)Z

    .line 1981
    :cond_0
    return-void
.end method

.method private handleRegistRejectIntent(Landroid/content/Intent;)V
    .locals 7
    .param p1, "intent"    # Landroid/content/Intent;

    .line 2032
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2033
    const/4 v0, 0x0

    .line 2034
    .local v0, "rejectCode":I
    const-string v1, "CAUSE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2035
    .local v1, "extraCause":Ljava/lang/String;
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 2039
    :cond_0
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v2

    .line 2042
    goto :goto_0

    .line 2040
    :catch_0
    move-exception v2

    .line 2041
    .local v2, "e":Ljava/lang/NumberFormatException;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "invalid CAUSE"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2043
    .end local v2    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceive: com.android.server.status.regist_reject, CAUSE: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2044
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkValidRejectCode(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2045
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 2046
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, "nw_regist_reject"

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 2047
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 2048
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    goto :goto_2

    .line 2036
    :cond_1
    :goto_1
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "empty CAUSE"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2052
    .end local v0    # "rejectCode":I
    .end local v1    # "extraCause":Ljava/lang/String;
    :cond_2
    :goto_2
    return-void
.end method

.method private handleUsimDownloadEndIntent()V
    .locals 2

    .line 2025
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 2026
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v1, :cond_0

    .line 2027
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 2029
    :cond_0
    return-void
.end method

.method private handleWapPushDmNotiReceivedIntent()V
    .locals 2

    .line 2078
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2079
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onReceive: INTENT_WAP_PUSH_DM_NOTI_RECEIVED is received"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2080
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    if-eqz v0, :cond_0

    .line 2081
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    .line 2082
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 2083
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurImpu:I

    .line 2084
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "handleWapPushDmNotiReceivedIntent: reset mIsPermanentStopped"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 2088
    :cond_0
    return-void
.end method

.method private hasCall()Z
    .locals 11

    .line 1956
    const/4 v0, 0x0

    .line 1957
    .local v0, "sessionCount":I
    const/4 v1, 0x0

    .line 1958
    .local v1, "hasActiveCall":Z
    const/4 v2, 0x0

    .line 1960
    .local v2, "ret":Z
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_0
    const-string v5, "com.sec.internal.ims.volte2.VolteServiceModule"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 1961
    .local v5, "volteServiceClass":Ljava/lang/Class;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    const-string v7, "VolteServiceModule"

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v6

    .line 1962
    .local v6, "vmObj":Ljava/lang/Object;
    const-string v7, "getSessionCount"

    new-array v8, v3, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v4

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 1963
    .local v7, "getSessionCountMethod":Ljava/lang/reflect/Method;
    const-string v8, "hasActiveCall"

    new-array v9, v3, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v4

    invoke-virtual {v5, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 1965
    .local v8, "hasActiveCallMethod":Ljava/lang/reflect/Method;
    new-array v9, v3, [Ljava/lang/Object;

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v4

    invoke-static {v7, v6, v9}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    move v0, v9

    .line 1966
    new-array v9, v3, [Ljava/lang/Object;

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v4

    invoke-static {v8, v6, v9}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke2(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move v1, v9

    .line 1969
    .end local v5    # "volteServiceClass":Ljava/lang/Class;
    .end local v6    # "vmObj":Ljava/lang/Object;
    .end local v7    # "getSessionCountMethod":Ljava/lang/reflect/Method;
    .end local v8    # "hasActiveCallMethod":Ljava/lang/reflect/Method;
    goto :goto_0

    .line 1967
    :catch_0
    move-exception v5

    .line 1968
    .local v5, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v5}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 1970
    .end local v5    # "e":Ljava/lang/ReflectiveOperationException;
    :goto_0
    if-lez v0, :cond_0

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    move v2, v3

    .line 1971
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "hasCall:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1972
    return v2
.end method

.method private isLTEDataModeEnabled()Z
    .locals 5

    .line 1471
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 1472
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "LGU uses only LTE"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1473
    return v2

    .line 1475
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "lte_mode_on"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1477
    .local v0, "isLTEDataMode":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "LTEDataMode : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private isNeedForcibleSmsOverImsOn()Z
    .locals 8

    .line 1853
    const/4 v0, 0x0

    .line 1854
    .local v0, "isNeedSmsOverImsOn":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_3

    .line 1855
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteEnabled()Z

    move-result v1

    .line 1856
    .local v1, "isVolteEnabled":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1857
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 1856
    const-string/jumbo v4, "sms_over_ip_network_indication"

    const-string v5, ""

    invoke-static {v2, v4, v5, v3}, Lcom/sec/ims/settings/NvConfiguration;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    .line 1858
    .local v2, "isSMSIP":Z
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isNeedForcibleSmsOverImsOn: isVolteEnabled "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " isSMSIP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1860
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_2

    .line 1861
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    iget-boolean v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    .line 1862
    .local v3, "isDataRoaming":Z
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpsOnlyReg(I)Z

    move-result v4

    .line 1863
    .local v4, "isEpsOnlyReg":Z
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isNeedForcibleSmsOverImsOn: mCscSupportLTEPreferred "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportLTEPreferred:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " isDataRoaming "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " isEpsOnlyReg "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1866
    iget-boolean v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportLTEPreferred:Z

    if-eqz v5, :cond_1

    if-nez v3, :cond_1

    if-eqz v4, :cond_1

    if-eqz v1, :cond_1

    if-nez v2, :cond_1

    .line 1868
    const/4 v0, 0x1

    .line 1870
    .end local v3    # "isDataRoaming":Z
    .end local v4    # "isEpsOnlyReg":Z
    :cond_1
    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_1

    .line 1871
    if-eqz v1, :cond_3

    if-nez v2, :cond_3

    .line 1872
    const/4 v0, 0x1

    .line 1876
    .end local v1    # "isVolteEnabled":Z
    .end local v2    # "isSMSIP":Z
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isNeedForcibleSmsOverImsOn: isNeedSmsOverImsOn "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1878
    return v0
.end method

.method private isSupport5G()Z
    .locals 7

    .line 1411
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1412
    .local v0, "telephonyManager":Landroid/telephony/TelephonyManager;
    if-eqz v0, :cond_0

    .line 1413
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSupportedRadioAccessFamily()J

    move-result-wide v1

    .line 1414
    .local v1, "radioCapa":J
    const-wide/32 v3, 0x80000

    and-long/2addr v3, v1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 1415
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Support5G() : true"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1416
    const/4 v3, 0x1

    return v3

    .line 1419
    .end local v1    # "radioCapa":J
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Support5G() : false"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    const/4 v1, 0x0

    return v1
.end method

.method private isVolteEnabled()Z
    .locals 1

    .line 1424
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteSettingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getVolteServiceStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1425
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isLTEDataModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1424
    :goto_0
    return v0
.end method

.method private isVolteRoamingSettingEnabled()Z
    .locals 5

    .line 1533
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 1535
    .local v0, "isVolteRoaming":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isVolteRoaming : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1536
    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    return v1
.end method

.method private isVolteSettingEnabled()Z
    .locals 1

    .line 1459
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getVoiceTechType()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private makeRegistrationFailedToast()V
    .locals 7

    .line 1839
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 1840
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f060030

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1841
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1842
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    .line 1843
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f06002e

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1844
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1845
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_2

    .line 1846
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    .line 1847
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f06002f

    new-array v4, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "1544-0010"

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1846
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1848
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1850
    :cond_2
    :goto_0
    return-void
.end method

.method private moveToNextPcscfAndInitialRegister(Z)V
    .locals 6
    .param p1, "forceInitialRegi"    # Z

    .line 640
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "moveToNextPcscfAndInitialRegister()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 641
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 642
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->moveToNextPcscfIp()Ljava/lang/String;

    move-result-object v0

    .line 644
    .local v0, "nextPcscfIp":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    if-nez v1, :cond_0

    .line 645
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "moveToNextPcscfAndInitialRegister: null P-CSCF list!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    return-void

    .line 648
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsValid:Z

    .line 649
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    if-ltz v1, :cond_3

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsValid:Z

    if-eqz v1, :cond_3

    .line 650
    if-eqz p1, :cond_3

    .line 651
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "moveToNextPcscfAndInitialRegister: forceInitialRegi"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 653
    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurImpu:I

    .line 654
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 655
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v3, :cond_2

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 656
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v3, :cond_3

    .line 657
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 658
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsValid:Z

    const-string/jumbo v5, "pcscf updated"

    invoke-interface {v1, v3, v2, v4, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 662
    :cond_3
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "moveToNextPcscfAndInitialRegister(): nextPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mNumOfPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mCurPcscfIpIdx "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mPcscfIpList "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 665
    return-void
.end method

.method private needImsNotAvailable()Z
    .locals 7

    .line 1442
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isLGTOmcCode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1443
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 1444
    .local v0, "isLGUInVoLTERoaming":Z
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->isImsNotAvailableSupported()Z

    move-result v1

    .line 1445
    .local v1, "isImsNotAvailableSupported":Z
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isLGUInVoLTERoaming : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " isImsNotAvailableSupported : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    return v2
.end method

.method public static sendRawRequestToTelephony(Landroid/content/Context;[B)Z
    .locals 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "cmd"    # [B

    .line 1085
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getITelephonyExt(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    .line 1086
    .local v0, "ITelephonyExtInstance":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1089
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

    .line 1091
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

    .line 1092
    const/4 v1, 0x1

    .line 1101
    .end local v2    # "method":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 1099
    :catch_0
    move-exception v2

    .line 1100
    .local v2, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v2}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_1

    .line 1097
    .end local v2    # "e":Ljava/lang/reflect/InvocationTargetException;
    :catch_1
    move-exception v2

    .line 1098
    .local v2, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/IllegalAccessException;
    goto :goto_0

    .line 1095
    :catch_2
    move-exception v2

    .line 1096
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v2}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_0

    .line 1093
    :catch_3
    move-exception v2

    .line 1094
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    goto :goto_0

    .line 1103
    :goto_1
    return v1
.end method

.method private setBotAgreementToFile(I)V
    .locals 5
    .param p1, "result"    # I

    .line 1925
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setBotAgreementToFile : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1926
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v0

    .line 1927
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    const-string v1, "bot_agreement_from_app"

    .line 1928
    .local v1, "botAgreementFromApp_File":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IMSI_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1929
    .local v2, "imsi":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v4, 0x1

    if-ne p1, v4, :cond_0

    const-string v4, "1"

    goto :goto_0

    :cond_0
    const-string v4, "0"

    :goto_0
    invoke-static {v3, v1, v2, v4}, Lcom/sec/internal/ims/config/ImsUtil;->setSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1930
    return-void
.end method

.method private setOldVolteServiceStatus(Z)V
    .locals 3
    .param p1, "serviceStatus"    # Z

    .line 1429
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setOldVolteServiceStatus : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1430
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mVolteServiceStatus:Z

    .line 1431
    return-void
.end method

.method private startDmPollingTimer(I)V
    .locals 7
    .param p1, "secs"    # I

    .line 1003
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1004
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "startDmPollingTimer: Timer is already running. Stopping it."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1005
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPollingTimer()V

    .line 1007
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startDmPollingTimer: Timer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sec"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.internal.ims.imsservice.dm_polling_timeout"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1012
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const/high16 v3, 0x8000000

    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    .line 1015
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    int-to-long v3, p1

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1016
    return-void
.end method

.method private stopPollingTimer()V
    .locals 2

    .line 1019
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    if-nez v0, :cond_0

    .line 1020
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopPollingTimer: Timer is not running."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1021
    return-void

    .line 1024
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopPollingTimers:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_1

    .line 1027
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 1028
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPollingIntent:Landroid/app/PendingIntent;

    .line 1030
    :cond_1
    return-void
.end method

.method private updateVolteRoamingSetting()V
    .locals 4

    .line 240
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 243
    .local v0, "roamingHDVoiceOn":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v2, :cond_1

    :cond_0
    sget v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    if-ne v0, v1, :cond_1

    .line 244
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_ENABLED:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 246
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "RegistrationManagerBase: roamingHDVoiceOn has no value. set default value as 1 in the first place"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_UNKNOWN:I

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 250
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RegistrationManagerBase: roamingHDVoiceOn ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    return-void
.end method


# virtual methods
.method public buildReattachNotiOemHookCmd()[B
    .locals 6

    .line 1107
    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 1108
    .local v1, "cmd":[B
    const/16 v2, 0x9

    .line 1109
    .local v2, "OEM_FUNCTION_ID_GPRS":B
    const/16 v3, 0xb

    .line 1111
    .local v3, "OEM_GPRS_IMS_REATTACH_NOTI":B
    const/4 v4, 0x0

    aput-byte v2, v1, v4

    .line 1112
    const/4 v5, 0x1

    aput-byte v3, v1, v5

    .line 1113
    const/4 v5, 0x2

    aput-byte v4, v1, v5

    .line 1114
    const/4 v4, 0x3

    aput-byte v0, v1, v4

    .line 1116
    return-object v1
.end method

.method public changeVolteRoamingSettingByDataRoaming(Z)V
    .locals 5
    .param p1, "enabled"    # Z

    .line 1558
    move v0, p1

    .line 1559
    .local v0, "dataRoaming":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteRoamingSettingEnabled()Z

    move-result v1

    .line 1560
    .local v1, "volteRoaming":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeVolteRoamingSettingByDataRoaming : dataRoaming - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeVolteRoamingSettingByDataRoaming : volteRoaming - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1562
    if-nez v0, :cond_0

    if-eqz v1, :cond_0

    .line 1563
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "changeVolteRoamingSettingByDataRoaming : dataRoaming off. so volte roaming off"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_DISABLED:I

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 1569
    :cond_0
    return-void
.end method

.method public changeVolteRoamingSettingByLteRoaming(Z)V
    .locals 5
    .param p1, "enabled"    # Z

    .line 1572
    move v0, p1

    .line 1573
    .local v0, "lteRoaming":Z
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteRoamingSettingEnabled()Z

    move-result v1

    .line 1574
    .local v1, "volteRoaming":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeVolteRoamingSettingByLteRoaming : lteRoaming - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1575
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "changeVolteRoamingSettingByLteRoaming : volteRoaming - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1576
    if-nez v0, :cond_0

    if-eqz v1, :cond_0

    .line 1577
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "changeVolteRoamingSettingByLteRoaming : lteRoaming off. so volte roaming off"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1579
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget v4, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_ROAMING_DISABLED:I

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->set(Landroid/content/Context;I)V

    .line 1582
    :cond_0
    return-void
.end method

.method public checkAcsPcscfListChange()V
    .locals 5

    .line 974
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 975
    .local v0, "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const-string v2, "address"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 978
    .local v1, "lboPcscfAddress":Ljava/lang/String;
    if-nez v1, :cond_0

    .line 979
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "checkAcsPcscfIpListChange : lboPcscfAddress is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    return-void

    .line 983
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 984
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkAcsPcscfIpListChange : previous pcscf = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", new pcscf = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 987
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 988
    return-void

    .line 990
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetPcscfList()V

    .line 991
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    .line 992
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 993
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "checkAcsPcscfIpListChange : resetPcscfList"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 994
    return-void
.end method

.method public checkProfileUpdateFromDM(Z)V
    .locals 13
    .param p1, "force"    # Z

    .line 743
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 744
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v1, "mmtel-video"

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 745
    return-void

    .line 747
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkProfileUpdateFromDM: force="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    const/4 v0, 0x0

    .line 751
    .local v0, "isKTUnregSIM":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    const-string v3, ""

    const-string/jumbo v4, "ril.simtype"

    if-ne v1, v2, :cond_1

    .line 752
    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 751
    const-string v2, "20"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 753
    const/4 v0, 0x1

    .line 754
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "checkProfileUpdateFromDM : KT_unreg SIM"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    :cond_1
    const/4 v1, 0x0

    .line 759
    .local v1, "isLGTUnregSIM":Z
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v5, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v5, :cond_2

    .line 760
    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 759
    const-string v3, "18"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 761
    const/4 v1, 0x1

    .line 762
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "isOmadmConfigAvailable : LGT_unreg SIM"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 766
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 765
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    .line 768
    .local v2, "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryBaseTime()I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegBaseTime:I

    .line 769
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getRegRetryMaxTime()I

    move-result v3

    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMaxTime:I

    .line 771
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isNeedForcibleSmsOverImsOn()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    .line 772
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/sec/ims/settings/NvConfiguration;->setSmsIpNetworkIndi(Landroid/content/Context;ZI)V

    .line 773
    invoke-virtual {v2, v4}, Lcom/sec/ims/settings/ImsProfile;->setSupportSmsOverIms(Z)V

    .line 774
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setProfile(Lcom/sec/ims/settings/ImsProfile;)V

    .line 775
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v5, "checkProfileUpdateFromDM: SmsOverIms is false. set it as true forcibly"

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v3

    const-string v5, "checkProfileUpdateFromDM : SmsOverIms is false. set it as true forcibly"

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 780
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isNeedOmadmConfig()Z

    move-result v3

    if-nez v3, :cond_4

    if-nez v0, :cond_4

    if-eqz v1, :cond_16

    .line 781
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->hasOmaDmFinished()Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_8

    if-nez v0, :cond_8

    if-eqz v1, :cond_5

    goto :goto_0

    .line 861
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 862
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    iget-boolean v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v3, :cond_6

    .line 863
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Roaming, so use PCO"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 868
    .local v3, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 869
    invoke-virtual {v2, v3}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 871
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setProfile(Lcom/sec/ims/settings/ImsProfile;)V

    .line 872
    .end local v3    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto/16 :goto_7

    .line 873
    :cond_6
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "not Roaming"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_7

    .line 877
    :cond_7
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "oversea device and KOR SIM, so use PCO"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 879
    .restart local v3    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 880
    invoke-virtual {v2, v3}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 882
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setProfile(Lcom/sec/ims/settings/ImsProfile;)V

    goto/16 :goto_7

    .line 782
    .end local v3    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_8
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "checkProfileUpdateFromDM()"

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    if-eqz v3, :cond_9

    if-nez p1, :cond_9

    .line 785
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "mDmUpdatedFlag true"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 786
    return-void

    .line 792
    :cond_9
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    const-string v6, "3.0"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v7, :cond_a

    .line 793
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v3

    if-nez v3, :cond_a

    .line 794
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "[KT 5G] P-CSCF discovery PCO>DM>DEFAULT "

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 795
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 796
    .restart local v3    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 797
    invoke-virtual {v2, v3}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 798
    .end local v3    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto/16 :goto_3

    .line 799
    :cond_a
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getLboPcscfAddressList()Ljava/util/List;

    move-result-object v3

    .line 800
    .local v3, "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v7, 0x0

    .line 801
    .local v7, "bExistValidPcscf":Z
    if-eqz v3, :cond_d

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_d

    .line 802
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 803
    .local v9, "pcscf":Ljava/lang/String;
    sget-object v10, Landroid/util/Patterns;->DOMAIN_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_c

    .line 804
    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_c

    .line 805
    invoke-static {v9}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_b

    goto :goto_2

    .line 810
    .end local v9    # "pcscf":Ljava/lang/String;
    :cond_b
    goto :goto_1

    .line 806
    .restart local v9    # "pcscf":Ljava/lang/String;
    :cond_c
    :goto_2
    const/4 v7, 0x1

    .line 807
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "DM pcscf is valid : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    .end local v9    # "pcscf":Ljava/lang/String;
    :cond_d
    if-eqz v3, :cond_f

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-lez v8, :cond_f

    if-eqz v7, :cond_f

    .line 813
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getLboPcscfPort()I

    move-result v5

    .line 814
    .local v5, "pcscfPort":I
    const/4 v6, 0x5

    invoke-virtual {v2, v6}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 815
    invoke-virtual {v2, v3}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 816
    if-lez v5, :cond_e

    .line 817
    invoke-virtual {v2, v5}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 818
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DM updated lbo pcscf port found : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 820
    .end local v5    # "pcscfPort":I
    :cond_e
    goto :goto_3

    .line 821
    :cond_f
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v8, :cond_10

    .line 822
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "DM pcscf is empty. [KT 5G] P-CSCF discovery PCO>DM>DEFAULT"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 824
    :cond_10
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v8, "DM pcscf is empty"

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 826
    .local v6, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v2, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 827
    invoke-virtual {v2, v6}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 832
    .end local v3    # "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v6    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "bExistValidPcscf":Z
    :goto_3
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->isSupportSmsOverIms()Z

    move-result v3

    if-eqz v3, :cond_14

    .line 833
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v5, "SMS over IMS is enabled by OMADM"

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getNetworkSet()Ljava/util/Set;

    move-result-object v3

    .line 835
    .local v3, "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 836
    .local v6, "key":Ljava/lang/Integer;
    invoke-virtual {v2, v6}, Lcom/sec/ims/settings/ImsProfile;->getServiceSet(Ljava/lang/Integer;)Ljava/util/Set;

    move-result-object v7

    .line 837
    .local v7, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v8, 0x0

    .line 838
    .local v8, "found":Z
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string/jumbo v11, "smsip"

    if-eqz v10, :cond_12

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 839
    .local v10, "service":Ljava/lang/String;
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11

    .line 840
    const/4 v8, 0x1

    .line 841
    goto :goto_6

    .line 843
    .end local v10    # "service":Ljava/lang/String;
    :cond_11
    goto :goto_5

    .line 844
    :cond_12
    :goto_6
    if-nez v8, :cond_13

    .line 845
    invoke-interface {v7, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 846
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-virtual {v2, v9, v7}, Lcom/sec/ims/settings/ImsProfile;->setServiceSet(ILjava/util/Set;)V

    .line 848
    .end local v6    # "key":Ljava/lang/Integer;
    .end local v7    # "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v8    # "found":Z
    :cond_13
    goto :goto_4

    .line 851
    .end local v3    # "keySet":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    :cond_14
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getDmPollingPeriod()I

    move-result v3

    if-lez v3, :cond_15

    .line 852
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DmPollingPeriod : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getDmPollingPeriod()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getDmPollingPeriod()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startDmPollingTimer(I)V

    .line 856
    :cond_15
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkDMConfigChange(Lcom/sec/ims/settings/ImsProfile;)V

    .line 858
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setProfile(Lcom/sec/ims/settings/ImsProfile;)V

    .line 859
    iput-boolean v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    .line 886
    :cond_16
    :goto_7
    return-void
.end method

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

    .line 694
    .local p2, "pcscfs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 695
    .local v0, "validPcscfIp":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v1

    .line 696
    .local v1, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v2, 0x0

    .line 698
    .local v2, "hasipv4address":Z
    if-eqz p2, :cond_9

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 702
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PcscfIp: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv6DefaultRoute()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 706
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 707
    .local v4, "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv6Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 708
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 713
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 714
    .restart local v4    # "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 715
    const/4 v2, 0x1

    .line 716
    goto :goto_2

    .line 718
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_4
    goto :goto_1

    .line 720
    :cond_5
    :goto_2
    if-eqz v2, :cond_8

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 721
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ipv4"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 723
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "value ipv4 addr above ipv6 addr for RCS"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 724
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 727
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 728
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 729
    .restart local v4    # "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 730
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 732
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_7
    goto :goto_3

    .line 736
    :cond_8
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ValidPcscfIp: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 737
    return-object v0

    .line 699
    :cond_9
    :goto_4
    return-object v0
.end method

.method public filterService(Ljava/util/Set;I)Ljava/util/Set;
    .locals 13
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

    .line 1121
    .local p1, "services":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1122
    .local v0, "enabledServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-eqz p1, :cond_0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    goto :goto_0

    .line 1123
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    :goto_0
    nop

    .line 1124
    .local v1, "filteredServices":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1125
    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 1124
    const-string v4, "ims"

    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    move v2, v3

    .line 1126
    .local v2, "isImsEnabled":Z
    :goto_1
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1127
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    .line 1126
    const-string/jumbo v7, "volte"

    invoke-static {v5, v7, v6}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v4, :cond_2

    move v5, v4

    goto :goto_2

    :cond_2
    move v5, v3

    .line 1129
    .local v5, "isVoLteEnabled":Z
    :goto_2
    if-nez v2, :cond_3

    .line 1130
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "filterEnabledCoreService: IMS is disabled."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->MASTER_SWITCHES_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1132
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1135
    :cond_3
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v6

    if-nez v6, :cond_17

    .line 1136
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v6

    iget-boolean v6, v6, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v6, :cond_d

    .line 1137
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const-string v8, "NW is not LTE or IMSVoPS is off"

    const/16 v9, 0xd

    if-ne v6, v7, :cond_6

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isSKTOmcCode()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 1138
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteRoamingSettingEnabled()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 1139
    if-ne p2, v9, :cond_4

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1140
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v6

    iget-object v6, v6, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v7, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v6, v7, :cond_d

    .line 1142
    :cond_4
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1144
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1147
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_NOT_SUPPORTED:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1148
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1150
    :cond_6
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_7

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v6

    if-nez v6, :cond_8

    :cond_7
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1151
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    sget-object v7, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v6, v7, :cond_a

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isLGTOmcCode()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 1152
    :cond_8
    if-ne p2, v9, :cond_9

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1153
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v6

    iget-object v6, v6, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v7, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v6, v7, :cond_d

    .line 1154
    :cond_9
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1155
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1156
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1158
    :cond_a
    iget-boolean v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportOmdVolteRoaming:Z

    if-eqz v6, :cond_c

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKorOpenOmcCode()Z

    move-result v6

    if-eqz v6, :cond_c

    .line 1159
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "filterService: mCscSupportOmdVolteRoaming = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportOmdVolteRoaming:Z

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1160
    if-ne p2, v9, :cond_b

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1161
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-interface {v6, v7}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v6

    iget-object v6, v6, Lcom/sec/internal/ims/net/NetworkEvent;->voiceOverPs:Lcom/sec/internal/ims/util/VoPsIndication;

    sget-object v7, Lcom/sec/internal/ims/util/VoPsIndication;->SUPPORTED:Lcom/sec/internal/ims/util/VoPsIndication;

    if-eq v6, v7, :cond_d

    .line 1162
    :cond_b
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1163
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->VOPS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1164
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1167
    :cond_c
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Mno and OmcCode are different. Can\'t use volte roaming."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1168
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ROAMING_ON_NET_CUSTOM:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1169
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    return-object v3

    .line 1173
    :cond_d
    const-string v6, "mmtel"

    if-eqz v5, :cond_10

    .line 1174
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v9, v3

    :goto_3
    if-ge v9, v8, :cond_10

    aget-object v10, v7, v9

    .line 1175
    .local v10, "service":Ljava/lang/String;
    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v12, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v12

    invoke-static {v11, v10, v12}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v11

    if-ne v11, v4, :cond_e

    .line 1176
    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1178
    :cond_e
    invoke-virtual {v10, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    .line 1179
    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v12, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_IMS_SWITCH_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1174
    .end local v10    # "service":Ljava/lang/String;
    :cond_f
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 1185
    :cond_10
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteEnabled()Z

    move-result v7

    if-nez v7, :cond_14

    .line 1186
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isVolteSettingEnabled()Z

    move-result v7

    if-nez v7, :cond_11

    .line 1187
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_USER_SETTINGS_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    goto :goto_5

    .line 1188
    :cond_11
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getVolteServiceStatus()Z

    move-result v7

    if-nez v7, :cond_12

    .line 1189
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_DM_OFF:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    goto :goto_5

    .line 1190
    :cond_12
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->isLTEDataModeEnabled()Z

    move-result v7

    if-nez v7, :cond_13

    .line 1191
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->NO_MMTEL_3G_PREFERRED_MODE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1193
    :cond_13
    :goto_5
    const-string v7, "isVolteEnabled disabled."

    invoke-virtual {p0, v0, v6, v7}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 1197
    :cond_14
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1198
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    .line 1197
    invoke-static {v6, v7, v8}, Lcom/sec/internal/ims/settings/DmProfileLoader;->getProfile(Landroid/content/Context;Lcom/sec/ims/settings/ImsProfile;I)Lcom/sec/ims/settings/ImsProfile;

    move-result-object v6

    .line 1199
    .local v6, "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v8

    invoke-interface {v7, v8}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v7

    iget-boolean v7, v7, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v7, :cond_15

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1200
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v7, v8, :cond_15

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKTTOmcCode()Z

    move-result v7

    if-eqz v7, :cond_15

    move v7, v4

    goto :goto_6

    :cond_15
    move v7, v3

    .line 1201
    .local v7, "isKTInRoaming":Z
    :goto_6
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "filterService: isKTInRoaming: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1203
    invoke-virtual {v6}, Lcom/sec/ims/settings/ImsProfile;->isSupportSmsOverIms()Z

    move-result v8

    const-string/jumbo v9, "smsip"

    if-nez v8, :cond_16

    if-nez v7, :cond_16

    .line 1204
    const-string v8, "isSupportSmsOverIms disabled"

    invoke-virtual {p0, v0, v9, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 1210
    :cond_16
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v8

    sget-object v10, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v8, v10, :cond_17

    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v8

    if-nez v8, :cond_17

    .line 1211
    const-string/jumbo v8, "oversea device and KT sim. remove smsip"

    invoke-virtual {p0, v0, v9, v8}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->removeService(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    .line 1216
    .end local v6    # "imsDmProfile":Lcom/sec/ims/settings/ImsProfile;
    .end local v7    # "isKTInRoaming":Z
    :cond_17
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 1217
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v6

    .line 1218
    .local v6, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v7

    if-eqz v7, :cond_19

    .line 1219
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    :goto_7
    if-ge v3, v8, :cond_19

    aget-object v9, v7, v3

    .line 1220
    .local v9, "service":Ljava/lang/String;
    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v11, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v11

    invoke-static {v10, v9, v11}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v4, :cond_18

    .line 1221
    invoke-interface {v0, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1219
    .end local v9    # "service":Ljava/lang/String;
    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 1226
    :cond_19
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "filterService: skip checking Chatbot agreement. enable chatbot if RCS agreed by user."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1228
    .end local v6    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_1a
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b

    .line 1229
    invoke-interface {v1, v0}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1232
    :cond_1b
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "filterService : filteredServices = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1234
    return-object v1
.end method

.method protected getVoiceTechType()I
    .locals 4

    .line 1366
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMno:Lcom/sec/internal/ims/util/Mno;

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsShipBuild:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscSupportLTEPreferred:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1378
    :cond_0
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->getVoiceTechType()I

    move-result v0

    return v0

    .line 1368
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVoiceTechType : LGU device or KT LTE Preferred ship device have to enable VOLTE always, regardless of DB"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1370
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->VOLTE_SLOT1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->get(Landroid/content/Context;I)I

    move-result v0

    .line 1372
    .local v0, "voicetype":I
    if-eqz v0, :cond_2

    .line 1373
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getVoiceTechType : voicecall_type is not 0, correct it"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1374
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->setVoiceCallType(Landroid/content/Context;II)V

    .line 1376
    :cond_2
    return v2
.end method

.method protected getWaitTime()I
    .locals 5

    .line 617
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegBaseTime:I

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-int v1, v1

    mul-int/2addr v0, v1

    .line 619
    .local v0, "waitTime":I
    if-gez v0, :cond_0

    .line 620
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMaxTime:I

    return v1

    .line 622
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMaxTime:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    return v1
.end method

.method public isIPSecAllow()Z
    .locals 3

    .line 1385
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_0

    .line 1386
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isIPSecAllow : oversea device and SKT sim. do not use IPSec"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1387
    return v1

    .line 1389
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-eqz v0, :cond_3

    .line 1390
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_2

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_1

    goto :goto_0

    .line 1393
    :cond_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIPsecAllow:Z

    return v0

    .line 1391
    :cond_2
    :goto_0
    return v1

    .line 1396
    :cond_3
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIPsecAllow:Z

    return v0
.end method

.method public isNeedDelayedDeregister()Z
    .locals 3

    .line 1683
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isNeedDelayedDeregister :  mNeedDelayedDeregister = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNeedDelayedDeregister:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1684
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNeedDelayedDeregister:Z

    return v0
.end method

.method public isOmadmConfigAvailable()Z
    .locals 5

    .line 1586
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1587
    return v1

    .line 1591
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    const-string v3, ""

    const-string/jumbo v4, "ril.simtype"

    if-ne v0, v2, :cond_1

    .line 1592
    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1591
    const-string v2, "20"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1593
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isOmadmConfigAvailable : KT_unreg SIM. do not trigger DM"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1594
    return v1

    .line 1598
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v2, :cond_2

    .line 1599
    invoke-static {v4, v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1598
    const-string v2, "18"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1600
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isOmadmConfigAvailable : LGT_unreg SIM. do not trigger DM"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1601
    return v1

    .line 1605
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1606
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isOmadmConfigAvailable : oversea device and KOR sim. do not trigger DM"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1607
    return v1

    .line 1610
    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method public isReadyToRegister(I)Z
    .locals 8
    .param p1, "rat"    # I

    .line 1239
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->hasEmergencySupport()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1240
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v0, v2, :cond_0

    .line 1241
    return v1

    .line 1243
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->SKT:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    .line 1244
    const-string/jumbo v0, "ril.domesticOtaStart"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1243
    const-string/jumbo v2, "true"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1245
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isReadyToRegister : OTA is working, don\'t try register"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->ONGOING_OTA:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;->getCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setRegiFailReason(I)V

    .line 1247
    return v3

    .line 1249
    :cond_1
    if-nez p1, :cond_2

    .line 1250
    return v3

    .line 1253
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v0, v0, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsUpdateRegistering:Z

    if-eqz v0, :cond_3

    .line 1254
    return v3

    .line 1255
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v2, :cond_4

    .line 1256
    return v3

    .line 1257
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1259
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1260
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isReadyToRegister: mPDNdisconnectTimeout is not null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    return v3

    .line 1262
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1267
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v2, -0x1

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1268
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 1267
    invoke-static {v0, v2, v4}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v0

    if-ne v0, v1, :cond_6

    move v0, v1

    goto :goto_0

    :cond_6
    move v0, v3

    .line 1269
    .local v0, "isRcsUserSettingEnabled":Z
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    .line 1270
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1269
    const-string/jumbo v5, "version"

    invoke-static {v2, v5, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readIntParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1271
    .local v2, "configversion":I
    if-gtz v2, :cond_7

    if-nez v0, :cond_7

    .line 1272
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isReadyToRegister: User don\'t try RCS service yet"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1273
    return v3

    .line 1276
    :cond_7
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1277
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    .line 1276
    const-string v6, "defaultmsgappinuse"

    invoke-static {v4, v6, v5}, Lcom/sec/internal/ims/config/DmConfigHelper;->getImsSwitchValue(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    if-eq v4, v1, :cond_8

    .line 1278
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "isReadyToRegister: Default MSG app isn\'t used for RCS"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1279
    return v3

    .line 1281
    :cond_8
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v4

    .line 1282
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v4, :cond_b

    .line 1283
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IMSI_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getImsi()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1284
    .local v5, "imsi":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SimManager;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_b

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    .line 1285
    const-string v7, "msisdn_from_pau"

    invoke-static {v6, v7, v5}, Lcom/sec/internal/ims/config/ImsUtil;->getSharedPref(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_b

    .line 1286
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "isReadyToRegister: MSISDN is null, try to RCS ACS after registered VoLTE"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    const v1, 0x100a3000

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "PENDING RCS"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1288
    return v3

    .line 1291
    .end local v0    # "isRcsUserSettingEnabled":Z
    .end local v2    # "configversion":I
    .end local v4    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v5    # "imsi":Ljava/lang/String;
    :cond_9
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    if-eqz v0, :cond_b

    .line 1293
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1294
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getTelephonyCallStatus(I)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_a

    .line 1296
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isReadyToRegister : getTelephonyCallStatus is CALL_STATE_OFFHOOK"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1297
    return v1

    .line 1299
    :cond_a
    return v3

    .line 1291
    :cond_b
    nop

    .line 1301
    return v1
.end method

.method public isThrottled()Z
    .locals 1

    .line 682
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    return v0
.end method

.method protected moveToNextPcscfIp()Ljava/lang/String;
    .locals 3

    .line 668
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "moveToNextPcscfIp: mCurPcscfIpIdx = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPcscfIpList = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 670
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 675
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    .line 676
    .local v0, "offset":I
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 677
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 671
    .end local v0    # "offset":I
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "moveToNextPcscfIp: empty P-CSCF list."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    const-string v0, ""

    return-object v0
.end method

.method public notifyReattachToRil()V
    .locals 2

    .line 998
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyReattachToRil"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->buildReattachNotiOemHookCmd()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->sendRawRequestToTelephony(Landroid/content/Context;[B)Z

    .line 1000
    return-void
.end method

.method public onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V
    .locals 3
    .param p1, "event"    # Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;
    .param p3, "callType"    # I

    .line 554
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCallStatus: event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;->EVENT_CALL_LAST_CALL_END:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;

    if-ne p1, v0, :cond_0

    .line 557
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v0, v1, :cond_0

    .line 558
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 562
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onCallStatus(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$CallEvent;Lcom/sec/ims/util/SipError;I)V

    .line 563
    return-void
.end method

.method public onLteDataNetworkModeSettingChanged(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .line 1464
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLteDataNetworkModeSettingChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1465
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1466
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->LTE_MODE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkVoLTEStatusChanged(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;)V

    .line 1468
    :cond_0
    return-void
.end method

.method public onPackageDataCleared(Landroid/net/Uri;)V
    .locals 6
    .param p1, "data"    # Landroid/net/Uri;

    .line 1883
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    const-string v1, "onReceive: ACTION_PACKAGE_DATA_CLEARED is received"

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1884
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 1885
    .local v0, "dataClearedPackageName":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Intent received is packageName: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", mSamsungMsgPackage: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSamsungMsgPackage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1887
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1888
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1889
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v1, v2, :cond_1

    :cond_0
    if-eqz v0, :cond_1

    .line 1890
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSamsungMsgPackage:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSamsungMsgPackage:Ljava/lang/String;

    .line 1891
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mSamsungMsgPackage:Ljava/lang/String;

    .line 1892
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1893
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->setBotAgreementToFile(I)V

    .line 1894
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyChatbotAgreementChanged(I)V

    .line 1895
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_USER_SETTING1:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    const/4 v4, -0x1

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1896
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v3

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    .line 1895
    invoke-static {v1, v2, v3, v4}, Lcom/sec/internal/ims/config/DmConfigHelper;->setImsUserSetting(Landroid/content/Context;Ljava/lang/String;II)V

    .line 1898
    :cond_1
    return-void
.end method

.method public onRegistrationDone()V
    .locals 3

    .line 519
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRegistrationDone: clear mConsecutiveForbiddenCounter."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 521
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 522
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 523
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 524
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 525
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 526
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 527
    const-string v0, "Registered"

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopTimsTimer(Ljava/lang/String;)V

    .line 528
    return-void
.end method

.method public onRegistrationError(Lcom/sec/ims/util/SipError;IZ)V
    .locals 12
    .param p1, "error"    # Lcom/sec/ims/util/SipError;
    .param p2, "retryAfter"    # I
    .param p3, "unsolicit"    # Z

    .line 255
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationError: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " retryAfter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mCurPcscfIpIdx "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mNumOfPcscfIp "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mFailureCounter "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mIsPermanentStopped "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " mTask.mIsRefreshReg "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v2, v2, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRegistrationError :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", fail count : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 261
    const/4 v0, 0x0

    .line 265
    .local v0, "mIsTimeout":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v1, v1, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    .line 266
    .local v1, "mIsRefreshReg":Z
    const/4 v2, 0x0

    .line 267
    .local v2, "mNeedNotifyImsNotAvailable":Z
    if-gez p2, :cond_0

    .line 268
    const/4 p2, 0x0

    .line 270
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v3

    if-nez v3, :cond_1

    .line 271
    const-string v3, "RegistrationError"

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopTimsTimer(Ljava/lang/String;)V

    .line 273
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->OK:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x3e8

    const/4 v8, 0x0

    if-eqz v3, :cond_2

    .line 274
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 275
    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 276
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 277
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 278
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 279
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 280
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 281
    const/4 p2, 0x1

    .line 282
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    int-to-long v9, p2

    mul-long/2addr v9, v6

    add-long/2addr v3, v9

    iput-wide v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 283
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto/16 :goto_8

    .line 284
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->STACK_CRASHED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v9, 0x1

    if-eqz v3, :cond_3

    .line 285
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: stack crashed."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iput-boolean v9, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mKeepPdn:Z

    .line 287
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 288
    return-void

    .line 289
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_DEACTIVATED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 290
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: Notify terminated expired."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto/16 :goto_8

    .line 292
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->NOTIFY_TERMINATED_REJECTED:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 293
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 294
    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 295
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 296
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 297
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 298
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 299
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 300
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 301
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v3

    const-string v4, "onRegistrationError: Notify terminated rejected."

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 302
    iput-boolean v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    goto/16 :goto_8

    .line 303
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorKor;->AKA_CHANLENGE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 304
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "onRegistrationError: Permanently prohibited."

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 306
    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 307
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 308
    iput-boolean v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 309
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 310
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 311
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 312
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 313
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v4, 0x47

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 314
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v3

    const-string v4, "onRegistrationError: Aka challenge timeout"

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 315
    iput-boolean v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    .line 316
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetPcscfList()V

    .line 317
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v5, "Aka challenge timeout"

    invoke-interface {v3, v4, v9, v9, v5}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 318
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->IDLE:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setState(Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)V

    goto/16 :goto_8

    .line 320
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->USE_PROXY:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    iget-boolean v3, v3, Lcom/sec/internal/ims/imsservice/RegisterTask;->mIsRefreshReg:Z

    if-eqz v3, :cond_9

    .line 321
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    add-int/2addr v3, v9

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    if-ne v3, v4, :cond_8

    .line 322
    const/4 p2, 0x1

    .line 323
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v4, :cond_7

    .line 324
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-nez v3, :cond_7

    .line 326
    const/4 v0, 0x1

    .line 327
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startPDNdisconnectTimer(J)V

    .line 330
    :cond_7
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 331
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 332
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 333
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 334
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 335
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 336
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 305 error. do initial regi. at the 1st P-CSCF after disconnecting/connecting IMS PDN"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 339
    :cond_8
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->moveToNextPcscfAndInitialRegister(Z)V

    .line 340
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 305 error. do initial regi. at the next P-CSCF"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    int-to-long v9, p2

    mul-long/2addr v9, v6

    add-long/2addr v3, v9

    iput-wide v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 343
    if-nez v0, :cond_22

    .line 344
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto/16 :goto_8

    .line 350
    :cond_9
    invoke-static {p1}, Lcom/sec/internal/ims/util/SipErrorBase;->isImsForbiddenError(Lcom/sec/ims/util/SipError;)Z

    move-result v3

    const/4 v10, 0x2

    if-eqz v3, :cond_e

    .line 351
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    add-int/2addr v3, v9

    iput v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 352
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    if-lt v3, v10, :cond_a

    .line 353
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v3

    const-string v6, "onRegistrationError: Two consecutive 403 errors"

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 354
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 355
    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 356
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 357
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 358
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 359
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 360
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 361
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 362
    iput-boolean v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    .line 363
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->makeRegistrationFailedToast()V

    goto/16 :goto_8

    .line 365
    :cond_a
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 403 error. Need OmaDM trial only for KOR device in domestic"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isNeedOmadmConfig()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 367
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isKOROmcCode()Z

    move-result v3

    if-eqz v3, :cond_b

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getNetworkEvent(I)Lcom/sec/internal/ims/net/NetworkEvent;

    move-result-object v3

    iget-boolean v3, v3, Lcom/sec/internal/ims/net/NetworkEvent;->isDataRoaming:Z

    if-nez v3, :cond_b

    .line 368
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v4, 0x1c

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 370
    :cond_b
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 373
    :cond_c
    :goto_1
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 374
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v3

    .line 375
    .local v3, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    if-eqz v3, :cond_d

    .line 376
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/config/ConfigModule;->startAcs(I)V

    .line 379
    .end local v3    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_d
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isNeedOmadmConfig()Z

    move-result v3

    if-nez v3, :cond_22

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v3

    if-nez v3, :cond_22

    .line 380
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto/16 :goto_8

    .line 383
    :cond_e
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_ACCEPTABLE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 384
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 406 error. Ipsec not allow"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIPsecAllow:Z

    .line 387
    if-lez p2, :cond_f

    .line 388
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto/16 :goto_8

    .line 390
    :cond_f
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto/16 :goto_8

    .line 392
    :cond_10
    sget-object v3, Lcom/sec/internal/ims/util/SipErrorBase;->SERVICE_UNAVAILABLE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v3, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    if-gtz p2, :cond_13

    if-nez v1, :cond_13

    .line 393
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 503 error with no retry-after. do initial regi."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    const/4 p2, 0x1

    .line 395
    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    add-int/2addr v3, v9

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    if-ne v3, v4, :cond_12

    .line 396
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v3, v4, :cond_11

    .line 397
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v3

    if-nez v3, :cond_11

    .line 399
    const/4 v0, 0x1

    .line 400
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startPDNdisconnectTimer(J)V

    .line 403
    :cond_11
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 404
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 405
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 406
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 407
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 408
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 409
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 503 error with no retry-after. do initial regi. at the 1st P-CSCF after disconnecting/connecting IMS PDN"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 412
    :cond_12
    invoke-direct {p0, v9}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->moveToNextPcscfAndInitialRegister(Z)V

    .line 413
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: 503 error with no retry-after. do initial regi. at the next P-CSCF"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    int-to-long v9, p2

    mul-long/2addr v9, v6

    add-long/2addr v3, v9

    iput-wide v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 417
    if-nez v0, :cond_22

    .line 418
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto/16 :goto_8

    .line 421
    :cond_13
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onRegistrationError: etc"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    const-string v3, "onRegistrationError: notifyImsNotAvailable for other plmn"

    if-eqz v1, :cond_18

    .line 423
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v5, "onRegistrationError: etc mIsRefreshReg"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    const/4 p2, 0x1

    .line 425
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_14

    .line 426
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v4

    if-nez v4, :cond_14

    .line 428
    const/4 v0, 0x1

    .line 429
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->notifyReattachToRil()V

    .line 430
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v5

    iget-object v10, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v4, v5, v10}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->stopPdnConnectivity(ILcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 433
    :cond_14
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 434
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 435
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 436
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 437
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 438
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 439
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v4

    if-eqz v4, :cond_15

    .line 440
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v4, v5, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 441
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 443
    :cond_15
    if-lez p2, :cond_16

    .line 444
    if-nez v0, :cond_17

    .line 445
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto :goto_3

    .line 448
    :cond_16
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 451
    :cond_17
    :goto_3
    return-void

    .line 453
    :cond_18
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    add-int/2addr v4, v9

    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 454
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    if-lt v4, v10, :cond_19

    .line 455
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 459
    :cond_19
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    iget v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    invoke-static {v10, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-ne v4, v5, :cond_1e

    .line 460
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 461
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    add-int/2addr v4, v9

    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 462
    if-lez p2, :cond_1a

    .line 463
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v5, "onRegistrationError: retryAfter from SIP header"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 465
    :cond_1a
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->getActualWaitTime()I

    move-result p2

    .line 467
    :goto_4
    sget-object v4, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v4, p1}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 468
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONNECTED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v4, v5, :cond_1c

    .line 469
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v4

    if-nez v4, :cond_1b

    .line 471
    const/4 v0, 0x1

    .line 472
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v4

    if-nez v4, :cond_1c

    .line 473
    int-to-long v4, p2

    mul-long/2addr v4, v6

    invoke-virtual {p0, v4, v5}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startPDNdisconnectTimer(J)V

    goto :goto_5

    .line 477
    :cond_1b
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v4

    .line 478
    .local v4, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsConfig(I)Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;

    move-result-object v5

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/config/ConfigModule$ACSConfig;->setForceAcs(Z)V

    .line 482
    .end local v4    # "cm":Lcom/sec/internal/ims/config/ConfigModule;
    :cond_1c
    :goto_5
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 483
    const/4 v2, 0x1

    goto :goto_6

    .line 485
    :cond_1d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    int-to-long v10, p2

    mul-long/2addr v10, v6

    add-long/2addr v4, v10

    iput-wide v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 486
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "onRegistrationError: retry at the 1st P-CSCF in "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " seconds."

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    :cond_1e
    :goto_6
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v4

    if-eqz v4, :cond_1f

    if-eqz v2, :cond_1f

    .line 491
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    .line 492
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 493
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 494
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 495
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 496
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 497
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v4, v5, v9}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->notifyImsNotAvailable(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)V

    .line 498
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 500
    :cond_1f
    if-lez p2, :cond_20

    .line 501
    if-nez v0, :cond_21

    .line 502
    int-to-long v3, p2

    mul-long/2addr v3, v6

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startRetryTimer(J)V

    goto :goto_7

    .line 505
    :cond_20
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 508
    :cond_21
    :goto_7
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 509
    iput-boolean v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 513
    :cond_22
    :goto_8
    iput v8, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 514
    return-void
.end method

.method public onRoamingDataChanged(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .line 1541
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRoamingDataChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1542
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1544
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRoamingDataChanged: remove dependency for dataRoaming"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1546
    :cond_0
    return-void
.end method

.method public onRoamingLteChanged(Z)V
    .locals 3
    .param p1, "enabled"    # Z

    .line 1550
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRoamingLteChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1551
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1553
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onRoamingLteChanged: remove dependency for lteRoaming"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    :cond_0
    return-void
.end method

.method public onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;
    .locals 7
    .param p1, "service"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 567
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSipError: service="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " error="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_INVITE_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_7

    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->SIP_TIMEOUT:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 572
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->FORBIDDEN:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x2b

    if-eqz v0, :cond_2

    .line 573
    const-string/jumbo v0, "smsip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->LGU:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_1

    .line 574
    return-object p2

    .line 576
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 577
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string v3, "403 Forbidden"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto/16 :goto_1

    .line 578
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/util/SipErrorBase;->NOT_ACCEPTABLE:Lcom/sec/ims/util/SipError;

    invoke-virtual {v0, p2}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 579
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v3, "mmtel"

    invoke-virtual {v0, v3}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 580
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const-string v3, "mmtel-video"

    invoke-virtual {v0, v3}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 581
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onSipError: 406 error. Ipsec not allow"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIPsecAllow:Z

    .line 583
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 584
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "try regsiter after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    const/16 v4, 0xd

    invoke-virtual {v3, v4}, Lcom/sec/ims/settings/ImsProfile;->getDeregTimeout(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    .line 587
    .local v0, "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 588
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v5, v6}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 589
    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/sec/ims/settings/ImsProfile;->getDeregTimeout(I)I

    move-result v4

    int-to-long v4, v4

    .line 587
    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 591
    .end local v0    # "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v2, 0x15

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 592
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const-string/jumbo v3, "user triggered"

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 593
    :cond_5
    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getReason()Ljava/lang/String;

    move-result-object v0

    const-string v3, "initial_registration"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 594
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 595
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/sec/ims/util/SipError;->getCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Initial Registration"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v1, v1, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    goto :goto_1

    .line 597
    :cond_6
    invoke-super {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onSipError(Ljava/lang/String;Lcom/sec/ims/util/SipError;)Lcom/sec/ims/util/SipError;

    move-result-object v0

    return-object v0

    .line 571
    :cond_7
    :goto_0
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->removeCurrentPcscfAndInitialRegister(Z)V

    .line 599
    :goto_1
    return-object p2
.end method

.method public onSubscribeError(ILcom/sec/ims/util/SipError;)V
    .locals 4
    .param p1, "event"    # I
    .param p2, "error"    # Lcom/sec/ims/util/SipError;

    .line 532
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSubscribeError: state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", event "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    if-nez p1, :cond_0

    .line 535
    new-instance v0, Lcom/sec/ims/util/SipError;

    const/16 v1, 0x1f8

    const-string v2, "Subscribe 504 with init-regi"

    invoke-direct {v0, v1, v2}, Lcom/sec/ims/util/SipError;-><init>(ILjava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/sec/ims/util/SipError;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 536
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onSubscribeError: SUBSCRIBE 504 with init regi."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 539
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x1

    const-string v3, "SUBSCRIBE 504 with init regi."

    invoke-interface {v0, v1, v2, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 541
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mFailureCounter:I

    .line 542
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegiAt:J

    .line 543
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 544
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 545
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 546
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 547
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 550
    :cond_0
    return-void
.end method

.method public onTelephonyCallStatusChanged(I)V
    .locals 5
    .param p1, "callState"    # I

    .line 1759
    const/4 v0, 0x0

    .line 1760
    .local v0, "mCallState":I
    move v0, p1

    .line 1761
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onTelephonyCallStatusChanged: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1764
    invoke-super {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTelephonyCallStatusChanged(I)V

    .line 1766
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    const-string v2, "mmtel"

    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1767
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    const-string v2, "mmtel-video"

    invoke-virtual {v1, v2}, Lcom/sec/ims/settings/ImsProfile;->hasService(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 1770
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "onTelephonyCallStatusChanged : do pending de-reg and init reg"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1771
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    .line 1772
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x1d

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1773
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v4, 0x1

    invoke-interface {v1, v3, v4, v4, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 1775
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1777
    :cond_1
    return-void
.end method

.method public onTimsTimerExpired()V
    .locals 5

    .line 1350
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v0

    .line 1351
    .local v0, "imsNotAvailable":Z
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1352
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onTimsTimerExpired. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1353
    if-eqz v0, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ",Count is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRequestPdnTimeoutCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1352
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1354
    if-eqz v0, :cond_1

    .line 1355
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->onTimsTimerExpired()V

    goto :goto_1

    .line 1358
    :cond_1
    const-string v1, "TimsExpired"

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 1359
    const/16 v1, 0xd

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->deregisterIfConnecting(I)V

    .line 1362
    :cond_2
    :goto_1
    return-void
.end method

.method public onVolteRoamingSettingChanged(Z)V
    .locals 4
    .param p1, "enabled"    # Z

    .line 1513
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1514
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onVolteRoamingSettingChanged : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    if-eqz p1, :cond_0

    .line 1516
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    goto :goto_1

    .line 1518
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1519
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    const/16 v2, 0x196

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1520
    invoke-interface {v1, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 1519
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 1522
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v1, 0x4a

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->setDeregiReason(I)V

    .line 1524
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/4 v2, 0x0

    const-string/jumbo v3, "volte roaming disabled"

    invoke-interface {v0, v1, v2, v2, v3}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->deregister(Lcom/sec/internal/ims/imsservice/RegisterTask;ZZLjava/lang/String;)V

    .line 1526
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 1527
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    .line 1530
    :cond_2
    :goto_1
    return-void
.end method

.method public onVolteSettingChanged()V
    .locals 2

    .line 1452
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onVolteSettingChanged "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1453
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1454
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->VOLTE_SETTING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkVoLTEStatusChanged(Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;)V

    .line 1456
    :cond_0
    return-void
.end method

.method public releaseThrottle(I)V
    .locals 3
    .param p1, "releaseCase"    # I

    .line 1307
    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    if-eq p1, v1, :cond_1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1312
    :cond_0
    if-ne p1, v1, :cond_2

    .line 1315
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetRetry()V

    .line 1316
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetAllRetryFlow()V

    goto :goto_1

    .line 1309
    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    .line 1310
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 1311
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurImpu:I

    .line 1319
    :cond_2
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsPermanentStopped:Z

    if-nez v0, :cond_3

    .line 1320
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->getEventLog()Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "releaseThrottle: case by "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1322
    :cond_3
    return-void
.end method

.method protected removeCurrentPcscfAndInitialRegister(Z)V
    .locals 4
    .param p1, "forceInitialRegi"    # Z

    .line 627
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "removeCurrentPcscfAndInitialRegister()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mMoveToNextPcscfAfterTimerB:Z

    .line 629
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->resetIPSecAllow()V

    .line 630
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->moveToNextPcscfIp()Ljava/lang/String;

    move-result-object v0

    .line 632
    .local v0, "nextPcscfIp":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->updatePcscfIpList(Ljava/util/List;Z)V

    .line 634
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removeCurrentPcscfAndInitialRegister(): nextPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mNumOfPcscfIp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mCurPcscfIpIdx "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCurPcscfIpIdx:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " mPcscfIpList "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    return-void
.end method

.method public resetAllRetryFlow()V
    .locals 1

    .line 1821
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    .line 1822
    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    .line 1823
    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 1824
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 1825
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopRetryTimer()V

    .line 1826
    return-void
.end method

.method public resetIPSecAllow()V
    .locals 1

    .line 1781
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIPsecAllow:Z

    .line 1782
    return-void
.end method

.method public resetPcscfPreference()V
    .locals 3

    .line 1786
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 1787
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1788
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    const-string v1, "3.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1789
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    goto :goto_0

    .line 1791
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 1793
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "resetPcscfPreference : getPcscfPreference = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1795
    :cond_1
    return-void
.end method

.method public resetPdnFailureInfo()V
    .locals 3

    .line 2127
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->resetPdnFailureInfo()V

    .line 2128
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->isConnected(ILcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2129
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRequestPdnTimeoutCount:I

    .line 2131
    :cond_0
    return-void
.end method

.method public retryDNSQuery()V
    .locals 8

    .line 1615
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->KT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v1, :cond_8

    .line 1616
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mCscConfigVerUiccMobilitySpec:Ljava/lang/String;

    const-string v1, "3.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string/jumbo v1, "retryDNSQuery : mDnsQueryCount = "

    const-string/jumbo v2, "volte.imskt.com"

    const-wide/16 v3, 0xfa0

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_5

    .line 1617
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1618
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    if-ge v0, v6, :cond_3

    .line 1619
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "retryDNSQuery : PCO => omadm "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1620
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v0

    if-nez v0, :cond_2

    .line 1621
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 1622
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "retryDNSQuery : getPcscfPreference = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getPcscfPreference()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1623
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    if-eqz v0, :cond_0

    .line 1624
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "retryDNSQuery : PCO => omadm mDmUpdatedFlag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1625
    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->checkProfileUpdateFromDM(Z)V

    goto :goto_0

    .line 1627
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/settings/ImsProfile;->getLboPcscfAddressList()Ljava/util/List;

    move-result-object v0

    .line 1628
    .local v0, "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string/jumbo v3, "retryDNSQuery : PCO => omadm no pcscf "

    if-eqz v1, :cond_1

    .line 1629
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1630
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1631
    .local v1, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1632
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 1633
    .end local v1    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_0

    .line 1634
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1635
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 1638
    .end local v0    # "lboPcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1639
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 1640
    return-void

    .line 1642
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    goto :goto_1

    .line 1644
    :cond_3
    if-ne v0, v6, :cond_4

    .line 1646
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1647
    .local v0, "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1648
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 1649
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 1650
    .end local v0    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 1658
    :goto_1
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    goto :goto_3

    .line 1651
    :cond_4
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "retryDNSQuery : final "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1653
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 1655
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 1656
    return-void

    .line 1660
    :cond_5
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1661
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    if-ge v0, v6, :cond_6

    .line 1662
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    goto :goto_2

    .line 1663
    :cond_6
    if-ne v0, v6, :cond_7

    .line 1665
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1666
    .restart local v0    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1667
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sec/ims/settings/ImsProfile;->setPcscfList(Ljava/util/List;)V

    .line 1668
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v1, v2, v3, v4}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;J)V

    .line 1669
    .end local v0    # "pcscfList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    nop

    .line 1676
    :goto_2
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    add-int/2addr v0, v6

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    goto :goto_3

    .line 1671
    :cond_7
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/sec/ims/settings/ImsProfile;->setPcscfPreference(I)V

    .line 1672
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->sendTryRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)V

    .line 1673
    iput v5, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDnsQueryCount:I

    .line 1674
    return-void

    .line 1679
    :cond_8
    :goto_3
    return-void
.end method

.method public setNeedDelayedDeregister(Z)V
    .locals 3
    .param p1, "val"    # Z

    .line 1689
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setNeedDelayedDeregister :  val = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1690
    iput-boolean p1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNeedDelayedDeregister:Z

    .line 1691
    return-void
.end method

.method protected startPDNdisconnectTimer(J)V
    .locals 4
    .param p1, "millis"    # J

    .line 1798
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopPDNdisconnectTimer()V

    .line 1800
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "startPDNdisconnectTimer: millis "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1802
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    .line 1803
    .local v0, "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegMan:Lcom/sec/internal/ims/imsservice/IRegistrationManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    const/16 v3, 0x194

    invoke-interface {v1, v3, v2}, Lcom/sec/internal/ims/imsservice/IRegistrationManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    .line 1804
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->sendMessageDelayed(Ljava/lang/String;Landroid/os/Message;J)V

    .line 1805
    return-void
.end method

.method public startTimsTimer(Ljava/lang/String;)V
    .locals 4
    .param p1, "reason"    # Ljava/lang/String;

    .line 1326
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1327
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->needImsNotAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1328
    const/4 v0, 0x0

    .line 1329
    .local v0, "mTimsTimer":I
    const v0, 0xea60

    .line 1330
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V

    .line 1331
    .end local v0    # "mTimsTimer":I
    goto :goto_0

    .line 1332
    :cond_0
    iget v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRequestPdnTimeoutCount:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 1333
    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRequestPdnTimeoutCount:I

    .line 1334
    const v0, 0x2bf20

    .line 1335
    .restart local v0    # "mTimsTimer":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->startTimsEstablishTimer(Lcom/sec/internal/ims/imsservice/RegisterTask;JLjava/lang/String;)V

    .line 1339
    .end local v0    # "mTimsTimer":I
    :cond_1
    :goto_0
    return-void
.end method

.method protected stopPDNdisconnectTimer()V
    .locals 2

    .line 1808
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    if-nez v0, :cond_0

    .line 1809
    return-void

    .line 1811
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "stopPDNdisconnectTimer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1813
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/PreciseAlarmManager;

    move-result-object v0

    .line 1814
    .local v0, "am":Lcom/sec/internal/ims/util/PreciseAlarmManager;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->removeMessage(Landroid/os/Message;)V

    .line 1815
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPDNdisconnectTimeout:Landroid/os/Message;

    .line 1816
    return-void
.end method

.method public stopTimsTimer(Ljava/lang/String;)V
    .locals 1
    .param p1, "reason"    # Ljava/lang/String;

    .line 1343
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1344
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->stopTimsEstablishTimer(Ljava/lang/String;)V

    .line 1346
    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RegistrationGovernorKor [mRegBaseTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mRegBaseTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mDmUpdatedFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mDmUpdatedFlag:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mConsecutiveForbiddenCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mConsecutiveForbiddenCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mIsAkaChallengeTimeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsAkaChallengeTimeout:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mHasPendingInitRegistrationByDMConfigChange="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mHasPendingInitRegistrationByDMConfigChange:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1407
    invoke-super {p0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorImpl;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1402
    return-object v0
.end method

.method public unRegisterIntentReceiver()V
    .locals 3

    .line 1830
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Un-register Intent receiver(s)"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1832
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIntentReceiverKor:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1835
    goto :goto_0

    .line 1833
    :catch_0
    move-exception v0

    .line 1834
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "unRegisterIntentReceiver: Receiver not registered!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1836
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_0
    return-void
.end method

.method public updatePcscfIpList(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 890
    .local p1, "pcscfIpList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 891
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updatePcscfIpList: null P-CSCF list!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 892
    return-void

    .line 895
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    .line 896
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v0

    .line 897
    .local v0, "linkProp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 898
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "updatePcscfIpList: null LinkProperties"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsValid:Z

    .line 900
    return-void

    .line 903
    :cond_1
    const/4 v2, 0x0

    .line 904
    .local v2, "hasipv4address":Z
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 905
    .local v4, "pcscf":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 906
    const/4 v2, 0x1

    .line 907
    goto :goto_1

    .line 909
    .end local v4    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 912
    :cond_3
    :goto_1
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasGlobalIPv6Address()Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    move v3, v4

    goto :goto_2

    :cond_4
    move v3, v5

    .line 914
    .local v3, "mLocalIPType":I
    :goto_2
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v6

    if-eqz v6, :cond_6

    if-eqz v2, :cond_6

    .line 915
    iget-object v6, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v7, "updatePcscfIpList: value ipv4 addr above ipv6 addr for RCS"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    invoke-virtual {v0}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->hasIPv4Address()Z

    move-result v6

    if-eqz v6, :cond_5

    move v6, v5

    goto :goto_3

    :cond_5
    move v6, v4

    :goto_3
    move v3, v6

    .line 920
    :cond_6
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_f

    .line 921
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getIpVer()I

    move-result v7

    const-string v8, "UnknownHostException caught getNextPcscf "

    if-ne v7, v5, :cond_8

    .line 923
    :try_start_0
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    .line 924
    .local v7, "inetAddr":Ljava/net/InetAddress;
    instance-of v9, v7, Ljava/net/Inet4Address;

    if-eqz v9, :cond_7

    .line 925
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    .line 927
    .end local v7    # "inetAddr":Ljava/net/InetAddress;
    :catch_0
    move-exception v7

    .line 928
    .local v7, "e":Ljava/net/UnknownHostException;
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 929
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 928
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    .end local v7    # "e":Ljava/net/UnknownHostException;
    :cond_7
    :goto_5
    goto/16 :goto_8

    .line 931
    :cond_8
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getIpVer()I

    move-result v7

    if-ne v7, v4, :cond_a

    .line 933
    :try_start_1
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    .line 934
    .local v7, "inetAddr":Ljava/net/InetAddress;
    instance-of v9, v7, Ljava/net/Inet6Address;

    if-eqz v9, :cond_9

    .line 935
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_6

    .line 937
    .end local v7    # "inetAddr":Ljava/net/InetAddress;
    :catch_1
    move-exception v7

    .line 938
    .local v7, "e":Ljava/net/UnknownHostException;
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 939
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 938
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 940
    .end local v7    # "e":Ljava/net/UnknownHostException;
    :cond_9
    :goto_6
    goto/16 :goto_8

    .line 941
    :cond_a
    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mTask:Lcom/sec/internal/ims/imsservice/RegisterTask;

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/ims/settings/ImsProfile;->getIpVer()I

    move-result v7

    const/4 v9, 0x3

    if-ne v7, v9, :cond_e

    .line 942
    if-ne v3, v5, :cond_c

    .line 944
    :try_start_2
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    .line 945
    .local v7, "inetAddr":Ljava/net/InetAddress;
    instance-of v9, v7, Ljava/net/Inet4Address;

    if-eqz v9, :cond_b

    .line 946
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/net/UnknownHostException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_7

    .line 948
    .end local v7    # "inetAddr":Ljava/net/InetAddress;
    :catch_2
    move-exception v7

    .line 949
    .local v7, "e":Ljava/net/UnknownHostException;
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 950
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 949
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    .end local v7    # "e":Ljava/net/UnknownHostException;
    :cond_b
    :goto_7
    goto :goto_8

    .line 952
    :cond_c
    if-ne v3, v4, :cond_e

    .line 954
    :try_start_3
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v7

    .line 955
    .local v7, "inetAddr":Ljava/net/InetAddress;
    instance-of v9, v7, Ljava/net/Inet6Address;

    if-eqz v9, :cond_d

    .line 956
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/net/UnknownHostException; {:try_start_3 .. :try_end_3} :catch_3

    .line 961
    .end local v7    # "inetAddr":Ljava/net/InetAddress;
    :cond_d
    goto :goto_8

    .line 958
    :catch_3
    move-exception v7

    .line 959
    .local v7, "e":Ljava/net/UnknownHostException;
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 960
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 959
    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    .end local v7    # "e":Ljava/net/UnknownHostException;
    :cond_e
    :goto_8
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_4

    .line 966
    .end local v6    # "i":I
    :cond_f
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updatePcscfIpList mPcscfIpList = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 968
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mPcscfIpList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iput v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    .line 969
    iget v4, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mNumOfPcscfIp:I

    if-lez v4, :cond_10

    move v1, v5

    :cond_10
    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;->mIsValid:Z

    .line 970
    return-void
.end method
